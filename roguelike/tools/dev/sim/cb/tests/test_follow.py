#!/usr/bin/env python3
"""test_follow.py: round Z, lane ZV (tools/dev/plan/combat/z_brief.md, zv_progress.md): the body follows the camera.

    python3 test_follow.py <datapack root> [section ...] [--report] [--json=out.json] [--seed=N]
      sections: static walk model hold life cost       (default: all)
    (run from a copy of tools/dev/sim outside the datapack, as every suite)

The user (round Z): 「그냥 걸어다닐 때 캐릭터가 시점을 뒤늦게 따라오면서 뚝뚝 끊기는 현상이 있어.」 The camera is the real player on the
seat on the avatar (a mannequin); the visible body of 아를레키노 · 스커크 · 나비아 is eleven item displays (rlk_pm). Until round Z
the displays were teleported to the avatar every tick. The 26.3 client moves the two kinds of entity differently (read with
javap, zv_progress.md 2):
  mannequin  SteppedInterpolationHandler: a queue of steps (position, ticks), a step consumed per tick; two packets in one client
             tick leave one step queued and a tick without a packet consumes it: late packets are buffered. The camera's
             chain (player -> seat -> mannequin) is placed from it in the same client tick (ClientLevel.tickPassenger ->
             Entity.positionRider).
  display    LinearInterpolationHandler (teleport_duration 1): one target, no queue. A tick without a packet = it stands
             still; two packets = it jumps to the latest. And functions run before the entities move: the display was sent
             the avatar's position of the tick before.
So the body trailed the camera by a tick of travel (0.22 b walking, 0.43 b sprinting) on every start, and on every late packet
it dropped back by that much and snapped forward. Round Z: the displays RIDE the avatar - a passenger is placed by its vehicle
in the same client tick as the camera, whatever the packets do.

  static  nothing teleports a rig display (a tp dismounts a passenger) except char/motion/ride/held; every rig / stand-in rig
          display is summoned 1.8 b over the feet with the rider tag and no cull box; its translation has the rider height
          taken out; `rotate` takes one entity (every rotate of the rig runs `as` each display)
  walk    the REAL view/move + char/motion/tick + the scheduled char/motion/ride/late for a walk (stand, walk, sprint with the
          round Y ramp, a 90 degree camera turn, a strafe, a stop, a jump, a wall) in a small world (the avatar's vanilla
          physics after the functions; passengers placed by their vehicle after it moved): at the end of every tick every rig
          display is a passenger of the avatar, 1.8 b over its feet, and faces as the avatar; for 스커크 and 나비아 too
  model   the client model of both entity kinds fed with that server trace, 3 frames per tick (60 fps), tick parity 0 / 1,
          with even packets and with late packets (seeded): the body-to-camera offset of every frame. Pass line - what a
          person calls smooth: the offset never exceeds 0.02 b (1.6 px in the user's video, where 0.2159 b = 17 px) and never
          changes by more than 0.02 b from one frame to the next. The same trace with the old follow (a display teleported to
          the avatar before it moves) must FAIL that line and show the one-tick lag: the model is not blind.
  hold    a camera hold shrinks the avatar after char/motion/tick has run (mboss/cam/hold -> veil_in, later in rlk:tick): in
          that same tick ride/late takes the rig off and keeps it 1.8 b over the feet (the client never draws it at the
          shrunk rider point); it follows by tp while held; in the tick the veil goes it rides again. A crouched mannequin
          (#dgCr cb 1: the rider point is at 1.5 b) keeps the stand-in rig off the same way.
  life    the avatar made anew (view/spawn kills everything tagged rlk_view) and a character swap: the rig rides the new avatar
          at the end of the same tick; a stray tp of the rig is repaired at the end of the tick
  cost    commands per tick of char/motion/tick + ride/late while standing / walking (printed; bounded)
Prints one line per check; exit 1 on any failure.
"""
import json
import math
import random
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / 'lib'))
from psim import PSim, Ent, Ctx  # noqa: E402
import mcsim  # noqa: E402

ARGS = [a for a in sys.argv[1:] if not a.startswith('-')]
FLAGS = [a for a in sys.argv[1:] if a.startswith('--')]
DP = Path(ARGS[0]).resolve()
ONLY = set(ARGS[1:])
FN = DP / 'data/rlk/function'
FAILS, NOK = [], [0]
RIDE_Y = 1.8                      # a standing mannequin at scale 1 carries its passengers at its height (Avatar.STANDING_DIMENSIONS)
CROUCH_Y = 1.5                    # ... crouching (Avatar.POSES)
WALK = 0.2159                     # #viewWalk 2159 (b / tick)
PASS_OFF = 0.02                   # b: the largest body-to-camera offset a frame may show
PASS_STEP = 0.02                  # b: the largest change of that offset from one frame to the next
C0 = Ctx(None, (0, 0, 0), (0, 0))


def flag(name, default=None):
    for a in FLAGS:
        if a == f'--{name}':
            return True
        if a.startswith(f'--{name}='):
            return a.split('=', 1)[1]
    return default


def ck(name, ok, info=''):
    if ok:
        NOK[0] += 1
        print(f'ok   {name}')
    else:
        FAILS.append(name)
        print(f'FAIL {name}' + (f'  -- {str(info)[:700]}' if info != '' else ''))
    return ok


def want(name):
    return not ONLY or name in ONLY


def code(p):
    return [l for l in p.read_text(encoding='utf-8').split('\n') if l.strip() and not l.lstrip().startswith('#')]


