#!/usr/bin/env python3
"""itsim.py: the world of the item / engraving suite (round Z lane ZI; scratch tool, never shipped).

PSim (lib/psim.py: the perf harness simulator of tools/dev/plan/combat/perf_harness, copied; its mcsim beside it) with
what the item code needs on top: function tags (`function #rlk:tune_tables`), `time query gametime`, a log of every
damage application (`rlk:combat/apply_reset` / `rlk:combat/apply`: target, #dmgBase, #elem, #elU, #sub itv, #skillDmg,
#crit), heals (`rlk:player/heal`: #heal tmp), the titles / sounds / particles the hooks send, and helpers that build
the world from the REAL `rlk:load` (every constant, the item / engraving registries, the tune tables).

Everything in the datapack runs for real (no stub list): a function the interpreter cannot run shows up in `s.errors`.
"""
import copy
import json
import math
import random
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
sys.setrecursionlimit(200000)
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import mcsim  # noqa: E402
from mcsim import Ent, Ctx, split  # noqa: E402
import psim  # noqa: E402
from psim import PSim, pctx, snbt_dump, snbt_parse  # noqa: E402,F401

_split0 = psim.split
_memo = {}


def _split(s):                      # the same command line is tokenised once (a third of the run time otherwise)
    t = _memo.get(s)
    if t is None:
        t = _memo[s] = tuple(_split0(s))
    return list(t)


psim.split = _split

C0 = Ctx(None, (0.0, 0.0, 0.0), (0.0, 0.0))
GT0 = 100000


def render(c):
    """Plain text of a text component (text + extra)."""
    if isinstance(c, str):
        return c
    if isinstance(c, list):
        return ''.join(render(x) for x in c)
    if isinstance(c, (int, float)):
        return str(c)
    return c.get('text', '') + ''.join(render(x) for x in c.get('extra', []))


# value sinks besides damage: the function, the log kind, the input score (objective tmp) read at the call
SINKS = {'rlk:player/heal': ('heal', '#heal'), 'rlk:element/shield_gain': ('shield', '#amt'),
         'rlk:player/bol/add': ('bol', '#bolAdd'), 'rlk:char/energy_add': ('energy', '#enAdd')}
PSTAT = ('atk', 'maxHealth', 'curHealth', 'def', 'elemMastery')


