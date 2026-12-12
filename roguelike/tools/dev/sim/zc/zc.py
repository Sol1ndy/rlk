#!/usr/bin/env python3
"""zc.py (round Z, lane ZC): the seven characters' kits in the offline tick simulator (tools/dev/sim/ze).

  python3 zc.py prof  <roguelike> [--chars a,b] [--json out.json]     commands a tick per kit function, per character and phase
  python3 zc.py trace <roguelike A> <roguelike B> [--chars a,b] [--skip obj,holder:obj]
                                                                       the same script on two trees, state compared every tick
  (prof and trace take --force: shards / echoes / dew are set by hand so that every icon is in the world, see FORCE)
  python3 zc.py icons <roguelike A> <roguelike B>                      the riding icons' translations against the old tp offsets

One script per character (deterministic): lobby idle 80 ticks, lobby walk 120 ticks (W + sprint, the camera turns), then a run:
the first door, the second zone, 4 lasting mobs, and a 520-tick fight: a click every 7 ticks, the skill (left) at 20 / 260,
the skill (right, held 14 ticks) at 70 / 330, the burst at 130 / 400 with the energy filled, the player walks at the nearest mob.
Run from a copy of tools/dev/sim (sim/README.md section 1): this file sits in <copy>/zc/, the simulator in <copy>/ze/.
"""
import collections
import hashlib
import json
import math
import sys
import threading
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
for cand in (HERE.parent / 'ze', HERE / 'ze'):
    if (cand / 'zsim.py').exists():
        sys.path.insert(0, str(cand))
        break
import zsim  # noqa: E402
from zsim import Ctx, COUNTERS  # noqa: E402
from zworld import Meter, new_world, start_run, walker, click, doors, move_body, zone_of, mobs, body, pctx, face  # noqa: E402
import zprofile as zp  # noqa: E402

CHARS = ('lumine', 'skirk', 'clorinde', 'arlecchino', 'navia', 'ronova', 'nefer')
KO = {'lumine': '루미네', 'skirk': '스커크', 'clorinde': '클로린드', 'arlecchino': '아를레키노', 'navia': '나비아', 'ronova': '로노바',
      'nefer': '네페르'}
PARTS = ('ents', 'scores', 'storage', 'out', 'sched', 'blocks')


def bctx(s):
    """as the camera player, at the body (the context combat/on_attack gives the cast functions)."""
    b = body(s)
    return Ctx(s.player, tuple(b.pos), tuple(b.rot))


FORCE = {'lobby': {'navia': {'nvS': 5}, 'ronova': {'rnE1': 5, 'rnE2': 9}, 'nefer': {'nfDew': 2}},
         'fight': {'ronova': {'rnE1': 3, 'rnE3': 7}, 'nefer': {'nfDew': 3}}}
FORCED = [False]      # --force: the stacks that put the icons in the world are set by hand (the same on both trees of a trace):
#                       shards / echoes / dew before the lobby walk, echoes / dew again at tick 40 of the fight


def force(s, cid, where):
    if FORCED[0]:
        for obj, v in FORCE[where].get(cid, {}).items():
            s.setsc(('e', s.player.id), obj, v)


def fight_script(cid=None, period=7):
    def before(s, k):
        if k == 40 and cid:
            force(s, cid, 'fight')
        ms = mobs(s)
        b = body(s)
        P = ('e', s.player.id)
        if ms:
            tgt = min(ms, key=lambda e: math.dist(e.pos, b.pos))
            face(s, tgt.pos)
            s.inputs = {'f'} if math.dist(tgt.pos, b.pos) > 2.2 else set()
        else:
            s.inputs = set()
        if k % period == 0:
            click(s)
        if k in (20, 260):
            s.call('rlk:char/cast_skill_l', bctx(s))
        if 70 <= k < 84 or 330 <= k < 344:
            s.call('rlk:char/cast_skill_r', bctx(s))
        if k in (128, 398):
            s.setsc(P, 'energy', 9999999)
        if k in (130, 400):
            s.call('rlk:char/cast_burst', bctx(s))
        if (s.sc(P, 'curHealth') or 0) * 2 < (s.sc(P, 'maxHealth') or 0):
            s.setsc(P, 'curHealth', s.sc(P, 'maxHealth'))
    return before