# ================================================================================================== the world
class FSim(PSim):
    """psim + what the follow needs: passengers (`ride`, `execute on vehicle|passengers`, a tp dismounts its target and carries
    its passengers), `rotate`, the input predicates, the avatar's Motion / OnGround / scale, `schedule function ... 1t` (run by
    end_tick() after the tick functions, as ServerLevel.tickTime does), the avatar's physics."""
    WALL_X = None                  # a wall: the avatar's box (0.6 wide) cannot pass x = WALL_X
    FLOOR = 64.0

    def __init__(self, root):
        super().__init__(root)
        self.keys = set()
        self.motion = {}
        self.sched = []
        self.mods = {}             # entity id -> {modifier id: amount} on minecraft:scale (add_multiplied_total)
        self.synced = set()        # entity ids whose NBT a command wrote this tick (Entity.load -> needsSync)

    # ---- helpers
    @staticmethod
    def veh(e):
        return getattr(e, 'veh', None)

    def riders(self, e):
        return [p for p in self.ents if p.alive and self.veh(p) is e]

    def scale(self, e):
        v = 1.0
        for a in self.mods.get(e.id, {}).values():
            v *= 1.0 + a
        return v

    def rider_y(self, e):
        return (CROUCH_Y if e.data.get('pose') == 'crouching' else RIDE_Y) * self.scale(e)

    def one(self, sel, ctx):
        es = [ctx.ex] if sel == '@s' else self.select(sel, ctx)
        return [e for e in es if e is not None]

    # ---- commands
    def cmd(self, t, ctx):
        c = t[0]
        if c == 'ride' and len(t) >= 3:
            self.n += 1
            es = self.one(t[1], ctx)
            if t[2] == 'dismount':
                ok = 0
                for e in es:
                    if self.veh(e) is not None:
                        e.veh = None
                        ok = 1
                return ok
            vs = self.one(t[3], ctx)
            if len(es) != 1 or len(vs) != 1 or self.veh(es[0]) is not None or vs[0] is es[0]:
                return 0                                   # (RideCommand.mount: one target, not already riding)
            es[0].veh = vs[0]
            es[0].pos = [vs[0].pos[0], vs[0].pos[1] + self.rider_y(vs[0]), vs[0].pos[2]]
            return 1
        if c == 'rotate' and len(t) == 4:
            self.n += 1
            es = self.one(t[1], ctx)
            if len(es) != 1:                                # (RotateCommand: EntityArgument.entity() - a single entity)
                raise NotImplementedError('rotate takes one entity: ' + ' '.join(t))
            es[0].rot = [ctx.rot[i] + float(v[1:] or 0) if v.startswith('~') else float(v) for i, v in enumerate(t[2:4])]
            return 1
        if c in ('tp', 'teleport') and len(t) >= 3:
            es = self.one(t[1], ctx)
            before = {e.id: list(e.pos) for e in es}
            for e in es:
                e.veh = None                                # Entity.teleport: a passenger stops riding
            r = super().cmd(['tp'] + t[1:], ctx)
            for e in es:
                d = [e.pos[i] - before[e.id][i] for i in range(3)]
                for p in self.riders(e):                    # teleportSameDimension: the passengers go with it
                    p.pos = [p.pos[i] + d[i] for i in range(3)]
            return r
        if c == 'attribute' and len(t) >= 4:
            self.n += 1
            es = self.one(t[1], ctx)
            if not es:
                raise KeyError('attribute: no entity')      # (the command fails: execute store writes 0)
            e, attr = es[0], t[2].replace('minecraft:', '')
            if t[3] == 'get':
                sc = float(t[4]) if len(t) > 4 else 1.0
                base = {'scale': self.scale(e), 'jump_strength': 0.42}.get(attr, 1.0)
                return int(base * sc)
            if attr == 'scale' and t[3] == 'modifier':
                m = self.mods.setdefault(e.id, {})
                if t[4] == 'add':
                    m[t[5]] = float(t[6])
                elif t[4] == 'remove':
                    m.pop(t[5], None)
            return 1
        if c == 'schedule' and t[1] == 'function':
            self.n += 1
            if t[2] not in self.sched:
                self.sched.append(t[2])
            return 1
        if c == 'kill' and len(t) == 2:
            r = super().cmd(t, ctx)
            for e in self.ents:
                if self.veh(e) is not None and not self.veh(e).alive:
                    e.veh = None
            return r
        if c == 'data' and len(t) >= 5 and t[1] == 'merge' and t[2] == 'entity':
            self.n += 1
            m = re.search(r'pose:"(\w+)"', t[4])
            for e in self.one(t[3], ctx):
                if m:
                    e.data['pose'] = m.group(1)
            return 1
        if c == 'data' and len(t) >= 5 and t[1] == 'get' and t[2] == 'entity':
            self.n += 1
            es = self.one(t[3], ctx)
            if not es:
                raise KeyError('data get: no entity')
            sc = float(t[5]) if len(t) > 5 else 1.0
            m = re.match(r'(Pos|Rotation|Motion)\[(\d)\]', t[4])
            if m:
                src = {'Pos': es[0].pos, 'Rotation': es[0].rot, 'Motion': self.motion.get(es[0].id, [0.0, 0.0, 0.0])}[m.group(1)]
                return math.floor(src[int(m.group(2))] * sc)
            if t[4] == 'Health':
                return int(1024 * sc)
            return 0
        if c == 'effect' or (c == 'item' and len(t) > 3 and t[2] == 'entity' and not t[3].startswith('@s')):
            self.n += 1
            return 1
        return super().cmd(t, ctx)

    def store(self, spec, v, ctx):
        if spec[1] == 'entity' and spec[3].startswith('Motion['):
            for e in self.one(spec[2], ctx):
                self.motion.setdefault(e.id, [0.0, 0.0, 0.0])[int(spec[3][7])] = (v or 0) * float(spec[5])
                self.synced.add(e.id)
            return None
        return super().store(spec, v, ctx)

    def execute(self, t, ctx):
        i = 0
        while i < len(t) and t[i] != 'run':
            k = t[i]
            if k in ('if', 'unless') and t[i + 1] == 'predicate' and t[i + 2].startswith('rlk:in_'):
                if (t[i + 2][7:] in self.keys) == (k == 'unless'):
                    return 0
                t = t[:i] + t[i + 3:]
                continue
            if k in ('if', 'unless') and t[i + 1:i + 3] == ['data', 'entity'] and t[i + 4] == '{OnGround:1b}':
                es = self.one(t[i + 3], ctx) if i == 0 else None
                if es is None:
                    break                                   # (the executor is not known yet: handled after the `as`)
                if (bool(es) and bool(es[0].data.get('OnGround', 1))) == (k == 'unless'):
                    return 0
                t = t[:i] + t[i + 5:]
                continue
            if k == 'on':
                if i != 0:
                    break
                rel = t[1]
                if rel == 'vehicle':
                    es = [self.veh(ctx.ex)] if ctx.ex is not None and self.veh(ctx.ex) is not None else []
                elif rel == 'passengers':
                    es = self.riders(ctx.ex) if ctx.ex is not None else []
                else:
                    es = []
                last = 0
                for e in es:
                    last = self.execute(t[2:], ctx.copy(ex=e))
                return last
            if k == 'as' or k == 'at':
                break                                       # psim recurses with the rest: this method sees it again
            if k in ('if', 'unless') and t[i + 1] == 'score':
                i += 6 if t[i + 4] == 'matches' else 7
                continue
            break
        return super().execute(t, ctx)

    # ---- the end of a server tick
    def end_tick(self, av):
        """The scheduled functions (ServerLevel.tickTime: after every tick function), then the entities: the avatar's vanilla
        travel (LivingEntity.travel: move by Motion, a blocked axis loses its speed, gravity 0.08, drag 0.98, ground friction
        0.6 x 0.91 from the ground state before the move), then its passengers at the rider point (Entity.positionRider)."""
        sched, self.sched = self.sched, []
        for f in sched:
            self.call(f, C0)
        if av is not None and av.alive:
            m = self.motion.setdefault(av.id, [0.0, 0.0, 0.0])
            for i in range(3):
                if abs(m[i]) < 0.003:
                    m[i] = 0.0
            was = bool(av.data.get('OnGround', 1))
            nx, ny, nz = av.pos[0] + m[0], av.pos[1] + m[1], av.pos[2] + m[2]
            if self.WALL_X is not None and nx > self.WALL_X - 0.3:
                nx, m[0] = self.WALL_X - 0.3, 0.0
            if ny <= self.FLOOR:
                ny, m[1], ground = self.FLOOR, 0.0, 1
            else:
                ground = 0
            av.pos = [nx, ny, nz]
            av.data['OnGround'] = ground
            f = 0.6 * 0.91 if was else 0.91
            m[0], m[1], m[2] = m[0] * f, (m[1] - 0.08) * 0.98, m[2] * f
        for e in self.ents:
            v = self.veh(e)
            if v is not None and v.alive:
                e.pos = [v.pos[0], v.pos[1] + self.rider_y(v), v.pos[2]]
        self.gt = getattr(self, 'gt', 0) + 1