class ItSim(PSim):
    def __init__(self, root, dp):
        super().__init__(root)
        self.dp = Path(dp)
        self.tags_fn = {}
        self.log = []                 # (tick, kind, detail)
        self.watch = set()            # function ids whose calls are logged as ('call', fid)
        self.cmd_by_tick = 0

    def pstats(self):
        if self.player is None:
            return {}
        P = ('e', self.player.id)
        return {k: self.sc(P, k) or 0 for k in PSTAT}

    def fn_tag(self, tid):
        if tid not in self.tags_fn:
            ns, _, path = tid.partition(':')
            p = self.dp / 'data' / ns / 'tags/function' / (path + '.json')
            self.tags_fn[tid] = json.loads(p.read_text(encoding='utf-8'))['values'] if p.exists() else []
        return self.tags_fn[tid]

    def call(self, fid, ctx, macro=None):
        if fid.startswith('#'):
            v = 0
            for f in self.fn_tag(fid[1:]):
                v = self.call(f, ctx, macro)
            return v
        if fid == 'rlk:combat/apply' and ctx.ex is not None:
            g = lambda k, o='tmp': self.sc(k, o)  # noqa: E731
            fn = next((f for f in reversed(self.stack) if f != 'rlk:combat/apply_reset'), '?')
            via_reset = bool(self.stack) and self.stack[-1] == 'rlk:combat/apply_reset'
            self.log.append((self.t, 'apply', dict(      # v = the damage handed in (apply_reset starts from #dmgBase)
                target=ctx.ex.id, v=g('#dmgBase') if via_reset else g('#dmg'), dmg=g('#dmg'), sub=g('#sub', 'itv'), elem=g('#elem'), elU=g('#elU'),
                icd=g('#icd'), crit=g('#crit'), skill=g('#skillDmg'), basic=g('#basic', 'itv'), tfm=g('#tfm'), fn=fn,
                **self.pstats())))
        elif fid in SINKS:
            kind, name = SINKS[fid]
            fn = next((f for f in reversed(self.stack) if f.startswith(('rlk:items/', 'rlk:engravings/'))),
                      self.stack[-1] if self.stack else '?')
            self.log.append((self.t, kind, dict(v=self.sc(name, 'tmp'), fn=fn, **self.pstats())))
        elif fid in self.watch:
            self.log.append((self.t, 'call', fid))
        if fid.startswith('rlk:items/proc/') and self.player is not None:
            # what an effect function does to the player directly: health paid, shield added, damage added to a hit
            P = ('e', self.player.id)
            st = self.pstats()
            b0 = (self.sc(P, 'curHealth') or 0, self.sc(P, 'shieldHP') or 0, self.sc('#dmg', 'tmp') or 0)
            r = super().call(fid, ctx, macro)
            b1 = (self.sc(P, 'curHealth') or 0, self.sc(P, 'shieldHP') or 0, self.sc('#dmg', 'tmp') or 0)
            if b1[0] < b0[0]:
                self.log.append((self.t, 'cost', dict(v=b0[0] - b1[0], fn=fid, **st)))
            if b1[1] > b0[1]:
                self.log.append((self.t, 'shield', dict(v=b1[1] - b0[1], fn=fid, **st)))
                self.log.append((self.t, 'shield', dict(v=b1[1], fn=fid, **st)))
            if b1[2] > b0[2]:
                self.log.append((self.t, 'dmgadd', dict(v=b1[2] - b0[2], fn=fid, **st)))
            return r
        return super().call(fid, ctx, macro)

    def _one_mod(self, t, i, ctx):
        """execute facing / rotated: the perf harness skips them (they cost nothing); the item effects that pull enemies
        or place something in front of the player need the direction."""
        k = t[i]
        if k == 'facing':
            if t[i + 1] == 'entity':
                ents = self.select(t[i + 2], ctx)
                if not ents:
                    return None, 0
                e = ents[0]
                eye = e.data.get('eye', 1.62 if e.etype in ('player', 'husk') else 0.0) if t[i + 3] == 'eyes' else 0.0
                tgt, n = (e.pos[0], e.pos[1] + eye, e.pos[2]), 4
            else:
                tgt, n = self.coords(t[i + 1:i + 4], ctx), 4
            dx, dy, dz = (tgt[j] - ctx.pos[j] for j in range(3))
            if dx == dy == dz == 0:
                return ctx, n
            return ctx.copy(rot=(math.degrees(-math.atan2(dx, dz)), math.degrees(-math.atan2(dy, math.hypot(dx, dz))))), n
        if k == 'rotated' and t[i + 1] != 'as':
            rot = tuple(ctx.rot[j] + float(v[1:] or 0) if v.startswith('~') else float(v) for j, v in enumerate(t[i + 1:i + 3]))
            return ctx.copy(rot=rot), 3
        return super()._one_mod(t, i, ctx)

    def cmd(self, t, ctx):
        c = t[0]
        if c == 'time' and len(t) > 2 and t[1] == 'query':
            self.n += 1
            return self.t + GT0
        if c == 'tp' and 'facing' in t[2:]:            # tp <who> <x y z> facing ...: the position; the look is not modelled
            t = t[:t.index('facing')]
        if c == 'title':
            self.log.append((self.t, 'title', ' '.join(t[1:])))
        elif c == 'tellraw':
            self.log.append((self.t, 'tellraw', ' '.join(t[2:])))
        elif c == 'playsound':
            self.log.append((self.t, 'sound', t[1]))
        return super().cmd(t, ctx)


def new_world(dp, seed=7):
    """(s, player): the real rlk:load on a world with one player who is his own body (developer view: no avatar)."""
    dp = Path(dp)
    s = ItSim(dp / 'data/rlk/function', dp)
    random.seed(seed)
    pl = Ent('player', (0.5, 64.0, 0.5), (0.0, 0.0), ['player', 'rlk_body'])
    s.ents.append(pl)
    s.player = pl
    s.call('rlk:load', C0)
    return s, pl


def set_star(s, iid, star):
    """Enhancement stage 0-3 of one item through the real engine (items/tune/apply): the constants and the tooltip."""
    s.setsc(iid, 'enhL', star)
    s.storage.setdefault('rlk:pinv', {}).setdefault('enh', {})[iid] = star
    s.call('rlk:items/tune/apply', C0, {'id': iid})


def tooltip(s, iid):
    """The in-game name + lore lines of an item as plain text (items/build_display at the current stage)."""
    reg = s.storage['rlk:items']['registry'][iid]
    s.storage['rlk:io'] = {'src': copy.deepcopy(reg), 'id': iid}
    s.call('rlk:items/build_display', C0)
    io = s.storage['rlk:io']
    return [render(io.get('name', ''))] + [render(x) for x in io['lore']]


def tk_consts(reg_entry):
    """[(line text with {#const} marks, [tk dicts])] of a def's abilities."""
    out = []
    for line in reg_entry.get('abilities', []):
        tks = [x['tk'] for x in line.get('extra', []) if isinstance(x, dict) and 'tk' in x]
        txt = line.get('text', '') + ''.join(('{%s}' % x['tk']['c']) if 'tk' in x else render(x) for x in line.get('extra', []))
        out.append((txt, tks))
    return out


FAILS = []
COUNT = [0]


def ck(name, ok, info=''):
    COUNT[0] += 1
    if not ok:
        FAILS.append(name)
        print('FAIL', name, info)
    return ok


def summary(title):
    n = COUNT[0]
    print(f'{title}: {n - len(FAILS)}/{n} passed' + ('' if not FAILS else f' — FAILED: {", ".join(FAILS[:40])}'))
    return 1 if FAILS else 0