def scenario(dp, cid, on_phase):
    """Runs the script; on_phase(name, s, n, before) must run n ticks (Meter or plain)."""
    s = new_world(dp)
    if cid != 'lumine':
        zp.set_char(s, cid)
    for _ in range(40):
        s.tick()
    s.errors.clear()
    on_phase('lobby idle', s, 80, None)
    force(s, cid, 'lobby')
    on_phase('lobby walk', s, 120, walker(sprint=True, period=40))
    s.storage.setdefault('rlk:config', {})['start_char'] = cid      # a run starts with the start character
    start_run(s)
    d = doors(s, 1)[0]
    b = body(s)
    dx, dz = d.pos[0] - b.pos[0], d.pos[2] - b.pos[2]
    L = math.hypot(dx, dz)
    s.inputs = set()
    move_body(s, (d.pos[0] - dx / L * 2.0, 201.0, d.pos[2] - dz / L * 2.0))
    for _ in range(5):
        s.tick()
    z2 = zone_of(s, 2)
    move_body(s, (z2.pos[0], z2.pos[1], z2.pos[2]))
    for _ in range(26):
        s.tick()
    zp.set_mobs(s, 4, hp=300000)
    on_phase('room, mobs, no input', s, 60, None)
    on_phase('fight', s, 520, fight_script(cid))
    return s


KIT_PREFIX = ('rlk:char/',)


def is_kit(f):
    return f.startswith('rlk:char/') and not f.startswith('rlk:char/motion/') and not f.startswith('rlk:char/cine/')


def prof(dp, chars, out):
    res = {}
    for cid in chars:
        res[cid] = {}

        def on_phase(name, s, n, before, cid=cid):
            m = Meter(s).run(n, before)
            su = m.summary()
            kit = {f: (m.incl[f] / n, m.selfc[f] / n) for f in m.incl if is_kit(f)}
            kit_self = sum(v[1] for v in kit.values())
            cost = collections.Counter()
            for f, c in m.fcost.items():
                if is_kit(f):
                    cost.update(c)
            top = sorted(kit.items(), key=lambda x: -x[1][1])[:14]
            res[cid][name] = {'cmds': su['cmds']['avg'], 'max': su['cmds']['max'], 'kit_self': kit_self,
                              'char_tick': m.incl.get('rlk:char/tick', 0) / n, 'hotbar': m.incl.get('rlk:char/hotbar', 0) / n,
                              'motion': m.incl.get('rlk:char/motion/tick', 0) / n,
                              'cost': {k: cost[k] / n for k in COUNTERS if cost[k]}, 'top': top}
            c = res[cid][name]['cost']
            print(f'[{KO[cid]} / {name}] tick {su["cmds"]["avg"]:.0f} (max {su["cmds"]["max"]}) | kit self {kit_self:.1f} | char/tick incl '
                  f'{res[cid][name]["char_tick"]:.1f} hotbar {res[cid][name]["hotbar"]:.1f} | scans {c.get("scans", 0):.1f} '
                  f'nbt r/w {c.get("nbt_r", 0):.2f}/{c.get("nbt_w", 0):.2f} tp {c.get("tp", 0):.2f} macro {c.get("macro", 0):.2f} '
                  f'pkt {c.get("pkt", 0):.2f}', flush=True)
            for f, (inc, slf) in top[:10]:
                print(f'      {slf:7.2f} self {inc:8.2f} incl  {f}')
        s = scenario(dp, cid, on_phase)
        if s.errors:
            print('   sim errors:', s.errors.most_common(6))
    if out:
        Path(out).write_text(json.dumps(res, ensure_ascii=False, indent=1), encoding='utf-8')