def world(charn=5):
    """A player (the camera) and its avatar on a floor, the pack loaded, a rig character selected. -> (sim, player, avatar)"""
    Ent._n = 0
    s = FSim(FN)
    pl = Ent('player', (0.5, 64.0, 0.5), (0.0, 0.0), ['player'])
    s.ents.append(pl)
    s.player = pl
    s.call('rlk:load', C0)
    s.sched = []
    pid = ('e', pl.id)
    for o in ('dead', 'vMap', 'pkMode', 'pmActive', 'pmMoveLock', 'dashMoveT', 'swHold', 'vAimT', 'buT', 'nvA', 'clAuto', 'arSk', 'javQ',
              'skBurst', 'clBurst', 'rnQ', 'nfPT', 'nfQ', 'rnDie', 'skDash', 'rdCam', 'devMode', 'pmVisible'):
        s.setsc(pid, o, 0)
    s.setsc(pid, 'moveSpeed', 100)
    s.setsc('#charN', 'tmp', charn)
    s.setsc('#active', 'room', 0)
    s.setsc('#combat', 'room', 0)
    s.setsc('#mbLive', 'mb', 0)
    s.setsc('#inStale', 'view', 0)
    av = new_avatar(s, (0.5, 64.0, 0.5))
    return s, pl, av


def new_avatar(s, pos, yaw=0.0):
    av = Ent('mannequin', pos, (yaw, 0.0), ['rlk_view', 'rlk_av', 'rlk_body', 'rlk_pet'])
    av.data['OnGround'] = 1
    s.ents.append(av)
    if not s.select('@e[tag=rlk_vmk,limit=1]', C0):
        s.ents.append(Ent('marker', pos, (0.0, 0.0), ['rlk_view', 'rlk_vmk']))
    s.motion[av.id] = [0.0, 0.0, 0.0]
    return av


