#!/usr/bin/env python3
"""drive.py: one player, enemies and the game's own entry points for the item / engraving suite (round Z lane ZI).

tick = rlk:tick's player part in its order: player/def/input -> player/tick (items/hook/tick_player, engravings/tick,
items/stat_light, the inventory scan) -> the events of the script -> items/hook/tick_world -> element/tick_world.
Events call the functions the game calls: combat/find_immediate (a basic attack swing), char/cast_skill and char/burst_go
(the cast, with their item hooks), a skill / burst damage instance built the way the characters build it (char/dmg_calc,
items/hook/burst_dmg, combat/apply_reset, char/after_hit), player/take_damage, player/heal, player/dash_go with the
dash-move hook, items/give and the removal of the real item from the inventory.
"""
import collections
import copy
import random
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from itsim import ItSim, C0, set_star  # noqa: E402
from mcsim import Ent, Ctx  # noqa: E402
from psim import pctx, snbt_dump  # noqa: E402

SCRATCH = {('#t1', 'itv'), ('#t2', 'itv')}


class World:
    def __init__(self, dp, seed=7, awake=False):
        """awake=True: the item tick never sleeps and the world tick never skips: items/hook/tick_player is replaced by
        a plain call of tick_full and the entity check of items/hook/tick_world is removed (the ungated hooks, the
        reference of the gate test). #itAw then counts exactly as in the gated world, so it is compared too."""
        dp = Path(dp)
        self.dp = dp
        s = ItSim(dp / 'data/rlk/function', dp)
        random.seed(seed)
        pl = Ent('player', (0.5, 64.0, 0.5), (0.0, 0.0), ['player', 'rlk_body'])
        s.ents.append(pl)
        s.player = pl
        s.call('rlk:load', C0)
        self.s, self.pl, self.P = s, pl, ('e', pl.id)
        self.awake = awake
        if awake:
            s.load('rlk:items/hook/tick_player')
            s.cache['rlk:items/hook/tick_player'] = ['function rlk:items/hook/tick_full']
            tw = s.load('rlk:items/hook/tick_world')
            s.cache['rlk:items/hook/tick_world'] = [l for l in tw if 'tag=rlk_ie,limit=1] run return 0' not in l]
        s.setsc(self.P, 'invCap', 18)
        s.setsc(self.P, 'level', 30)
        self.mobs = []
        self.trace = []
        for _ in range(5):
            self.tick()

    # ------------------------------------------------------------ helpers
    def sc(self, k, o='tmp'):
        return self.s.sc(k, o) or 0

    def psc(self, o):
        return self.s.sc(self.P, o) or 0

    def setp(self, o, v):
        self.s.setsc(self.P, o, v)

    def pc(self):
        return pctx(self.s)

    def tick(self, n=1, ev=None):
        s = self.s
        for _ in range(n):
            s.t += 1
            c = self.pc()
            s.call('rlk:player/def/input', c)
            s.call('rlk:player/tick', c)
            if ev:
                ev(self)
                ev = None
            s.call('rlk:items/hook/tick_world', C0)
            s.call('rlk:element/tick_world', C0)
            self.mobs = [m for m in self.mobs if m in s.ents]
            if self.rec:
                self.trace.append(self.state())

    rec = False

    def state(self):
        """Everything a player or another function can observe: scores, storage rlk:pinv, entities (type, tags,
        position, scores), minus the two scratch registers that only the full item tick writes."""
        s = self.s
        P = self.P
        sc = {}
        es = collections.defaultdict(list)
        for (h, o), v in s.scores.items():
            if type(h) is tuple:
                if h == P:
                    sc[('PLAYER', o)] = v
                else:
                    es[h[1]].append((o, v))
            elif (h, o) not in SCRATCH:
                sc[(h, o)] = v
        ents = sorted(((e.etype, tuple(sorted(e.tags)), tuple(round(x, 3) for x in e.pos), tuple(sorted(es.get(e.id, ()), key=repr)))
                       for e in s.ents if e is not self.pl), key=repr)
        return {'sc': sc, 'ents': ents, 'st': snbt_dump(s.storage.get('rlk:pinv', {}))}

    # ------------------------------------------------------------ items
    def give(self, iid, star=3):
        s = self.s
        s.call('rlk:items/give', self.pc(), {'id': iid})
        self.tick(2)
        have = (s.storage.get('rlk:pinv', {}).get('enh', {}).get(iid)) or 0
        for _ in range(max(0, star - have)):
            s.call('rlk:items/enh_add', self.pc(), {'id': iid})
            s.setsc(self.P, 'invDirty', 2)
        self.tick(3)

    def take(self, iid):
        """The real item leaves the inventory (sold / thrown): its slot is emptied and the inventory event fires."""
        s = self.s
        inv = self.pl.data.get('inv', {})
        hit = [k for k, it in inv.items()
               if it and it.get('c', {}).get('minecraft:custom_data', {}).get('rlk', {}).get('id') == iid]
        for k in hit:
            del inv[k]
        s.call('rlk:player/inv/dirty', self.pc())
        s.setsc(self.P, 'invDirty', 2)
        return len(hit)

    def count(self, iid):
        return self.psc('it_' + iid)

    # ------------------------------------------------------------ enemies
    def mob(self, hp=10 ** 8, pos=(0.5, 64.0, 2.5), tags=()):
        s = self.s
        e = Ent('husk', pos, (180.0, 0.0), ['rlk_mob', 'rlk_zmob'] + list(tags))
        s.ents.append(e)
        for o, v in (('mhpM', hp), ('mhpC', hp), ('mlv', 30), ('mres', 0), ('elAct', 0), ('hbT', 0)):
            s.setsc(('e', e.id), o, v)
        self.mobs.append(e)
        return e

    def hp(self, m):
        return self.s.sc(('e', m.id), 'mhpC')

    # ------------------------------------------------------------ events
    def mark(self):
        return len(self.s.log)

    def events(self, since=0, kind='apply'):
        return [d for (t, k, d) in self.s.log[since:] if k == kind]

    def basic(self):
        self.setp('atkCD', 0)
        self.s.call('rlk:combat/find_immediate', self.pc())

    def cast_skill(self):
        self.setp('skillCd', 0)
        self.setp('pmMoveLock', 0)
        self.s.call('rlk:char/cast_skill', self.pc())

    def cast_burst(self):
        self.setp('burstCd', 0)
        self.setp('energy', 10 ** 7)
        self.s.call('rlk:char/burst_go', self.pc())

    def hit(self, coef=100, elem=0, burst=False, targets=None, skill=True):
        """One skill (or burst) damage instance on the enemies: the frame every character uses."""
        s = self.s
        c = self.pc()
        s.call('rlk:char/dmg_calc', c, {'coef': coef})
        if not skill:
            s.setsc('#skillDmg', 'tmp', 0)
        if burst:
            s.call('rlk:items/hook/burst_dmg', c)
        s.setsc('#elem', 'tmp', elem)
        s.setsc('#elU', 'tmp', 1000 if elem else 0)
        s.setsc('#dmgBase', 'tmp', s.sc('#dmg', 'tmp'))
        for m in (targets or list(self.mobs)):
            if m in s.ents:
                s.call('rlk:combat/apply_reset', Ctx(m, tuple(m.pos), tuple(m.rot)))
        s.call('rlk:char/after_hit', c)

    def hurt(self, dmg=500):
        s = self.s
        s.setsc('#dmgIn', 'tmp', dmg)
        for k in ('#hcK', '#hcC', '#hcNP', '#hcND'):
            s.setsc(k, 'tmp', 0)
        s.call('rlk:player/take_damage', self.pc())

    def heal(self, n):
        self.s.setsc('#heal', 'tmp', n)
        self.s.call('rlk:player/heal', self.pc())

    def dash(self, move=6):
        """The dash: the per-dash hook, then the dash-move hook on each of `move` ticks (player/dash_move_tick's call)."""
        s = self.s
        s.call('rlk:items/hook/on_dash', self.pc())
        for k in range(move, 0, -1):
            self.setp('dashMoveT', k)
            s.call('rlk:items/hook/on_dash_move', self.pc())
            self.setp('dashMoveT', k - 1)
            self.tick()

    def set_star(self, iid, star):
        set_star(self.s, iid, star)

    def errors(self):
        return {k: v for k, v in self.s.errors.items()
                if 'health_tick' not in str(k) and 'hunger' not in str(k) and 'reg_item' not in str(k)}


def snapshot(w):
    return copy.deepcopy(w)