# ---- what the trace compares -------------------------------------------------------------------------------------------------
# Three intended differences between the tree before round Z lane ZC and after it are taken out of the comparison, and each is
# checked in its own way instead of being ignored:
#  1. rlk_nvsh / rlk_rnec (the icons beside the avatar) ride the avatar now. Compared: the place they are DRAWN at, relative to the
#     avatar (entity place + yaw-turned translation; riding = the avatar's rider point, feet + 1.8), and their yaw. Before, the place
#     was taken from where the avatar stood when the follow function ran (the avatar may move again later in the tick: the
#     icon was a step behind a walking body); riding, from where it stands at the end of the tick.
#  2. rlk_rncat / rlk_nfcat (the floating catalysts) ride one carrier (rlk_rncat_r / rlk_nfcat_r). Compared: the place of every piece
#     (riding = the carrier's place). Not compared: the pieces' yaw (turned every 10th tick now, the client interpolates),
#     teleport_duration (2 -> 10), the carrier itself, storage cat.yaw.
#  3. scratch scores of the new helpers, and the 1-tick schedule of char/krd/late.
CARRIER = {'rlk_rncat_r', 'rlk_nfcat_r'}
CAT = {'rlk_rncat', 'rlk_nfcat'}
ICON = {'rlk_nvsh', 'rlk_rnec'}
SCRATCH = {('#krdSc', 'tmp'), ('#krdOn', 'tmp'), ('#catRd', 'tmp'), ('#catY', 'tmp'), ('#t1', 'tmp'), ('#t2', 'tmp'), ('#arMkOff', 'tmp')}
#  4. one text: the Arlecchino summary line of the burst's heal (4 % / 10 % -> 30 % / 40 %, what the burst does and its own text says).
#  5. `particle` lines without ^ coordinates: the rotation of the context is not compared (the red glow of Ronova's catalyst is
#     now placed `at` the carrier, whose yaw is 0, instead of `at` the turning centre piece; the place is compared).
TEXT_FIX = (('생명의 계약의 4% + 공격력의 10%', '해소한 생명의 계약의 30% + 공격력의 40%'),)


def _attrs(e):
    # the simulator notes an attribute as soon as it is read (base null, no modifier): `attribute <avatar> scale get` of
    # char/krd/late is a read, not a change
    return json.dumps({k: v for k, v in e.attrs.items() if not (isinstance(v, dict) and v.get('base') is None and not v.get('mods'))},
                      sort_keys=True)


def _fix(x):
    for a, b in TEXT_FIX:
        x = x.replace(a, b)
    return x


def _out(o):
    if isinstance(o, tuple) and o and isinstance(o[0], str) and o[0].startswith('particle ') and '^' not in o[0] and len(o) >= 3:
        return o[:2] + (None,) + tuple(o[3:])
    return o
RIDER_Y = 1.8
COVER = ('rlk_nvsh', 'rlk_rnec', 'rlk_rncat_c', 'rlk_nfcat_c', 'rlk_nfdw', 'rlk_armk', 'rlk_lstar', 'rlk_nvgun')


def _drawn(e, prev_av, s):
    yaw = math.radians(e.rot[0])
    tr = [float(x) for x in (e.nbt.get('transformation', {}).get('translation') or (0, 0, 0))]
    c, sn = math.cos(yaw), math.sin(yaw)
    off = (tr[0] * c - tr[2] * sn, tr[1], tr[0] * sn + tr[2] * c)          # display-local -> world: +x = left, +z = forward
    v = getattr(e, 'vehicle', None)
    if v is not None:
        base, ref = (v.pos[0], v.pos[1] + RIDER_Y, v.pos[2]), v.pos
    else:
        base, ref = e.pos, getattr(s, 'zc_av', None)
    if ref is None:
        return None
    return tuple(round(base[i] + off[i] - ref[i], 3) for i in range(3))