def pctx(s):
    p = s.player
    return Ctx(p, tuple(p.pos), tuple(p.rot))


def rig(s, tag='rlk_pm'):
    return [e for e in s.ents if e.alive and e.etype == 'item_display' and tag in e.tags]


def tick(s, av, keys=(), cam_yaw=None, mid=None):
    """One server tick in rlk:tick's order: view/move (line 39's part that moves the avatar), char/motion/tick (player/tick),
    `mid` (what runs later in rlk:tick: a camera hold), the scheduled functions, the entities. -> commands run by the rig's
    own functions (char/motion/tick + the scheduled ones)."""
    s.keys = set(keys)
    s.synced = set()
    if cam_yaw is not None:
        s.player.rot = [cam_yaw, 0.0]
    s.call('rlk:view/move', pctx(s))
    n0 = s.n
    s.call('rlk:char/motion/tick', pctx(s))
    n1 = s.n - n0
    if mid:
        mid(s)
    n0 = s.n
    s.end_tick(av)
    return n1 + (s.n - n0)


# the walk of the brief: stand, walk, sprint (the round Y ramp), a camera turn, a strafe, a stop, a jump, a wall
SCRIPT = ([((), 0.0)] * 10 + [(('f',), 0.0)] * 30 + [(('f', 'sprint'), 0.0)] * 30 + [(('f',), 0.0)] * 10 + [(('f',), 90.0)] * 20
          + [(('l',), 90.0)] * 10 + [((), 90.0)] * 10 + [(('f',), 90.0)] * 2 + [(('f', 'jump'), 90.0)] * 1 + [(('f',), 90.0)] * 17
          + [(('f',), -90.0)] * 30 + [((), -90.0)] * 10)
SEGMENTS = [('stand', 0, 10), ('walk start', 10, 16), ('walk', 16, 40), ('sprint ramp', 40, 48), ('sprint', 48, 70), ('walk again', 70, 80),
            ('camera turn', 80, 100), ('strafe', 100, 110), ('stop', 110, 120), ('jump', 120, 140), ('wall', 140, 170), ('end', 170, 180)]


def run_walk(charn=5, wall=True):
    """-> the per-tick trace of the server: the avatar after the tick's move (what the client is sent), whether its NBT was
    written (needsSync: its move packet goes out this tick), and the rig: riding? / where the functions left it."""
    s, pl, av = world(charn)
    trace = []
    for k, (keys, yaw) in enumerate(SCRIPT):
        # the wall stands 2.5 b ahead of where the last leg starts (the avatar walks toward +x with the camera at yaw -90)
        s.WALL_X = (trace[139]['av'][0] + 2.5) if wall and k >= 140 else None
        n = tick(s, av, keys, yaw)
        parts = rig(s)
        head = next((e for e in parts if 'rlk_pm_head' in e.tags), None)
        trace.append({'k': k, 'av': tuple(av.pos), 'yaw': av.rot[0], 'sync': av.id in s.synced, 'n': n,
                      'parts': len(parts), 'riding': sum(1 for e in parts if s.veh(e) is av),
                      'rig': tuple(head.pos) if head else None, 'rig_yaw': head.rot[0] if head else None,
                      'rig_bad': [sorted(e.tags)[-1] for e in parts if any(abs(e.pos[i] - head.pos[i]) > 1e-9 for i in range(3))] if head else []})
    return s, trace


# ================================================================================================== the client model
def lerp(a, b, t):
    return tuple(a[i] + (b[i] - a[i]) * t for i in range(3))


class Stepped:
    """SteppedInterpolationHandler (a living entity; steps = EntityType.updateInterval = 2 for a mannequin)."""

    def __init__(self, pos):
        self.pos = self.target = self.last = tuple(pos)
        self.q, self.cst, self.rem, self.speed = [], 0.0, 0.0, 1.0

    def packet(self, pos, off):
        if not self.q:                                      # startInterpolating: not active -> setStartingPoint(entity position)
            self.last, self.cst = self.pos, 1.0
        self.q.append((tuple(pos), off))                    # addSteps: one step per PositionStep, with its tick offset
        self.rem += off
        self.target = tuple(pos)

    def tick(self):
        if not self.q:
            return
        while True:                                         # getNewPositionAndRotation
            if not self.q:
                self.pos = self.target
                break
            p, n = self.q[0]
            if self.cst < n:
                self.pos = lerp(self.last, p, self.cst / n)
                break
            self.cst -= n
            self.last = p
            self.q.pop(0)
        f3 = max(self.rem / 2.0, 1.0)                       # advance(tick speed 1, steps 2)
        self.speed += 0.5 * (f3 - self.speed)
        if self.speed < self.rem:
            adv = self.speed
        else:
            adv, self.speed = self.rem, 1.0
        self.cst += adv
        self.rem -= adv


class Linear:
    """LinearInterpolationHandler (a display; steps = teleport_duration = 1): one target, no queue."""

    def __init__(self, pos):
        self.pos = self.target = tuple(pos)
        self.left = 0

    def packet(self, pos):
        self.target, self.left = tuple(pos), 1

    def tick(self):
        if self.left > 0:
            self.pos = lerp(self.pos, self.target, 1.0 / self.left)
            self.left -= 1


def packets(trace, parity):
    """ServerEntity.sendChanges for the avatar: the movement block runs when its NBT was written this tick (Entity.load sets
    needsSync: view/move stores Motion on every walking tick) or on the type's interval (2); a move packet when the position
    changed, its step carrying the ticks since the block last ran (SteppedInterpolationTracker)."""
    out, since, sent = [], 0, None
    for r in trace:
        since += 1
        pk = None
        if r['sync'] or (r['k'] + parity) % 2 == 0:
            if sent is not None and r['av'] != sent:
                pk = (r['av'], since)
            sent, since = r['av'], 0
        out.append(pk)
    return out


