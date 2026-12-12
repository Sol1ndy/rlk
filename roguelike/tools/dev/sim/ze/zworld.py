#!/usr/bin/env python3
"""zworld.py (round Z, lane ZE): the scenarios the profile and the before / after traces run - the game's own entry points
(`rlk:load`, the lobby, `rlk:run/start`, a door, a zone's fight, a mid-boss / special boss test start), driven by a scripted
player (camera yaw, movement keys, clicks on the input shield in front of the eyes).

Every scenario is deterministic for a given tree (seeded `random`), so the same scenario on two trees can be compared tick
for tick (ztrace.py)."""
import collections
import math
import sys
import threading
from pathlib import Path

sys.dont_write_bytecode = True
sys.setrecursionlimit(200000)
threading.stack_size(512 * 1024 * 1024)
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from zsim import ZSim, Ctx, COUNTERS, Byte  # noqa: E402

ROOT = Ctx(None, (0.0, 0.0, 0.0), (0.0, 0.0))


def pctx(s):
    p = s.player
    return Ctx(p, tuple(p.pos), tuple(p.rot))


def body(s):
    for e in s.ents:
        if e.alive and 'rlk_body' in e.tags:
            return e
    return s.player


class Meter:
    """Per-tick command and cost counts over a span of ticks, with the inclusive command count per function."""

    def __init__(self, s):
        self.s = s
        self.rows = []          # per tick: Counter of COUNTERS
        self.incl = collections.Counter()
        self.selfc = collections.Counter()
        self.fcost = collections.defaultdict(collections.Counter)
        self.worst = None       # (cmds, tick index, incl delta of that tick)
        self.ents = []

    def tick(self, before=None, after=None):
        s = self.s
        n0 = s.n
        c0 = collections.Counter(s.cost)
        i0 = collections.Counter(s.incl)
        s0 = collections.Counter(s.selfc)
        f0 = {f: collections.Counter(c) for f, c in s.fcost.items()}
        if before:
            before(s)
        s.tick()
        if after:
            after(s)
        row = collections.Counter(s.cost)
        row.subtract(c0)
        row['cmds'] = s.n - n0
        self.rows.append(row)
        self.ents.append(len(s.ents))
        di = collections.Counter(s.incl)
        di.subtract(i0)
        self.incl.update(di)
        ds = collections.Counter(s.selfc)
        ds.subtract(s0)
        self.selfc.update(ds)
        for f, c in s.fcost.items():
            d = collections.Counter(c)
            d.subtract(f0.get(f, {}))
            self.fcost[f].update(d)
        if self.worst is None or row['cmds'] > self.worst[0]:
            self.worst = (row['cmds'], len(self.rows) - 1, +di, +row)

    def run(self, n, before=None, after=None):
        for k in range(n):
            self.tick((lambda s, k=k: before(s, k)) if before else None, (lambda s, k=k: after(s, k)) if after else None)
        return self

    def summary(self):
        n = len(self.rows)
        out = {'ticks': n, 'ents': round(sum(self.ents) / n)}
        for k in COUNTERS:
            v = sorted(r[k] for r in self.rows)
            out[k] = {'avg': sum(v) / n, 'p50': v[n // 2], 'max': v[-1]}
        return out

    def top(self, k=25):
        n = len(self.rows)
        return [(f, v / n, self.selfc[f] / n) for f, v in self.incl.most_common(k)]

    def top_cost(self, key, k=8):
        n = len(self.rows)
        return sorted(((f, c[key] / n) for f, c in self.fcost.items() if c[key]), key=lambda x: -x[1])[:k]


# ------------------------------------------------------------------ the world
def new_world(dp, seed=1, char=None):
    """Server start with one player who joins: rlk:load, the lobby is built, the avatar spawns (40 ticks)."""
    fn = Path(dp) / 'data/rlk/function'
    s = ZSim(fn, seed)
    s.player = s.add_ent('player', (0.5, 64.0, 0.5), (0.0, 0.0), [])
    s.player.data['eye'] = 1.62
    s.call('rlk:load', ROOT)
    for _ in range(40):
        s.tick()
    if char:
        s.call('rlk:char/setup', pctx(s), {'c': char}) if False else None
    return s


def click(s):
    """A left click this tick: the input shield in front of the eyes records it (interaction `attack`)."""
    for e in s.ents:
        if e.alive and 'atkBlock' in e.tags:
            e.nbt['attack'] = {'player': [0, 0, 0, 1], 'timestamp': s.gt}
            e.data['attacker'] = s.player
            return True
    return False


def walker(turn=3.0, sprint=False, period=40):
    """Hold W and sweep the camera: straight for `period` ticks, then turn `turn` degrees a tick for 30 ticks."""
    def before(s, k):
        s.inputs = {'f'} | ({'sprint'} if sprint else set())
        if k % (period + 30) >= period:
            s.player.rot[0] = (s.player.rot[0] + turn + 180) % 360 - 180
    return before


def face(s, target):
    b = body(s)
    dx, dz = target[0] - b.pos[0], target[2] - b.pos[2]
    s.player.rot[0] = math.degrees(math.atan2(-dx, dz))


def start_run(s):
    """rlk:run/start as the player (the dungeon area counts as prepared; no start-item pick so the run begins at once)."""
    s.storage.setdefault('rlk:room', {})['ready'] = Byte(1)
    s.storage.setdefault('rlk:config', {})['start_picks'] = 0
    s.inputs = set()
    s.call('rlk:run/start', pctx(s))
    for _ in range(40):
        s.tick()
    return s


def doors(s, dst=None):
    out = [e for e in s.ents if e.alive and 'rlk_door' in e.tags]
    if dst is not None:
        out = [e for e in out if s.sc(('e', e.id), 'dst') == dst and s.sc(('e', e.id), 'dvis') == 1]
    return out


def move_body(s, pos):
    """Put the body (avatar) somewhere, as a walk would over time (the camera player rides along)."""
    b = body(s)
    b.pos = [float(pos[0]), float(pos[1]), float(pos[2])]
    b.motion = [0.0, 0.0, 0.0]
    s._carry(b)


def zone_of(s, zid):
    for e in s.ents:
        if e.alive and 'rlk_zone' in e.tags and s.sc(('e', e.id), 'zid') == zid:
            return e
    return None


def mobs(s):
    return [e for e in s.ents if e.alive and 'rlk_zmob' in e.tags]