def digest(s, objs, pairs, full=False, prev_av=None):
    live = [e for e in s.ents if not (set(e.tags) & CARRIER)]
    ids = {e.id: n for n, e in enumerate(live)}
    ents = []
    for e in live:
        tags = set(e.tags)
        nbt, pos, rot = e.nbt, tuple(round(x, 5) for x in e.pos), tuple(round(x, 4) for x in e.rot)
        veh = ids.get(e.vehicle.id) if getattr(e, 'vehicle', None) is not None else None
        if tags & CAT:
            nbt = {k: v for k, v in nbt.items() if k != 'teleport_duration'}
            rot, veh = None, None
        elif tags & ICON:
            tags.discard('rlk_krd')
            pos = _drawn(e, prev_av, s)
            nbt = dict(nbt)
            if 'transformation' in nbt:
                nbt['transformation'] = {k: v for k, v in nbt['transformation'].items() if k != 'translation'}
            veh = None
        ents.append((e.etype, tuple(sorted(tags)), pos, rot, tuple(round(x, 5) for x in e.motion), _fix(zsim.snbt_dump(nbt)),
                     getattr(e, 'team', None), veh, _attrs(e), json.dumps(e.effects, sort_keys=True),
                     _fix(zsim.snbt_dump(e.data.get('inv', {}))) if e.etype == 'player' else ''))
    sc = []
    for (h, o), v in s.scores.items():
        if isinstance(h, tuple):
            if h[1] not in ids:
                continue
            h = 'ent%d' % ids[h[1]]
        if o in objs or (str(h), o) in pairs or (str(h), o) in SCRATCH:
            continue
        sc.append((str(h), o, v))
    st = {}
    for k, v in s.storage.items():
        if k in ('rlk:rn', 'rlk:nf') and isinstance(v, dict) and isinstance(v.get('cat'), dict):
            v = dict(v)
            v['cat'] = {a: b for a, b in v['cat'].items() if a != 'yaw'}
        st[k] = v
    sd = _fix(zsim.snbt_dump(st))
    parts = {'ents': ents, 'scores': sorted(sc), 'storage': sd, 'out': [_out(o) for o in s.out],
             'sched': sorted((g - s.gt, f) for g, f in s.sched if f != 'rlk:char/krd/late'), 'blocks': sorted(s.blocks.items())}
    if full:
        return parts
    return [hashlib.md5(repr(parts[p]).encode()).hexdigest()[:12] for p in PARTS]


def run_trace(dp, cid, objs, pairs, stop=None):
    digs = []
    grab = {}
    cm = [0]
    seen = {}

    class Stop(Exception):
        pass

    prev = [None]

    def hook(s):
        s.trace_out = True
        av = next((e for e in s.ents if 'rlk_av' in e.tags), None)
        if stop is not None and len(digs) == stop:
            grab['st'] = digest(s, objs, pairs, full=True, prev_av=prev[0])
            raise Stop()
        digs.append(digest(s, objs, pairs, prev_av=prev[0]))
        for e in s.ents:                         # what the script covered: ticks with each kind of display in the world
            for tag in COVER:
                if tag in e.tags:
                    seen[tag] = seen.get(tag, 0) + 1
                    if getattr(e, 'vehicle', None) is not None:
                        seen[tag + ' riding'] = seen.get(tag + ' riding', 0) + 1
                    break
        prev[0] = tuple(av.pos) if av is not None else None
        cm[0] = s.n
    zsim.TICK_HOOKS[:] = [hook]
    cls = zsim.ZSim
    orig = cls.call

    def call(self, fid, ctx, macro=None):
        # where the avatar stands when the follow function of the icons runs (a free icon is placed from there)
        if fid in ('rlk:char/navia/sh_tick', 'rlk:char/ronova/ec_tick', 'rlk:char/krd/held'):
            av = next((e for e in self.ents if 'rlk_av' in e.tags and e.alive), None)
            self.zc_av = tuple(av.pos) if av is not None else None
        return orig(self, fid, ctx, macro)
    cls.call = call
    try:
        scenario(dp, cid, lambda name, s, n, before: Meter(s).run(n, before))
    except Stop:
        return grab['st']
    finally:
        zsim.TICK_HOOKS[:] = []
        cls.call = orig
    return digs, cm[0], seen