def arrivals(n, noise, seed):
    """When the packets of server tick k reach the client (ms): 50 k + 25, or with late packets - about one in eight arrives
    40-90 ms late (a tick without a packet, then two together), the rest within +-8 ms; never out of order."""
    rnd = random.Random(seed)
    out, prev = [], 0.0
    for k in range(n):
        a = 50.0 * k + 25.0
        if noise:
            a += rnd.uniform(40.0, 90.0) if rnd.random() < 0.125 else rnd.uniform(-8.0, 8.0)
        prev = max(prev, a)
        out.append(prev)
    return out


def client(trace, follow, parity=0, noise=False, seed=1):
    """-> per frame (3 a tick): (server tick shown, offset of the body from the avatar's own place (b), the two positions).
    follow: 'ride' (the display is a passenger: placed by the mannequin in the same client tick), 'tp' (the display is sent
    `rig` of the trace: where the functions left it), 'old' (the display is sent the avatar's place before the tick's move:
    the follow before round Z)."""
    pk = packets(trace, parity)
    arr = arrivals(len(trace), noise, seed)
    start = trace[0]['av']
    man, disp = Stepped(start), Linear(start)
    dsent = start
    up = (trace[0]['rig'][1] - trace[0]['av'][1]) if trace[0]['rig'] else 0.0
    frames, k = [], 0
    prev_m = prev_d = start
    for j in range(len(trace) + 4):
        now = 50.0 * (j + 1)
        while k < len(trace) and arr[k] <= now:
            if pk[k]:
                man.packet(*pk[k])
            if follow != 'ride':
                # ('tp': the display's own height over the feet - 0 before round Z, the rider height now - is not the follow's fault)
                dpos = (trace[k - 1]['av'] if k else start) if follow == 'old' else tuple(x - (up if i == 1 else 0) for i, x in enumerate(trace[k]['rig']))
                if dpos != dsent:
                    disp.packet(dpos)
                    dsent = dpos
            k += 1
        man.tick()
        if follow == 'ride':
            disp.pos = man.pos
        else:
            disp.tick()
        for p in (1 / 6, 3 / 6, 5 / 6):
            m, d = lerp(prev_m, man.pos, p), lerp(prev_d, disp.pos, p)
            frames.append((j, math.dist(m, d), m, d))
        prev_m, prev_d = man.pos, disp.pos
    return frames


def stats(frames, a=0, b=10 ** 9):
    off = [f[1] for f in frames if a <= f[0] < b]
    step = [abs(frames[i][1] - frames[i - 1][1]) for i in range(1, len(frames)) if a <= frames[i][0] < b]
    snaps = sum(1 for x in step if x > 0.03)
    return {'max': max(off, default=0.0), 'mean': sum(off) / max(1, len(off)), 'step': max(step, default=0.0), 'snaps': snaps,
            'over': sum(1 for x in off if x > PASS_OFF), 'frames': len(off)}


# ================================================================================================== sections
def t_static():
    bad_tp, rot_multi, summons, bad_sum = [], [], 0, []
    for p in sorted(FN.rglob('*.mcfunction')):
        rel = p.relative_to(FN).as_posix()[:-11]
        for l in code(p):
            if re.search(r'\b(tp|teleport) @e\[[^\]]*\brlk_(pm|pl|prd)\b(?!_basis)[^\]]*\]', l) and rel != 'char/motion/ride/held':
                bad_tp.append(rel)
            m = re.search(r'\brotate (@\S+) ', l)
            if m and m.group(1).startswith('@e') and 'limit=1' not in m.group(1):
                rot_multi.append(f'{rel}: {m.group(1)}')
            if l.startswith('summon minecraft:item_display') and re.search(r'"rlk_p[ml]"', l) and rel.startswith('char/motion/'):
                summons += 1
                tr = re.search(r'transformation:\{translation:\[(-?[\d.]+)f,(-?[\d.]+)f,(-?[\d.]+)f\]', l)
                ok = (l.startswith(f'summon minecraft:item_display ~ ~{RIDE_Y} ~ ') and '"rlk_prd"' in l and 'width:0f,height:0f' in l
                      and 'teleport_duration:1' in l and tr is not None)
                # the torso's top (hips 0.75 + 0.75 b over the feet) and the head sit there in every first frame, +- a crouch / a lean
                if ok and re.search(r'"rlk_p[ml]_(body|head)"', l) and not -1.25 <= float(tr.group(2)) <= 0.15:
                    ok = False
                if not ok:
                    bad_sum.append(rel)
    ck('static: nothing teleports a rig display (rlk_pm / rlk_pl / rlk_prd) except char/motion/ride/held - a tp dismounts a passenger',
       not bad_tp, sorted(set(bad_tp))[:8])
    ck('static: every `rotate` names one entity (@s or limit=1): the command takes a single entity', not rot_multi, rot_multi[:5])
    ck(f'static: the {summons} rig / stand-in rig displays are summoned {RIDE_Y} b over the feet with the rider tag rlk_prd, no cull box '
       f'(width / height 0) and the rider height taken out of the translation (torso top and head at 0.3..1.65 b over the feet)',
       summons >= 11 * 70 and not bad_sum, (summons, sorted(set(bad_sum))[:6]))
    late = code(FN / 'char/motion/ride/late.mcfunction') if (FN / 'char/motion/ride/late.mcfunction').exists() else []
    held = code(FN / 'char/motion/ride/held.mcfunction') if (FN / 'char/motion/ride/held.mcfunction').exists() else []
    on = code(FN / 'char/motion/ride/on.mcfunction') if (FN / 'char/motion/ride/on.mcfunction').exists() else []
    sched = [p.relative_to(FN).as_posix()[:-11] for p in sorted(FN.rglob('*.mcfunction')) if any('schedule function rlk:char/motion/ride/late 1t' in l for l in code(p))]
    ck('static: char/motion/ride/on mounts each rider on the avatar (one `ride` per display), ride/held dismounts and keeps the rig '
       f'{RIDE_Y} b over the feet, ride/late reads the avatar\'s scale and the crouch flag; char/motion/tick and lite/tick (+ lite/start_*) schedule it 1 t',
       len(on) == 1 and ' run ride @s mount @e[type=minecraft:mannequin,tag=rlk_av,limit=1]' in on[0]
       and any('ride @s dismount' in l for l in held) and any(l.endswith(f'~ ~{RIDE_Y} ~') and ' run tp ' in l for l in held)
       and any('minecraft:scale get 1000' in l for l in late) and any('#dgCr cb matches 1' in l for l in late)
       and sched == ['char/motion/lite/start_d', 'char/motion/lite/start_p', 'char/motion/lite/tick', 'char/motion/tick'], (on, held, late, sched))


WALKS = {}


def walk_of(charn):
    if charn not in WALKS:
        WALKS[charn] = run_walk(charn)
    return WALKS[charn]


def t_walk():
    for charn, name in ((5, '아를레키노'), (3, '스커크'), (6, '나비아')):
        s, tr = walk_of(charn)
        errs = sorted(k for k, v in s.errors.items() if k[0].startswith('rlk:char/motion') or k[0].startswith('rlk:view/move'))
        ck(f'walk ({name}): the real view/move + char/motion/tick + ride/late run without an error in the world', not errs, errs[:4])
        have = [r for r in tr if r['parts']]
        ck(f'walk ({name}): the rig stands from the first tick (11 displays) and the avatar really walks, sprints, turns, jumps and is '
           f'stopped by the wall', len(have) == len(tr) and all(r['parts'] == 11 for r in tr)
           and abs(math.dist(tr[39]['av'], tr[38]['av']) - WALK) < 1e-3 and abs(math.dist(tr[69]['av'], tr[68]['av']) - 2 * WALK) < 2e-3
           and abs(math.dist(tr[40]['av'], tr[39]['av']) - 1.4 * WALK) < 2e-3
           and max(r['av'][1] for r in tr[120:140]) > 65.0 and tr[169]['av'] == tr[160]['av'] and tr[99]['yaw'] != tr[79]['yaw'],
           (len(have), [round(math.dist(tr[i]['av'], tr[i - 1]['av']), 4) for i in (39, 40, 69)], max(r['av'][1] for r in tr[120:140]), tr[160]['av'], tr[169]['av']))
        off = [r['k'] for r in tr if r['riding'] != r['parts']]
        ck(f'walk ({name}): at the end of every one of the {len(tr)} ticks every rig display is a passenger of the avatar', not off, off[:10])
        away = [r['k'] for r in tr if r['rig'] is None or math.dist(r['rig'], (r['av'][0], r['av'][1] + RIDE_Y, r['av'][2])) > 1e-9 or r['rig_bad']]
        ck(f'walk ({name}): ... and stands {RIDE_Y} b over its feet (the rider point; the translation takes it out)', not away, away[:10])
        yaw = [r['k'] for r in tr if r['rig_yaw'] is None or abs(((r['rig_yaw'] - r['yaw'] + 180) % 360) - 180) > 1e-6]
        ck(f'walk ({name}): ... and faces as the avatar does in every tick (the yaw by `rotate`; the 45 degree a tick turn included)', not yaw, yaw[:10])