def trace(A, B, chars, skip):
    import ztrace
    objs = {x for x in skip if ':' not in x}
    pairs = {tuple(x.split(':', 1)) for x in skip if ':' in x}
    bad = 0
    for cid in chars:
        da, ca, _ = run_trace(A, cid, objs, pairs)
        db, cb, seen = run_trace(B, cid, objs, pairs)
        cov = ', '.join(f'{k} {v}' for k, v in sorted(seen.items())) or 'none'
        first = next((k for k in range(min(len(da), len(db))) if da[k] != db[k]), None)
        if first is None and len(da) != len(db):
            first = min(len(da), len(db))
        if first is None:
            print(f'ok   {KO[cid]}: {len(da)} ticks equal; commands {ca} -> {cb} ({(cb - ca) * 100.0 / max(1, ca):+.2f} %)', flush=True)
            print(f'     kit displays in the world, entity-ticks (tree B): {cov}', flush=True)
            continue
        bad += 1
        which = [PARTS[i] for i in range(len(PARTS)) if da[first][i] != db[first][i]]
        print(f'DIFF {KO[cid]}: first different tick {first} of {len(da)} ({", ".join(which)})', flush=True)
        sa = run_trace(A, cid, objs, pairs, stop=first)
        sb = run_trace(B, cid, objs, pairs, stop=first)
        ztrace.diff_states(sa, sb)
    print('TRACE', 'EQUAL' if not bad else f'DIFFERENT for {bad} character(s)')
    return 1 if bad else 0


def icons(A, B):
    """The arithmetic of the riding icons, line by line: new translation = old translation + (old tp offset; height - 1.8)."""
    import re
    bad = n = 0
    for ch, build, tick in (('navia', 'sh_build', 'sh_tick'), ('ronova', 'ec_build', 'ec_tick')):
        fa = Path(A) / 'data/rlk/function/char' / ch
        fb = Path(B) / 'data/rlk/function/char' / ch
        tps = re.findall(r'positioned \^(-?[\d.]+) \^(-?[\d.]+) \^(-?[\d.]+) run tp ', (fa / (tick + '.mcfunction')).read_text(encoding='utf-8'))
        offs = {float(h): (float(x), float(z)) for x, h, z in tps}
        rx = re.compile(r'summon minecraft:block_display ~ ~([\d.]+) ~ \{.*?translation:\[(-?[\d.]+)f,(-?[\d.]+)f,(-?[\d.]+)f\]')
        la = [m for m in map(rx.search, (fa / (build + '.mcfunction')).read_text(encoding='utf-8').split('\n')) if m]
        lb = [m for m in map(rx.search, (fb / (build + '.mcfunction')).read_text(encoding='utf-8').split('\n')) if m]
        if len(la) != len(lb) or not la:
            print(f'FAIL {ch}/{build}: {len(la)} summon lines before, {len(lb)} after')
            bad += 1
            continue
        for k, (ma, mb) in enumerate(zip(la, lb)):
            h = float(ma.group(1))
            ox, oz = offs[h]
            want = (float(ma.group(2)) + ox, float(ma.group(3)) + h - RIDER_Y, float(ma.group(4)) + oz)
            got = tuple(float(mb.group(i)) for i in (2, 3, 4))
            n += 1
            if float(mb.group(1)) != RIDER_Y or any(abs(want[i] - got[i]) > 5e-4 for i in range(3)):
                bad += 1
                print(f'FAIL {ch}/{build} summon line {k}: height {mb.group(1)}, translation {got}, expected {want}')
        print(f'{ch}/{build}: {len(la)} summon lines, old tp offsets {sorted(offs.items())}')
    print('ICONS', 'OK' if not bad else 'FAIL', f'({n} lines: drawn place = rider point + turned translation = the old tp place + the old translation)')
    return 1 if bad else 0


def main():
    a = sys.argv[1:]
    mode = a[0]
    chars, out, skip = CHARS, None, []
    rest = []
    i = 1
    while i < len(a):
        if a[i] == '--chars':
            chars = a[i + 1].split(',')
            i += 2
        elif a[i] == '--json':
            out = a[i + 1]
            i += 2
        elif a[i] == '--force':
            FORCED[0] = True
            i += 1
        elif a[i] == '--skip':
            skip = [x for x in a[i + 1].split(',') if x]
            i += 2
        else:
            rest.append(a[i])
            i += 1
    if mode == 'prof':
        prof(rest[0], chars, out)
        return 0
    if mode == 'icons':
        return icons(rest[0], rest[1])
    return trace(rest[0], rest[1], chars, skip)


if __name__ == '__main__':
    box = []
    t = threading.Thread(target=lambda: box.append(main()))
    t.start()
    t.join()
    sys.exit(box[0] if box else 3)