def t_model():
    s, tr = walk_of(5)
    mode = 'ride' if all(r['riding'] == r['parts'] == 11 for r in tr) else 'tp'
    seed = int(flag('seed', 7))
    table, worst = [], {'max': 0.0, 'step': 0.0}
    for noise in (False, True):
        for parity in (0, 1):
            for sd in ((seed,) if not noise else (seed, seed + 1, seed + 2, seed + 3)):
                st = stats(client(tr, mode, parity, noise, sd))
                table.append((mode, noise, parity, sd, st))
                worst = {k: max(worst[k], st[k]) for k in worst}
    ck(f'model: this tree follows by `{mode}`; over the whole walk, tick parity 0 / 1, even packets and 4 seeds of late packets, no frame '
       f'shows the body more than {PASS_OFF} b from the camera\'s place (worst {worst["max"]:.4f} b) or moves it by more than {PASS_STEP} b '
       f'against the camera from one frame to the next (worst {worst["step"]:.4f} b)',
       worst['max'] <= PASS_OFF and worst['step'] <= PASS_STEP, [(m, n, p, sd, round(st['max'], 3), round(st['step'], 3)) for m, n, p, sd, st in table if st['max'] > PASS_OFF][:6])
    # the model is not blind: the same trace with the follow before round Z
    old0 = [stats(client(tr, 'old', p, False, seed), 16, 40) for p in (0, 1)]
    ck(f'model: the old follow (a display teleported to the avatar before it moves) with even packets: in the steady walk the body '
       f'trails by a tick of travel ({WALK} b) on one tick parity ({old0[0]["max"]:.4f} / {old0[1]["max"]:.4f} b) - the lag at a start',
       abs(max(o['max'] for o in old0) - WALK) < 2e-3, [(round(o['max'], 4), round(o['mean'], 4)) for o in old0])
    oldn = [stats(client(tr, 'old', p, True, sd)) for p in (0, 1) for sd in (seed, seed + 1, seed + 2, seed + 3)]
    oldw = [stats(client(tr, 'old', p, True, sd), 16, 40) for p in (0, 1) for sd in (seed, seed + 1, seed + 2, seed + 3)]
    ck(f'model: the old follow with late packets fails the pass line in every run: the body drops back and snaps forward (walking: up to '
       f'{max(o["max"] for o in oldw):.3f} b, {sum(o["snaps"] for o in oldw) / len(oldw) / 1.2:.1f} snaps a second; sprinting up to {max(o["max"] for o in oldn):.3f} b)',
       all(o['max'] > 0.15 and o['step'] > PASS_STEP for o in oldn) and all(o['snaps'] >= 2 for o in oldw),
       [(round(o['max'], 3), o['snaps']) for o in oldn])
    if flag('report') or flag('json'):
        rows = []
        for follow in ('old', mode):
            for noise in (False, True):
                for name, a, b in SEGMENTS + [('whole walk', 0, 10 ** 9)]:
                    runs = [stats(client(tr, follow, p, noise, sd), a, b) for p in (0, 1) for sd in ((seed,) if not noise else (seed, seed + 1, seed + 2, seed + 3))]
                    rows.append({'follow': follow, 'packets': 'late' if noise else 'even', 'segment': name,
                                 'max': max(r['max'] for r in runs), 'mean': sum(r['mean'] for r in runs) / len(runs),
                                 'step': max(r['step'] for r in runs), 'snaps': sum(r['snaps'] for r in runs) / len(runs),
                                 'over': sum(r['over'] for r in runs) / max(1, sum(r['frames'] for r in runs))})
        if flag('report'):
            print('     follow packets segment        max b   mean b  frame step b  snaps/run  frames over the line')
            for r in rows:
                print(f'     {r["follow"]:5s}  {r["packets"]:5s}   {r["segment"]:13s} {r["max"]:6.3f}  {r["mean"]:6.3f}  {r["step"]:6.3f}        {r["snaps"]:5.1f}      {100 * r["over"]:5.1f} %')
        if isinstance(flag('json'), str):
            Path(flag('json')).write_text(json.dumps({'rows': rows, 'trace': [{k: v for k, v in r.items() if k in ('k', 'av', 'yaw', 'sync', 'riding', 'n')} for r in tr],
                                                      'frames': {f'{fo}_{"late" if no else "even"}_p{par}': [(f[0], round(f[1], 4)) for f in client(tr, fo, par, no, seed)]
                                                                 for fo in ('old', mode) for no in (False, True) for par in (0, 1)}}))


def veil_in(s):
    for l in code(FN / 'mboss/cam/veil_in.mcfunction'):
        if 'tag=rlk_av' in l and 'minecraft:scale' in l:
            s.cmd(mcsim.split(l), C0)


def veil_out(s):
    for l in code(FN / 'mboss/cam/unveil.mcfunction'):
        if 'tag=rlk_av' in l and 'minecraft:scale' in l:
            s.cmd(mcsim.split(l), C0)


def t_hold():
    s, pl, av = world(5)
    for _ in range(12):
        tick(s, av, ('f',), 0.0)
    for _ in range(12):                                                 # (come to rest: a held avatar does not walk)
        tick(s, av, (), 0.0)
    feet = lambda: (av.pos[0], av.pos[1] + RIDE_Y, av.pos[2])          # noqa: E731
    ok0 = all(s.veh(e) is av for e in rig(s)) and len(rig(s)) == 11
    tick(s, av, (), 0.0, mid=veil_in)                                   # the first held tick: the veil comes after char/motion/tick
    r1 = (abs(s.scale(av) - 0.0625) < 1e-9, [s.veh(e) for e in rig(s)].count(None), max(math.dist(e.pos, feet()) for e in rig(s)))
    ck('hold: the camera hold\'s veil shrinks the avatar after char/motion/tick; at the end of that same tick the rig is off the avatar '
       f'and {RIDE_Y} b over its feet (not at the shrunk rider point, 0.11 b)', ok0 and r1[0] and r1[1] == 11 and r1[2] < 1e-9, (ok0, r1))
    s.motion[av.id] = [0.1, 0.0, 0.0]                                   # (pushed while held: the rig goes along as before, a tick behind)
    tick(s, av, (), 0.0)
    tick(s, av, (), 0.0)
    r2 = ([s.veh(e) for e in rig(s)].count(None), max(math.dist(e.pos, feet()) for e in rig(s)))
    ck('hold: while held the rig stays off and is kept at the avatar by tp (as before round Z: at most the tick\'s own move behind)',
       r2[0] == 11 and r2[1] < 0.06, r2)
    for _ in range(3):
        tick(s, av, (), 0.0)
    tick(s, av, (), 0.0, mid=veil_out)                                  # the hand-back, again after char/motion/tick
    r3 = (abs(s.scale(av) - 1.0) < 1e-9, sum(1 for e in rig(s) if s.veh(e) is av), max(math.dist(e.pos, feet()) for e in rig(s)))
    ck('hold: in the tick the veil goes the rig rides the avatar again, where it stood', r3[0] and r3[1] == 11 and r3[2] < 1e-9, r3)
    # the stand-in rig of a mannequin character while the avatar crouches (a dodge: player/dodge/crouch sets #dgCr cb 1)
    s, pl, av = world(1)
    pid = ('e', pl.id)
    s.setsc(pid, 'plActive', 0)
    s.call('rlk:char/motion/lite/start_d', pctx(s))
    s.end_tick(av)
    lite = rig(s, 'rlk_pl')
    a = (len(lite), sum(1 for e in lite if s.veh(e) is av), s.sc(pid, 'plActive'))
    s.call('rlk:player/dodge/crouch', pctx(s))
    s.call('rlk:char/motion/lite/tick', pctx(s))
    s.end_tick(av)
    b = (av.data.get('pose'), [s.veh(e) for e in lite].count(None), max((math.dist(e.pos, (av.pos[0], av.pos[1] + RIDE_Y, av.pos[2])) for e in lite), default=9))
    s.call('rlk:player/dodge/stand', pctx(s))
    s.call('rlk:char/motion/lite/tick', pctx(s))
    s.end_tick(av)
    c = sum(1 for e in lite if s.veh(e) is av)
    ck('hold: the stand-in rig (루미네; char/motion/lite) rides the avatar from its first tick; while the mannequin crouches (rider point at '
       f'1.5 b) it is taken off and kept {RIDE_Y} b over the feet; it rides again in the tick the mannequin stands',
       a == (11, 11, 1) and b[0] == 'crouching' and b[1] == 11 and b[2] < 1e-9 and c == 11, (a, b, c))


def t_life():
    s, pl, av = world(5)
    for _ in range(5):
        tick(s, av, ('f',), 0.0)
    old = rig(s)
    s.cmd(mcsim.split('kill @e[tag=rlk_view]'), C0)                    # view/spawn's first line: the avatar and its rig go
    av2 = new_avatar(s, (3.5, 64.0, 7.5), 30.0)
    tick(s, av2, (), 0.0)
    new = rig(s)
    ck('life: the avatar made anew (view/spawn kills everything tagged rlk_view): at the end of the tick a new rig rides the new avatar',
       len(new) == 11 and not set(e.id for e in new) & set(e.id for e in old) and all(s.veh(e) is av2 for e in new)
       and all(math.dist(e.pos, (av2.pos[0], av2.pos[1] + RIDE_Y, av2.pos[2])) < 1e-9 for e in new), (len(new), [s.veh(e) is av2 for e in new]))
    s.setsc('#charN', 'tmp', 3)                                         # a character swap: the rig of the other character
    tick(s, av2, (), 0.0)
    tick(s, av2, (), 0.0)
    sw = rig(s)
    ck('life: a character swap (아를레키노 -> 스커크): the old rig goes and the new one rides the avatar',
       len(sw) == 11 and not set(e.id for e in sw) & set(e.id for e in new) and all(s.veh(e) is av2 for e in sw), (len(sw),))
    s.cmd(mcsim.split('tp @e[tag=rlk_pm] 0.0 70.0 0.0'), C0)             # a stray tp (nothing in the pack does it): repaired
    was = [s.veh(e) for e in rig(s)].count(None)
    tick(s, av2, (), 0.0)
    ck('life: a rig knocked off the avatar by a tp rides it again at the end of the next tick', was == 11 and all(s.veh(e) is av2 for e in rig(s)))
    s.cmd(mcsim.split('tp @e[tag=rlk_av,limit=1] 20.5 64.0 -4.5'), C0)   # the avatar teleported (a dodge step, a room change): the riders go with it
    ck('life: a tp of the avatar keeps its riders (they are carried along)', all(s.veh(e) is av2 for e in rig(s))
       and all(math.dist(e.pos, (20.5, 64.0 + RIDE_Y, -4.5)) < 1e-9 for e in rig(s)))


def t_cost():
    s, tr = walk_of(5)
    stand, idle = min(r['n'] for r in tr[1:8]), max(r['n'] for r in tr[160:180])
    walk, sprint = max(r['n'] for r in tr[20:40]), max(r['n'] for r in tr[50:70])
    late = s.incl.get('rlk:char/motion/ride/late', 0) / max(1, s.ncall.get('rlk:char/motion/ride/late', 0))
    # (psim counts an `execute ... run <command>` as two. Before round Z the same four numbers were 103 / 168 / 200 / 187: the
    # follow was one tp of 11 displays, now it is one `rotate` per display - the command takes one entity - and ride/late:
    # +19 on every tick, measured on the 26.3 server at about 12 microseconds a tick, zv_progress.md 5)
    ck(f'cost: char/motion/tick + ride/late run {stand} commands on a standing tick ({idle} while the idle clip plays), at most {walk} '
       f'walking and {sprint} sprinting (<= 130 / 195 / 230 / 215: five more than the line of lane ZV since the gait observer reads the place of the avatar through rlk:util/pos_at - more commands, no NBT read of the avatar and its riders); ride/late itself {late:.0f} a tick (<= 9)',
       stand <= 130 and idle <= 195 and walk <= 230 and sprint <= 215 and late <= 9, (stand, idle, walk, sprint, late))


for name, fn in (('static', t_static), ('walk', t_walk), ('model', t_model), ('hold', t_hold), ('life', t_life), ('cost', t_cost)):
    if want(name):
        fn()
print(f'test_follow: {NOK[0]}/{NOK[0] + len(FAILS)} passed')
if FAILS:
    print('FAILED: ' + ', '.join(FAILS[:30]))
    sys.exit(1)
