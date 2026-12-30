#!/usr/bin/env python3
"""build_field.py: the wild valley map of the 홍련 pack (map lane; design tools/dev/plan/split/map.md).

    python3 tools/build_field.py [--stats]

Reads tools/field_terrain.py (the shared terrain the arena theme tools/mboss_arena_hr_field.py also builds from) and writes:
  data/rlk/structure/field/*.nbt       one structure template per piece (a chunk column, cut to the part outside the arena box)
  data/rlk/function/field/**           init, the sliced build (build/start ... build/done), gates, data, the sky
  data/minecraft/dimension/overworld.json   the flat world (grass_block top at y 200, plains, no features / structures / lakes)
  data/rlk/timeline/arena_sky.json + data/minecraft/tags/timeline/in_overworld.json   the arena's nights
                                       (a timeline over the vanilla day: one night per look at its clock ARENA_CLOCK; the moon's comes up along the last approach)
  data/rlk/function/flow/on_field_built.mcfunction   an empty hook stub, only when missing (the flow lane owns it)
The generator owns data/rlk/function/field/** and data/rlk/structure/field/** (stale files there are removed). Byte-stable:
two runs give the same tree.

Runtime (scoreboard objective `field`, storage rlk:field):
  rlk:field/build/start   (re)build everything: the valley pieces one step per tick, then the arena (mboss/arena/hr_field
                          rebuild job), then #fieldBuilt field 1 and the hook rlk:flow/on_field_built
  #fieldStep field = pieces steps done (0..#fieldSteps), #fieldPhase field: 0 idle, 1 valley, 2 arena, 3 done,
                          4 failed (the arena job ended without its stamp ARENA_TRIES times)
  rlk:field/gate/<1..4>/close | open, rlk:field/gate/arena/close | open (the barrier ring cells in the arrival gap);
                          a close does nothing and fails while a creature (not a display / marker / item) is in its cells
  rlk:field/init          the objective, the world's gamerules (the clock frozen, no natural spawning, no weather), the
                          sky loop; idempotent (load)
  rlk:field/sky/tick      (a 1-t schedule loop from init) the frozen clock follows the player: field_terrain.sky_clock
                          (#fieldSky field 1 = on, the default; 0 = off, the flow lane sets the time itself)
  rlk:field/data          storage rlk:field map: spawn, zones, gates, arena entry line / respawn, floor bounds
"""
import json
import math
import multiprocessing
import os
import random
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
ROOT = TOOLS.parent
sys.path.insert(0, str(TOOLS))
sys.dont_write_bytecode = True
import field_terrain as T  # noqa: E402
import field_nbt as N  # noqa: E402
import field_cards as F  # noqa: E402
import field_door as D  # noqa: E402
import mboss_arena_hr_field as A  # noqa: E402
import mboss_arena_rd_plane as P  # noqa: E402
from mboss_arena_hr_field import REED_FACING  # noqa: E402

FN = ROOT / 'data/rlk/function'
ST = ROOT / 'data/rlk/structure/field'
DATA_VERSION = 5023              # 26.3 (server jar version.json world_version)
STEP_BUDGET = 5000               # blocks placed per build tick (pieces are grouped up to this; a piece is never split)
WINDOW = 3                       # steps whose chunks are forceloaded ahead of the running step
AIR_TOP_PAD = 2                  # the air fill reaches this far over a piece's highest block (re-runs clear old leftovers)
ARENA_STAMP = 'hr_field@2:moon'
FIELD_STAMP = 'field@2'              # the valley as this pack builds it (raise it when its blocks have changed; 1 = without the gate to 일심정토, never written)
APPROACH_Z = (57, 164)           # the last steps of the path, from the edge of the arena box to where the sun is down: lit by lanterns only
REEDS_FROM, LEAD_X, LEAD_Y = 150, (850, 905), 209       # the arena's reeds begin beside the path: from here north, thicker towards the field
POSTS = ((62, 1), (72, -1), (86, 1), (100, -1), (114, 1), (128, -1), (142, 1))     # the lanterns beside it: (z, side: -1 west, 1 east)
CARDS_Z = 150                    # north of this the cards of the arena's sky are looked after (they are seen from z ~ 100 on)
ARENA_TRIES = 3                  # the arena job is started again when it ends without its stamp, up to this many times
GAMERULES = ('advance_time', 'advance_weather', 'spawn_mobs', 'spawn_monsters', 'spawn_patrols', 'spawn_phantoms',
             'spawn_wandering_traders', 'spawn_wardens')     # all false in the map world (26.3 names)
OCCUPANT = ('type=!minecraft:marker,type=!minecraft:item_display,type=!minecraft:block_display,type=!minecraft:text_display,'
            'type=!minecraft:interaction,type=!minecraft:area_effect_cloud,type=!minecraft:item,type=!minecraft:experience_orb')

# the soils of the reeds that vanilla does not count as soil
REED_STONES = ('soul_soil', 'tuff', 'tuff_bricks', 'cobbled_deepslate', 'deepslate_tiles')

# the arena seam: the arrival gap (registry walls) and the respawn / entry
GAP_X = (879, 881)
ENTRY = {'x0': 878.0, 'x1': 884.0, 'z': 33.0}           # crossing to z < 33.0 (northward) inside x0..x1 = in the arena
RESPAWN = (880.5, 201.0, 42.5, 180.0, 0.0)              # outside the gap, facing north (yaw 180)


# ---------------------------------------------------------------------------------------------------------------
# the region and its pieces

def bounds():
    xs = [p[0] for p in T.PATH]
    zs = [p[1] for p in T.PATH]
    x0, x1 = math.floor(min(xs)) - 90, math.ceil(max(xs)) + 90
    z0, z1 = math.floor(min(zs)) - 90, math.ceil(max(zs)) + 90
    # the far ridges north of the arena
    z0 = min(z0, -175)
    return x0, z0, x1, z1


def chunk_order():
    """[(cx, cz)]: every chunk column of the region, from the spawn end (south) to the arena in a serpentine (compact
    forceload windows)"""
    x0, z0, x1, z1 = bounds()
    out = []
    for i, cz in enumerate(range(z1 // 16, z0 // 16 - 1, -1)):
        cxs = list(range(x0 // 16, x1 // 16 + 1))
        out += [(cx, cz) for cx in (reversed(cxs) if i % 2 else cxs)]
    return out


def chunk_rects(cx, cz):
    """[(x0, z0, x1, z1) ...]: the parts of a chunk column to build (outside the arena box and the other arenas' boxes);
    [] when nothing stands there"""
    ax0, az0, ax1, az1 = cx * 16, cz * 16, cx * 16 + 15, cz * 16 + 15
    if not any(T.top_y(x, z) > T.GROUND or T.walkable(x, z) for z in range(az0 - 9, az1 + 10)
               for x in range(ax0 - 9, ax1 + 10) if not T.in_arena_box(x, z)):
        return []
    rects = [(ax0, az0, ax1, az1)]
    for kx0, kz0, kx1, kz1 in (T.ARENA_BOX,) + tuple(T.KEEP_OUT):
        rects = [r for a in rects for r in _cut(*a, kx0, kz0, kx1, kz1)]
    return rects


def _cut(ax0, az0, ax1, az1, bx0, bz0, bx1, bz1):
    """the parts of rect a outside rect b (<= 4 rects)"""
    if ax1 < bx0 or ax0 > bx1 or az1 < bz0 or az0 > bz1:
        return [(ax0, az0, ax1, az1)]
    out = []
    if az0 < bz0:
        out.append((ax0, az0, ax1, bz0 - 1))
    if az1 > bz1:
        out.append((ax0, bz1 + 1, ax1, az1))
    mz0, mz1 = max(az0, bz0), min(az1, bz1)
    if ax0 < bx0:
        out.append((ax0, mz0, bx0 - 1, mz1))
    if ax1 > bx1:
        out.append((bx1 + 1, mz0, ax1, mz1))
    return out


def _pname(cx, cz, k):
    f = lambda v: f'm{-v}' if v < 0 else str(v)
    return f'c{f(cx)}_{f(cz)}' + (f'_{k}' if k else '')


def _cost(rect, blocks):
    """the build cost of a piece: its blocks + its air fill volume / 8"""
    x0, z0, x1, z1 = rect
    ymax = max(c[1] for c in blocks)
    return len(blocks) + (x1 - x0 + 1) * (z1 - z0 + 1) * (ymax + AIR_TOP_PAD - T.STAND + 1) // 8


def chunk_pieces(chunk):
    """the pieces of one chunk column: [{name, rect, chunk, blocks {(x, y, z): state}, ymax}] (natural ground cells dropped);
    a piece over the step budget is halved (along its longer side) until it fits, so no build tick places much more than
    STEP_BUDGET"""
    cx, cz = chunk
    out = []
    for k, rect in enumerate(chunk_rects(cx, cz)):
        todo = [(rect, _pname(cx, cz, k))]
        while todo:
            (x0, z0, x1, z1), name = todo.pop(0)
            raw = T.blocks_in(x0, z0, x1, z1, skip=T.in_arena_box)
            blocks = {c: b for c, b in raw.items()
                      if not (c[1] == T.GROUND and b == 'minecraft:grass_block') and c[1] >= T.GROUND - 1}
            if not blocks:
                continue
            if _cost((x0, z0, x1, z1), blocks) > STEP_BUDGET and max(x1 - x0, z1 - z0) >= 3:
                if x1 - x0 >= z1 - z0:
                    m = (x0 + x1) // 2
                    todo += [((x0, z0, m, z1), name + 'a'), ((m + 1, z0, x1, z1), name + 'b')]
                else:
                    m = (z0 + z1) // 2
                    todo += [((x0, z0, x1, m), name + 'a'), ((x0, m + 1, x1, z1), name + 'b')]
                continue
            out.append({'name': name, 'rect': (x0, z0, x1, z1), 'chunk': (cx, cz), 'blocks': blocks,
                        'ymax': max(c[1] for c in blocks)})
    return out


def pieces():
    """every piece in build order. The chunk columns are independent (field_terrain is a pure function of the column), so
    they are worked out by one process per CPU; the result does not depend on how many"""
    order = chunk_order()
    n = min(8, os.cpu_count() or 1)
    if n > 1:
        with multiprocessing.get_context('fork').Pool(n) as pool:
            got = pool.map(chunk_pieces, order, chunksize=6)
    else:
        got = [chunk_pieces(c) for c in order]
    return [p for ps in got for p in ps]


def steps(ps):
    """group consecutive pieces into build steps of <= STEP_BUDGET blocks (+ the air fill volume / 8)"""
    out, cur, cost = [], [], 0
    for p in ps:
        c = _cost(p['rect'], p['blocks'])
        p['cost'] = c
        if cur and cost + c > STEP_BUDGET:
            out.append(cur)
            cur, cost = [], 0
        cur.append(p)
        cost += c
    if cur:
        out.append(cur)
    return out


# ---------------------------------------------------------------------------------------------------------------
# writing

class Out:
    def __init__(self):
        self.files = {}

    def fn(self, rel, lines):
        self.files[FN / (rel + '.mcfunction')] = ('\n'.join(lines) + '\n').encode('utf-8')

    def raw(self, path, data):
        self.files[path] = data

    def commit(self, owned):
        for p, data in self.files.items():
            p.parent.mkdir(parents=True, exist_ok=True)
            if not p.exists() or p.read_bytes() != data:
                p.write_bytes(data)
        removed = 0
        for d in owned:
            if not d.exists():
                continue
            for p in sorted(d.rglob('*'), reverse=True):
                if p.is_file() and p not in self.files:
                    p.unlink()
                    removed += 1
                elif p.is_dir() and not any(p.iterdir()):
                    p.rmdir()
        return removed


def fmt(v):
    s = f'{v:.2f}'.rstrip('0').rstrip('.')
    return s if s not in ('-0',) else '0'


def snbt(v):
    if isinstance(v, dict):
        return '{' + ','.join(f'{k}:{snbt(x)}' for k, x in v.items()) + '}'
    if isinstance(v, (list, tuple)):
        return '[' + ','.join(snbt(x) for x in v) + ']'
    if isinstance(v, bool):
        return '1b' if v else '0b'
    if isinstance(v, int):
        return str(v)
    if isinstance(v, float):
        return fmt(v) + 'd'
    return json.dumps(v, ensure_ascii=False)


def zone_points():
    """[{id, c, r, trig, mobs}] per zone (0 spawn .. 4 elite; 5 = the final approach, no fight)"""
    out = []
    for zn, cx, cz, r, amp in T.DISCS:
        s = T.ZONE_S[zn]
        px, pz, w, (dx, dz) = T.path_at(s)
        # the trigger: where the path enters the clearing (r - 2 before the centre along the path)
        ex, ez, _w, _d = T.path_at(max(0.0, s - r + 2.0))
        mobs = []
        if zn:
            # a fan of points on the floor: in the far half of the clearing (toward the exit); in the third just before its middle, so that the
            # diamonds over their heads are near when the line about them comes (flow/ls/table)
            n, step, ahead = {1: (3, 0.55, 0.35), 2: (3, 0.7, 0.35), 3: (2, 0.7, -0.25), 4: (5, 0.6, 0.35)}[zn]
            fx, fz, _w2, (fdx, fdz) = T.path_at(s + r * ahead)
            for i in range(n):
                a = (i - (n - 1) / 2) * step
                ca, sa = math.cos(a), math.sin(a)
                vx, vz = fdx * ca - fdz * sa, fdx * sa + fdz * ca
                d = r * (0.25 if i == (n - 1) // 2 else 0.4)
                mx, mz = math.floor(fx + vx * d) + 0.5, math.floor(fz + vz * d) + 0.5
                assert T.walkable(math.floor(mx), math.floor(mz)), (zn, mx, mz)
                mobs.append((mx, 201.0, mz))
        yaw = math.degrees(math.atan2(-dx, dz)) % 360
        out.append({'id': zn, 'c': (round(cx, 2), 201.0, round(cz, 2)), 'r': r, 'trig': (round(ex, 2), 201.0, round(ez, 2)),
                    'trig_r': 4.0 if zn else 3.0, 'yaw': round(yaw, 1), 'mobs': mobs})
    return out


def spawn_point():
    s = T.ZONE_S[0] + 4.0
    x, z, w, (dx, dz) = T.path_at(s)
    yaw = math.degrees(math.atan2(-dx, dz)) % 360
    return (math.floor(x) + 0.5, 201.0, math.floor(z) + 0.5, round(yaw, 1), 0.0)


def floor_bounds():
    xs, zs = [], []
    x0, z0, x1, z1 = bounds()
    for z in range(z0, z1 + 1):
        for x in range(x0, x1 + 1):
            if T.walkable(x, z):
                xs.append(x)
                zs.append(z)
    return min(xs), min(zs), max(xs), max(zs), len(xs)


def gate_runs(n):
    """[(z, x0, x1)]: gate n's cells as rows of consecutive x"""
    rows = {}
    for x, z in sorted(T.gate_cells(n)):
        rows.setdefault(z, []).append(x)
    out = []
    for z in sorted(rows):
        xs = sorted(rows[z])
        a = xs[0]
        for i in range(1, len(xs) + 1):
            if i == len(xs) or xs[i] != xs[i - 1] + 1:
                out.append((z, a, xs[i - 1]))
                if i < len(xs):
                    a = xs[i]
    return out


def gate_back(n):
    """the floor point 4 b before gate n along the path (its clearing side): where a caller moves an occupant"""
    x, z, _w, _d = T.path_at(T.gate_s(n) - 4.0)
    x, z = math.floor(x), math.floor(z)
    assert T.walkable(x, z) and (x, z) not in T.gate_columns(), (n, x, z)
    return (x + 0.5, 201.0, z + 0.5)


def arena_gap_cells():
    """the barrier-ring cells (25 < d <= 27 from C) in the arrival gap columns x 879..881, south of C"""
    out = []
    for z in range(int(T.C[1]), int(T.C[1]) + 30):
        for x in range(GAP_X[0], GAP_X[1] + 1):
            d = math.hypot(x + 0.5 - T.C[0], z + 0.5 - T.C[1])
            if 25.0 < d <= 27.0:
                out.append((x, z))
    return out


# the nights of the arena (timeline rlk:arena_sky) per look: the sky overhead, the fog (also the sky at the horizon), the light that falls
# from the sky (colour and strength), the light that is everywhere, the stars. Measured in the client at fov 90 beside the footage. The fog of `dark`
# is a plain zero: under night vision (the black room after a death has it) the game blows any other fog up until its brightest channel is full
NIGHT = {'moon': {'sky': '#12305a', 'fog': '#2f5684', 'light': '#e6edff', 'strength': 0.40, 'ambient': '#0e1626', 'stars': 0.10},
         'crimson': {'sky': '#20123a', 'fog': '#401a3e', 'light': '#ffa199', 'strength': 0.90, 'ambient': '#1a0d14', 'stars': 0.0},
         'dark': {'sky': '#000000', 'fog': '#000000', 'light': '#ffffff', 'strength': 0.04, 'ambient': '#030305', 'stars': 0.0}}
NIGHT['plane'] = P.NIGHT                       # 라이덴's 일심정토 (its own place, west of the valley)
FOG = {k: {'fog_start_distance': 20.0, 'fog_end_distance': 95.0, 'sky_fog_end_distance': 62.0} for k in NIGHT}      # blocks
FOG['plane'] = P.FOG
NIGHT['gate'], FOG['gate'] = D.LOOK, D.AIRY     # the gate to it, while the vortex turns: a violet dusk
LAMP_TINT = '#ffb060'                           # the light of lanterns in the arena
NIGHT_FROM = T.DAY_BASE + T.SKY_KNOTS[-3][1]    # the clock where the arena's night begins to come in: the sunset of z 219 .. 165
SKY_PERIOD = 4 * 192000                         # 4 moon cycles: the clocks 114000 / 306000 / 498000 are apart in it
SKY_EDGE = 200                                  # the timeline's ramps (never seen: the clock jumps straight onto a plateau)


def _leaf(kind, probability, **kw):
    return {'particle': {'type': 'minecraft:' + kind, **kw}, 'probability': probability}


# what drifts in the air of the arena (the client makes it round the camera), and its wind
AIR = {'moon': [_leaf('cherry_leaves', 0.0005), _leaf('white_ash', 0.0010)],
       'gate': [],                                       # (made round the camera they fall right before the lens: tools/field_door.py lets the red ones fall at the gate only)
       'crimson': [_leaf('cherry_leaves', 0.0008), _leaf('tinted_leaves', 0.0010, color=[1.0, 0.16, 0.30, 1.0]), _leaf('crimson_spore', 0.0030)],
       'dark': [], 'plane': P.AIR}


def _wind(chance):
    return {'loop': 'minecraft:ambient.soul_sand_valley.loop', 'additions': {'sound': 'minecraft:block.dry_grass.ambient', 'tick_chance': chance}}


WIND = {'moon': _wind(0.015), 'gate': _wind(0.004), 'crimson': _wind(0.020), 'dark': _wind(0.015), 'plane': P.WIND}


def arena_sky_timeline():
    """timeline rlk:arena_sky (tag minecraft:in_overworld appends it after the vanilla day, so it acts last): the arena's nights.
    The clock walks from the sunset before the approach (NIGHT_FROM) to 114000 = the look moon, so its values blend in on the way in; at
    the clocks of crimson / dark (both a new-moon midnight like 114000) it stands on their plateaus. The dusk at the gate to 일심정토, the night
    there once it is open and the change between them have their own keys (field_door.hours). At every other clock it is clear
    (alpha 0). The clouds are off at every clock: their layer (y 192 .. 196) lies under the map's ground (y 200), so the only place they
    ever showed was inside the black death room (y 189 .. 202), over its button"""
    clocks = T.ARENA_CLOCK
    come = NIGHT_FROM
    assert come < clocks['moon'] and max(clocks.values()) + 5 * SKY_EDGE < SKY_PERIOD
    for c in clocks.values():
        assert c % 24000 == 18000 and c % 192000 == 114000, c       # day: midnight; moon: new moon

    def number(v, alpha):
        return {'value': v, 'alpha': alpha}

    def colour(v, alpha):
        return f'#{round(255 * alpha):02x}' + v[1:]
    shut, opened, opening = D.hours()
    assert shut[0][0] == come and opened[-1][0] < clocks['crimson'] - SKY_EDGE and opening[-1][0] < clocks['dark'] - SKY_EDGE

    def track(form, value):
        """value(look) -> the value; alpha 1 on the plateaus, 0 elsewhere"""
        keys = [(0, 'gate', 0)]
        for look, c in clocks.items():
            keys += shut if look == 'moon' else [(c - SKY_EDGE, look, 0)]
            keys += [(c, look, 1), (c + 4 * SKY_EDGE, look, 1), (c + 5 * SKY_EDGE, look, 0)] + {'moon': opened, 'crimson': opening}.get(look, [])
        return {'modifier': 'alpha_blend', 'keyframes': [{'ticks': t, 'value': form(value(k), a)} for t, k, a in keys]}

    def switch(table, off):
        keys = [(0, off)]
        for look, c in clocks.items():
            keys += [(t, table[k]) for t, k, a in shut if a > .3] if look == 'moon' else [(c - 10, off)]
            keys += [(c, table[look]), (c + 4 * SKY_EDGE, table[look]), (c + 4 * SKY_EDGE + 10, off)]
            keys += [(t, table[k] if a > .3 else off) for t, k, a in {'moon': opened, 'crimson': opening}.get(look, [])]
        return {'modifier': 'override', 'keyframes': [{'ticks': t, 'value': v} for t, v in keys]}
    vis = 'minecraft:visual/'
    tracks = {vis + 'sky_color': track(colour, lambda k: NIGHT[k]['sky']),
              vis + 'fog_color': track(colour, lambda k: NIGHT[k]['fog']),
              vis + 'sky_light_color': track(colour, lambda k: NIGHT[k]['light']),
              vis + 'sky_light_factor': track(number, lambda k: NIGHT[k]['strength']),
              vis + 'ambient_light_color': track(colour, lambda k: NIGHT[k]['ambient']),
              vis + 'star_brightness': track(number, lambda k: NIGHT[k]['stars']),
              vis + 'block_light_tint': track(colour, lambda k: LAMP_TINT),
              vis + 'cloud_color': {'modifier': 'multiply', 'keyframes': [{'ticks': 0, 'value': '#00ffffff'}]},
              # the red of the sunset in the west: half of it at the gate, none in its night
              vis + 'sunrise_sunset_color': {**track(lambda k, a: f'#{round(255 * (1 - a * (.5 if k == "gate" else 1))):02x}ffffff', lambda k: k), 'modifier': 'multiply'},
              vis + 'ambient_particles': switch(AIR, []),
              'minecraft:audio/ambient_sounds': switch(WIND, {})}
    for name in FOG['moon']:
        tracks[vis + name] = track(number, lambda k, name=name: FOG[k][name])
    # where its light level is low (4 at a midnight), the game itself darkens the corners of the screen: not over the pale water of 일심정토
    tracks['minecraft:gameplay/sky_light_level'] = {'modifier': 'alpha_blend', 'keyframes': [
        {'ticks': clocks['plane'] + t, 'value': number(15.0, a)} for t, a in ((-SKY_EDGE, 0), (0, 1), (4 * SKY_EDGE, 1), (5 * SKY_EDGE, 0))]}
    return {'clock': 'minecraft:overworld', 'period_ticks': SKY_PERIOD, 'tracks': tracks}


def posts():
    """[(x, y, z)] the lowest cell of every lantern beside the approach: on the first column outside the floor"""
    out = []
    for z, side in POSTS:
        row = [x for x in range(T.ARENA_BOX[0], T.ARENA_BOX[2] + 1) if T.walkable(x, z)]
        x = max(row) + 1 if side > 0 else min(row) - 1
        out.append((x, T.top_y(x, z) + 1, z))
    return out


def lead_in():
    """[(x, y, z, kind)] the arena's reeds beside the last steps of the path: a few at REEDS_FROM, thick at the edge of the arena box, on
    the soil of the floor and of the banks' first steps, never on the path or in a gate. The look moon's; red with the arena"""
    gates = [T.gate_box(n) for n in T.GATE_STYLE]
    out = []
    for z in range(APPROACH_Z[0], REEDS_FROM):
        near = (REEDS_FROM - z) / (REEDS_FROM - APPROACH_Z[0])
        for x in range(LEAD_X[0], LEAD_X[1] + 1):
            y = T.top_y(x, z) + 1
            if y > LEAD_Y or T.path_cell(x, z) or any(b[0] - 1 <= x <= b[3] + 1 and b[2] - 1 <= z <= b[5] + 1 for b in gates):
                continue
            if T.column_blocks(x, z, {}) not in T.PLANT_OK:
                continue
            p = 0.9 * T.smooth(0.0, 1.0, near) * (1.0 if T.fbm(x, z, 5.0, 951) > 0.45 else 0.45) * (1.0 if T.walkable(x, z) else 0.6)
            if any(T.path_cell(x + i, z + k) for i, k in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                p *= 0.5
            v = T.mix(x, z, 953)
            if v < p:
                out.append((x, y, z, 'tall' if v < 0.12 * p else 'mid'))
    return out


def approach_functions(out):
    """rlk:field/approach/*: what the valley's pieces do not know of the night in the arena. The hidden lights over the last steps of the
    path go, lanterns and the first reeds stand beside it, and the cherry crowns that reach over the edge of the arena box take its colours. Run by the
    sky loop when the chunks are there, so a world built by an older pack gets it as well"""
    z0, z1 = APPROACH_Z
    lamps = posts()
    x, y, z = lamps[-1]
    reds = 36                                                  # so far (blocks from z0) the reeds of the path turn red with the arena
    far = next(q for q in lead_in() if z0 + reds - 12 <= q[2] < z0 + reds)      # one of them: it tells whether they wear the look
    probe = 'execute in minecraft:overworld if data storage rlk:mboss {{look_hr_field:"{}"}} if block {} {} {} minecraft:pink_petals[facing={}] run function rlk:field/approach/reeds_{}'
    out.fn('field/approach/ensure', [
        '# GENERATED by tools/build_field.py. 전장으로 가는 길의 밤 단장이 아직이면 한다: 마지막 등불이 서 있으면 이미 된 것이다. rlk:field/sky/tick 이',
        '# 플레이어가 전장 쪽에 있을 때 1초에 한 번 부른다(실행자 없음). 길가의 억새가 전장과 다른 빛깔이면(바뀔 때 청크가 읽혀 있지 않았다) 맞춘다']
        + [probe.format(look, *far[:3], A.REED_FACING[was][0], name) for look, was, name in
           (('moon', 'crimson', 'moon'), ('crimson', 'moon', 'red'), ('dark', 'moon', 'red'))]
        + [f'execute in minecraft:overworld if block {x} {y + 1} {z} {A.FIRE.split("[")[0]} run return 0']
        + [f'execute in minecraft:overworld unless loaded {a} 200 {c} run return 0' for a in LEAD_X for c in (z0, z1)]
        + ['execute in minecraft:overworld run function rlk:field/approach/dress'])
    rows = ['# GENERATED by tools/build_field.py. 전장으로 가는 길(오버월드): 바닥 위의 숨은 빛을 지우고 길가에 종이 등불을 세운다. 빛은 하늘과 등불뿐이다']
    for a in range(z0, z1 + 1, 12):
        b = min(z1, a + 11)
        r = [q for q in range(T.ARENA_BOX[0], T.ARENA_BOX[2] + 1) for c in range(a, b + 1) if T.light_spot(q, c)]
        rows.append(f'fill {min(r)} {T.LIGHT_Y} {a} {max(r)} {T.LIGHT_Y} {b} minecraft:air replace minecraft:light strict')
    for x, y, z in lamps:
        rows += [f'setblock {x} {y} {z} minecraft:polished_blackstone_bricks strict', f'setblock {x} {y + 1} {z} {A.FIRE} strict',
                 f'setblock {x} {y + 2} {z} minecraft:deepslate_tile_slab[type=bottom,waterlogged=false] strict']
    rows.append('# 전장의 억새가 길가에서부터 시작된다: 마른 풀이 억새로 바뀌고, 전장에 가까울수록 빽빽하다. 길 위에는 없다')
    for a in range(z0, REEDS_FROM, 12):
        for old, kind in (('tall_dry_grass', 'tall'), ('short_dry_grass', 'mid')):
            if old == 'tall_dry_grass' or a < (z0 + REEDS_FROM) // 2:
                rows.append(f'fill {LEAD_X[0]} 201 {a} {LEAD_X[1]} {LEAD_Y} {min(a + 11, REEDS_FROM - 1)} {A.reed(kind)} replace minecraft:{old} strict')
    run = {}
    for x, y, z, kind in lead_in():
        if run.get((x, y, kind)) and run[x, y, kind][-1][1] == z - 1:
            run[x, y, kind][-1][1] = z
        else:
            run.setdefault((x, y, kind), []).append([z, z])
    rows += [f'fill {x} {y} {a} {x} {y} {b} {A.reed(kind)} replace minecraft:air strict' for (x, y, kind), ab in run.items() for a, b in ab]
    rows += [f'execute if data storage rlk:mboss {{look_hr_field:"{look}"}} run function rlk:field/approach/reeds_red' for look in ('crimson', 'dark')]
    out.fn('field/approach/dress', rows)
    out.fn('field/approach/crowns', [
        '# GENERATED by tools/build_field.py. 경기장 상자 밖으로 나간 벚나무 갓을 상자 안의 나무와 같은 빛깔로. rlk:field/cards/ensure 가 부른다',
        'execute if data storage rlk:mboss {look_hr_field:"crimson"} in minecraft:overworld run return run function rlk:field/approach/crowns_red',
        'execute if data storage rlk:mboss {look_hr_field:"dark"} in minecraft:overworld run return run function rlk:field/approach/crowns_red',
        'execute in minecraft:overworld run function rlk:field/approach/crowns_moon'])
    for name, look in (('moon', 'moon'), ('red', 'crimson')):
        out.fn(f'field/approach/crowns_{name}', [f'# GENERATED by tools/build_field.py. 상자 밖의 벚나무 갓: 겉모습 {look}(오버월드에서)']
               + A._swap(A.outer_leaves(), 'minecraft:cherry_leaves', A.cherry_leaves(look)))
        out.fn(f'field/approach/reeds_{name}', [f'# GENERATED by tools/build_field.py. 입구에서 보이는 길가의 억새: 겉모습 {look}. rlk:field/cards/look/{name} 과 field/approach/ensure 가 부른다']
               + [f'execute in minecraft:overworld run fill {LEAD_X[0]} 201 {a} {LEAD_X[1]} {LEAD_Y} {a + 11} {A.reed(kind, look)} replace '
                  f'{A.reed(kind, "crimson" if look == "moon" else "moon")} strict' for a in range(z0, z0 + reds, 12) for kind in ('tall', 'mid')])


HEAL, HEAL_STEP = 2, 267                                       # the regrowing reeds: tufts a tick, how far from one tuft to the next


def reed_functions(out):
    """rlk:field/reeds/*: the reeds fall where a heavy blow lands and stand again later. Run at a point of the floor (y 201 ..).
    cut_<r>: a disc of r blocks: stubs, a third of them pressed flat instead, a few plumes left; mow / rise: the 3 x 3 blocks of a
    place a camera looks at (all stubs / all standing); press: the 3 x 3 blocks a body slides over (what stands is pressed flat); grow: the whole field; heal: a little of it every tick, so that a long fight
    does not end on bare ground. Both looks are answered (a fill that finds nothing costs nothing); the look job stands them up too
    (tools/mboss_arena_hr_field.py look_lines)"""
    faces = [REED_FACING[k][0] for k in ('moon', 'crimson')]

    def state(face, n):
        return f'minecraft:pink_petals[facing={face},flower_amount={n}]'

    def swap(box, a, b):
        x0, z0, x1, z1 = box
        return [f'fill ~{x0 or ""} ~ ~{z0 or ""} ~{x1 or ""} ~ ~{z1 or ""} {state(f, b)} replace {state(f, a)} strict' for f in faces]
    note = '# GENERATED by tools/build_field.py (reed_functions): '
    for r in (2, 5, 9):
        rows = {}
        for dz in range(r + 1):
            rows[int(math.sqrt((r + 0.45) ** 2 - dz * dz))] = dz
        rnd = random.Random(910 + r)
        body = [c for w, dz in rows.items() for c in swap((-w, -dz, w, dz), 2, 4)]
        area = math.pi * r * r
        for _ in range(max(2, round(area / 9))):                # patches pressed flat: 1 x 2 .. 2 x 2 blocks
            a, q = rnd.uniform(0, math.tau), r * math.sqrt(rnd.uniform(0.02, 0.95))
            x, z, w, h = round(q * math.cos(a)), round(q * math.sin(a)), rnd.randint(0, 1), rnd.randint(0, 1)
            body += swap((x, z, x + w, z + h), 4, 3)
        for _ in range(round(area / 26)):                       # and a few plumes nobody hit
            a, q = rnd.uniform(0, math.tau), r * math.sqrt(rnd.uniform(0.15, 0.95))
            x, z = round(q * math.cos(a)), round(q * math.sin(a))
            body += swap((x, z, x, z), 4, 2)
        out.fn(f'field/reeds/cut_{r}', [note + f'the reeds within {r} blocks of here are cut (at a point of the arena\'s floor).'] + body)
    out.fn('field/reeds/mow', [note + 'the 3 x 3 blocks round here become stubs (the places a scene lies close to).']
           + swap((-1, -1, 1, 1), 2, 4) + swap((-1, -1, 1, 1), 3, 4))
    out.fn('field/reeds/rise', [note + 'the 3 x 3 blocks round here stand again (after rlk:field/reeds/mow).'] + swap((-1, -1, 1, 1), 4, 2))
    out.fn('field/reeds/press', [note + 'what stands on the 3 x 3 blocks round here is pressed flat (a body slides over it; field/reeds/heal raises it).']
           + swap((-1, -1, 1, 1), 2, 3))
    x0, z0, x1, z1 = int(F.CX) - 26, int(F.CZ) - 26, int(F.CX) + 25, int(F.CZ) + 25
    out.fn('field/reeds/grow', [note + 'every reed of the field stands again (the start of a fight; no executor).']
           + [f'execute in minecraft:overworld run fill {x0} 201 {z0} {x1} 201 {z1} {state(f, 2)} replace {state(f, n)} strict' for f in faces for n in (3, 4)])
    n = (x1 - x0 + 1) // 2                                      # tufts of 2 x 2 blocks: n rows of n, HEAL_STEP apart from one to the next
    assert (x1 - x0, z1 - z0) == (2 * n - 1, 2 * n - 1) and math.gcd(HEAL_STEP, n * n) == 1, 'every tuft has its turn'
    out.fn('field/reeds/heal', [
        note + f'cut and pressed reeds grow again: {HEAL} tufts of 2 x 2 blocks a tick, scattered over the field, each of',
        f'# them in turn every {n * n // HEAL / 20:.0f} s (a stub lies first and stands at the next turn). rlk:field/sky/tick, every tick near the arena.',
        '# not in the picture of a scene',
        'execute if entity @a[tag=rlk_mb_camh] run return 0',
        f'scoreboard players set #rdM field {n}'] + HEAL * [
        f'scoreboard players add #rdN field {HEAL_STEP}',
        f'execute if score #rdN field matches {n * n}.. run scoreboard players remove #rdN field {n * n}',
        'scoreboard players operation #rdX field = #rdN field',
        'scoreboard players operation #rdX field /= #rdM field',
        'scoreboard players operation #rdZ field = #rdN field',
        'scoreboard players operation #rdZ field %= #rdM field',
        'function rlk:field/reeds/heal_x'])
    out.fn('field/reeds/heal_x', [note + 'the row of the tuft whose turn it is (#rdX field).'] + [
        f'execute if score #rdX field matches {k} positioned {x0 + 2 * k} 201 {z0} run return run function rlk:field/reeds/heal_z' for k in range(n)])
    out.fn('field/reeds/heal_z', [note + 'its place in the row (#rdZ field).'] + [
        f'execute if score #rdZ field matches {k} positioned ~ ~ ~{2 * k or ""} run return run function rlk:field/reeds/sprout' for k in range(n)])
    out.fn('field/reeds/sprout', [note + 'one tuft: what lay stands, what was a stub lies.'] + swap((0, 0, 1, 1), 3, 2) + swap((0, 0, 1, 1), 4, 3))


def sky_functions(out):
    """rlk:field/sky/*: a 1-t loop (started by init) that holds the frozen clock at field_terrain.sky_clock(z of the
    player, the arena look): the same integer maths (tools/field_check.py d runs these lines against sky_clock)"""
    K = T.SKY_KNOTS
    out.fn('field/sky/tick', [
        '# GENERATED by tools/build_field.py. The frozen overworld clock follows the player along the valley (a bright day at the',
        '# spawn, sunset in Z4, dusk on the approach, the new-moon midnight in the arena; its look crimson / dark moves the',
        '# clock to timeline rlk:arena_sky\'s crimson / black sky). #fieldSky field 0 = off (the caller owns the time).',
        'schedule function rlk:field/sky/tick 1t replace',
        'execute unless score #fieldSky field matches 1 run return 0',
        'execute unless entity @a run return 0',
        'execute as @a[limit=1,sort=arbitrary] store result score #fz field run data get entity @s Pos[2]',
        f'execute if score #fz field matches ..{T.SKY_ARENA_Z} run function rlk:field/sky/arena',
        f'execute if score #fz field matches {T.SKY_ARENA_Z + 1}.. run function rlk:field/sky/valley',
        '# the gate to 일심정토 is open: before it and on the road behind it it is night, one round of the moon later on the same clock (field_door.hours); while it opens, the way there',
        f'execute if score #dr field matches 1 if score #fz field matches {D.NIGHT_Z[0]}..{D.NIGHT_Z[1]} run scoreboard players add #fieldSkyT field {D.ROUND}',
        f'execute if score #drT field matches 0.. if score #fz field matches {D.NIGHT_Z[0]}..{D.NIGHT_Z[1]} run function rlk:field/door/hour',
        '# 라이덴\'s 일심정토 (the arena rd_plane) lies beside the valley, at a z of its day: its own hour, whatever the z says',
        f'execute if entity @a[x={P.X0},y=190,z={P.Z0},dx={P.X1 - P.X0},dy=60,dz={P.Z1 - P.Z0},limit=1] run scoreboard players set #fieldSkyT field {T.ARENA_CLOCK["plane"]}',
        '# its sky and its water (tools/build_story_surf.py) stand as long as somebody is there',
        f'execute if score #fieldSkyT field matches {T.ARENA_CLOCK["plane"]} run function rlk:story/surf/ensure',
        f'execute if score #opSurf field matches 1 unless score #fieldSkyT field matches {T.ARENA_CLOCK["plane"]} run function rlk:story/surf/clear',
        '# the black room after a death (player/death, dthP 2 and 3): a black sky and nothing in the air, whatever the arena looks like. (5 .. 7 = the white room of the skins: settings/room)',
        f'execute if entity @a[scores={{dthP=2..3}}] run scoreboard players set #fieldSkyT field {T.ARENA_CLOCK["dark"]}',
        '# once a second, near the arena: the cards of its sky stand (rlk:field/cards/ensure)',
        'scoreboard players add #fcT field 1',
        f'execute if score #fcT field matches 20.. if score #fz field matches ..{CARDS_Z} run function rlk:field/cards/ensure',
        f'execute if score #fcT field matches 20.. if score #fz field matches ..{CARDS_Z * 2} run function rlk:field/approach/ensure',
        '# the gate to 일심정토 and the ground round it (rlk:field/door, tools/field_door.py)',
        f'execute if score #fcT field matches 20.. if score #fz field matches ..{CARDS_Z * 2} run function rlk:field/door/ensure',
        'execute if score #dr field matches 1 run function rlk:field/door/moon',
        'execute if score #fcT field matches 20.. run scoreboard players set #fcT field 0',
        '# the reeds the fight cut or pressed grow again',
        f'execute if score #fz field matches ..{CARDS_Z} run function rlk:field/reeds/heal',
        '# every 5 s the clock is set again even when unchanged (something else may have moved it)',
        'scoreboard players add #fieldSkyN field 1',
        'execute if score #fieldSkyN field matches 100.. run scoreboard players reset #fieldSkyNow field',
        'execute if score #fieldSkyN field matches 100.. run scoreboard players set #fieldSkyN field 0',
        'execute unless score #fieldSkyT field = #fieldSkyNow field run function rlk:field/sky/apply'])
    out.fn('field/sky/arena', [
        '# GENERATED by tools/build_field.py. The arena (z <= the S-bend): its new-moon midnight; the look picks the clock.',
        f'scoreboard players set #fieldSkyT field {T.ARENA_CLOCK["moon"]}',
        f'execute if data storage rlk:mboss {{look_hr_field:"crimson"}} run scoreboard players set #fieldSkyT field {T.ARENA_CLOCK["crimson"]}',
        f'execute if data storage rlk:mboss {{look_hr_field:"dark"}} run scoreboard players set #fieldSkyT field {T.ARENA_CLOCK["dark"]}'])
    lines = ['# GENERATED by tools/build_field.py. The valley: plateaus over the clearings, linear ramps between (z falls northward).',
             f'execute if score #fz field matches {K[0][0]}.. run return run scoreboard players set #fieldSkyT field {T.DAY_BASE + K[0][1]}']
    for i, ((za, ta), (zb, tb)) in enumerate(zip(K, K[1:])):
        if ta == tb:
            lines.append(f'execute if score #fz field matches {zb}..{za - 1} run return run scoreboard players set #fieldSkyT field {T.DAY_BASE + ta}')
            continue
        lines.append(f'execute if score #fz field matches {zb}..{za - 1} run return run function rlk:field/sky/r/{i}')
        out.fn(f'field/sky/r/{i}', [
            f'# GENERATED by tools/build_field.py. Ramp z {za} -> {zb}: time of day {ta} -> {tb} (steps of {T.SKY_Q}).',
            f'scoreboard players set #fieldSkyT field {za}',
            'scoreboard players operation #fieldSkyT field -= #fz field',
            f'scoreboard players set #fieldSkyK field {tb - ta}',
            'scoreboard players operation #fieldSkyT field *= #fieldSkyK field',
            f'scoreboard players set #fieldSkyK field {(za - zb) * T.SKY_Q}',
            'scoreboard players operation #fieldSkyT field /= #fieldSkyK field',
            f'scoreboard players set #fieldSkyK field {T.SKY_Q}',
            'scoreboard players operation #fieldSkyT field *= #fieldSkyK field',
            f'scoreboard players add #fieldSkyT field {T.DAY_BASE + ta}'])
    out.fn('field/sky/valley', lines)
    out.fn('field/sky/apply', [
        '# GENERATED by tools/build_field.py. Set the frozen clock to #fieldSkyT field.',
        'scoreboard players operation #fieldSkyNow field = #fieldSkyT field',
        'execute store result storage rlk:field sky.t int 1 run scoreboard players get #fieldSkyT field',
        'function rlk:field/sky/set with storage rlk:field sky'])
    out.fn('field/sky/set', ['# GENERATED by tools/build_field.py. (macro t) The overworld clock (frozen by init).',
                             '$execute in minecraft:overworld run time set $(t)'])


def main():
    stats = '--stats' in sys.argv
    out = Out()
    ps = pieces()
    sts = steps(ps)
    nst = len(sts)
    # structures + steps
    chunk_of = []
    for k, st in enumerate(sts):
        chunk_of.append(sorted({p['chunk'] for p in st}))
    bx0, bz0, bx1, bz1 = T.ARENA_BOX
    box_chunks = [(cx, cz) for cz in range(bz1 // 16, bz0 // 16 - 1, -1) for cx in range(bx0 // 16, bx1 // 16 + 1)]
    box_set = set(box_chunks)
    for p in ps:
        x0, z0, x1, z1 = p['rect']
        rel = {(x - x0, y - (T.GROUND - 1), z - z0): b for (x, y, z), b in p['blocks'].items()}
        size = (x1 - x0 + 1, p['ymax'] - (T.GROUND - 1) + 1, z1 - z0 + 1)
        out.raw(ST / f'{p["name"]}.nbt', N.dumps(N.template(rel, size, DATA_VERSION)))
    # the forceload window ramps up (the first forceload on a fresh world is the slow one): start brings in steps 0..1,
    # then step k brings in what keeps min(WINDOW, k + 1) steps loaded ahead of the next one
    upto = min(nst - 1, 1)
    adds = []
    for k in range(nst):
        target = min(nst - 1, k + 1 + min(WINDOW, k + 1))
        adds.append(list(range(upto + 1, target + 1)))
        upto = max(upto, target)
    for k, st in enumerate(sts):
        lines = [f'# GENERATED by tools/build_field.py: build step {k + 1}/{nst} ({len(st)} piece(s), '
                 f'{sum(len(p["blocks"]) for p in st)} blocks). In minecraft:overworld; fails until its chunks are loaded.']
        for cx, cz in chunk_of[k]:
            lines.append(f'execute unless loaded {cx * 16} {T.GROUND} {cz * 16} run return fail')
        for p in st:
            x0, z0, x1, z1 = p['rect']
            lines.append(f'fill {x0} {T.STAND} {z0} {x1} {p["ymax"] + AIR_TOP_PAD} {z1} minecraft:air strict')
            lines.append(f'place template rlk:field/{p["name"]} {x0} {T.GROUND - 1} {z0} none none 1 0 strict')
        # the forceload window: the chunks of the steps in adds[k] come in; this step's chunks go unless still needed
        # (the arena box's chunks stay: the last steps bring them in one by one for phase 2, its fl_off drops them)
        ahead = set()
        last = max([k + 1] + [a for i in range(k + 1) for a in adds[i]])
        for j in range(k + 1, min(nst, last + 1)):
            ahead |= set(chunk_of[j])
        new = []
        for j in adds[k]:
            new += [c for c in chunk_of[j] if c not in new]
        for cx, cz in new:
            lines.append(f'forceload add {cx * 16} {cz * 16}')
        j = k - (nst - len(box_chunks))
        if 0 <= j < len(box_chunks):
            lines.append(f'forceload add {box_chunks[j][0] * 16} {box_chunks[j][1] * 16}')
        for cx, cz in chunk_of[k]:
            if (cx, cz) not in ahead and (cx, cz) not in box_set:
                lines.append(f'forceload remove {cx * 16} {cz * 16}')
        lines.append('return 1')
        out.fn(f'field/build/s/{k}', lines)
    first = set()
    for j in range(min(nst, 2)):
        first |= set(chunk_of[j])
    # runtime functions
    out.fn('field/init', [
        '# GENERATED by tools/build_field.py. The map objective, the world rules and the sky loop (idempotent; the flow lane',
        '# calls it from load; build/start calls it too). The clock stays frozen (rlk:field/sky sets it), no natural spawning',
        '# anywhere (the hills are not lit), no weather.',
        'scoreboard objectives add field dummy',
        'execute unless score #fieldBuilt field matches 0.. run scoreboard players set #fieldBuilt field 0',
        'execute unless score #fieldPhase field matches 0.. run scoreboard players set #fieldPhase field 0',
        f'scoreboard players set #fieldSteps field {nst}',
        'execute if score #fieldPhase field matches 1..2 run schedule function rlk:field/build/tick 1t replace']
        + [f'gamerule {g} false' for g in GAMERULES]
        + ['weather clear',
           'execute unless score #fieldSky field matches 0.. run scoreboard players set #fieldSky field 1',
           'scoreboard players reset #fieldSkyNow field',
           '# (what the gate to 일심정토 was doing: rlk:field/door/ensure takes it up from what stands there)',
           'scoreboard players reset #drS field',
           'scoreboard players reset #drT field',
           'schedule function rlk:field/sky/tick 1t replace',
           'function rlk:field/data'])
    out.fn('field/build/start', [
        '# GENERATED by tools/build_field.py. (Re)build the whole map: the valley (steps of structure pieces, one step per tick,',
        f'# {nst} steps), then the arena hr_field (its mboss rebuild job), then #fieldBuilt field 1 + rlk:flow/on_field_built.',
        '# Idempotent: every piece clears its own columns (y 201 up) before its template; the arena job clears its box.',
        'function rlk:field/init',
        'scoreboard players set #fieldBuilt field 0',
        'data remove storage rlk:field built',
        'scoreboard players set #fieldPhase field 1',
        'scoreboard players set #fieldStep field 0',
        'scoreboard players set #fieldWait field 0',
        'scoreboard players set #fieldArena field 0',
        'scoreboard players set #fieldRetry field 0']
        + [f'execute in minecraft:overworld run forceload add {cx * 16} {cz * 16}' for cx, cz in sorted(first)]
        + ['schedule function rlk:field/build/tick 1t replace'])
    out.fn('field/build/tick', [
        '# GENERATED by tools/build_field.py. One build step per tick (phase 1 the valley, phase 2 the arena job).',
        'execute if score #fieldPhase field matches 2 run return run function rlk:field/build/arena',
        'execute unless score #fieldPhase field matches 1 run return 0',
        'execute store result storage rlk:field build.i int 1 run scoreboard players get #fieldStep field',
        'scoreboard players set #fieldOk field 0',
        'execute in minecraft:overworld store success score #fieldOk field run function rlk:field/build/step with storage rlk:field build',
        'execute if score #fieldOk field matches 1 run scoreboard players set #fieldWait field 0',
        'execute if score #fieldOk field matches 1 run scoreboard players add #fieldStep field 1',
        'execute if score #fieldOk field matches 0 run scoreboard players add #fieldWait field 1',
        '# a step whose chunks never load (600 t): forceload them again and keep waiting',
        'execute if score #fieldWait field matches 600.. run function rlk:field/build/reload with storage rlk:field build',
        'execute if score #fieldStep field >= #fieldSteps field run scoreboard players set #fieldPhase field 2',
        'schedule function rlk:field/build/tick 1t replace'])
    out.fn('field/build/step', ['# GENERATED by tools/build_field.py. (macro i) Run build step i (fails while its chunks load).',
                                '$return run function rlk:field/build/s/$(i)'])
    out.fn('field/build/reload', ['# GENERATED by tools/build_field.py. (macro i) Forceload the chunks of step i again.',
                                  'scoreboard players set #fieldWait field 0',
                                  '$function rlk:field/build/fl/$(i)'])
    for k in range(nst):
        out.fn(f'field/build/fl/{k}', [f'# GENERATED by tools/build_field.py: forceload the chunks of step {k}.']
               + [f'execute in minecraft:overworld run forceload add {cx * 16} {cz * 16}' for cx, cz in chunk_of[k]])
    out.fn('field/build/arena', [
        '# GENERATED by tools/build_field.py. Phase 2: the arena hr_field. Once: a forced rebuild job (mboss engine, its box',
        '# forceloaded); then wait until its stamp says the default look is built.',
        f'execute if score #fieldArena field matches 1.. if data storage rlk:mboss {{built_hr_field:"{ARENA_STAMP}"}} '
        'unless score #mbArBuild mb matches 1.. run return run function rlk:field/build/done',
        '# the job ended without the stamp (mboss/arena/abort after its 200-t chunk wait, or the sentinel failed twice): again',
        'execute if score #fieldArena field matches 1.. unless score #mbArBuild mb matches 1.. run function rlk:field/build/retry',
        'execute if score #fieldPhase field matches 4 run return 0',
        'execute if score #fieldArena field matches 0 if score #mbArBuild mb matches 1.. run return run schedule function rlk:field/build/tick 1t replace',
        'execute if score #fieldArena field matches 0 run function rlk:mboss/ar/hr_field/fl_on',
        'execute if score #fieldArena field matches 0 in minecraft:overworld run function rlk:mboss/arena/hr_field/rebuild',
        'execute if score #fieldArena field matches 0 run scoreboard players set #fieldArena field 1',
        'schedule function rlk:field/build/tick 1t replace'])
    out.fn('field/build/retry', [
        f'# GENERATED by tools/build_field.py. The arena job ended without its stamp: start it again (at most {ARENA_TRIES} times;',
        '# then #fieldPhase field 4 = failed: no hook, the build stops; rlk:field/build/start tries the whole map again).',
        'scoreboard players add #fieldRetry field 1',
        f'execute if score #fieldRetry field matches {ARENA_TRIES + 1}.. run return run scoreboard players set #fieldPhase field 4',
        'scoreboard players set #fieldArena field 0'])
    out.fn('field/build/done', [
        '# GENERATED by tools/build_field.py. The map is built: #fieldBuilt field 1, its stamp (rlk:reset builds a valley with another one anew),',
        '# the hook for the flow lane.',
        'scoreboard players set #fieldPhase field 3',
        'scoreboard players set #fieldBuilt field 1',
        f'data modify storage rlk:field built set value "{FIELD_STAMP}"',
        'function rlk:flow/on_field_built'])
    out.fn('field/build/stop', [
        '# GENERATED by tools/build_field.py. Stop a running build (the map stays half built; #fieldBuilt 0).',
        'scoreboard players set #fieldPhase field 0',
        'scoreboard players set #fieldBuilt field 0',
        'schedule clear rlk:field/build/tick',
        'execute in minecraft:overworld run forceload remove all'])
    # gates
    gates = {}
    for n in sorted(T.GATE_STYLE):
        gb = T.gate_blocks(n)
        box = T.gate_box(n)
        gates[n] = box
        runs = gate_runs(n)
        close = [f'# GENERATED by tools/build_field.py: close gate {n} ({T.GATE_STYLE[n]}; box {box}). In minecraft:overworld.',
                 '# Nothing happens (return fail) while a creature stands in its cells: no one is shut inside blocks; the',
                 '# caller waits a tick or moves it to the gate\'s back point (map.gates[].back, the clearing side). Returns 1.']
        for z, xa, xb in runs:
            close.append(f'execute if entity @e[x={xa},y={T.GATE_Y[0]},z={z},dx={xb - xa},dy={T.GATE_Y[1] - T.GATE_Y[0]},dz=0,'
                         f'{OCCUPANT}] run return fail')
        for (x, y, z), b in sorted(gb.items(), key=lambda kv: (kv[0][1], kv[0][2], kv[0][0])):
            close.append(f'setblock {x} {y} {z} {b} strict')
        close.append('return 1')
        out.fn(f'field/gate/{n}/close', close)
        opn = [f'# GENERATED by tools/build_field.py: open gate {n} (its cells back to air; the base map has nothing there).']
        for z, xa, xb in runs:
            opn.append(f'fill {xa} {T.GATE_Y[0]} {z} {xb} {T.GATE_Y[1]} {z} minecraft:air strict')
        out.fn(f'field/gate/{n}/open', opn)
    # the barrier over the ledges that hang over the path (field_terrain.blocks_in), once more as a function: worlds built before 12-24 lack it
    over = {}
    for p in ps:
        for (x, y, z), b in p['blocks'].items():
            if b == T.BARRIER and T.walkable(x, z):
                over.setdefault((z, x), []).append(y)
    out.fn('field/gate/ledge', ['# GENERATED by tools/build_field.py: the barrier over the ledges of rocks and trees that hang over the path, for worlds built before',
                                '# it was part of the map (12-24): nobody leaps over a closed gate from there. In minecraft:overworld; unloaded chunks are left out.']
           + [f'fill {x} {min(ys)} {z} {x} {max(ys)} {z} {T.BARRIER} replace minecraft:air strict' for (z, x), ys in sorted(over.items())])
    gap = arena_gap_cells()
    gx0, gz0 = min(c[0] for c in gap), min(c[1] for c in gap)
    gx1, gz1 = max(c[0] for c in gap), max(c[1] for c in gap)
    out.fn('field/gate/arena/close', ['# GENERATED by tools/build_field.py: close the arrival gap of the arena ring again (barrier, y 201..215,',
                                      '# exactly the arena layout\'s cells: the arena build and its looks never differ there). Nothing happens',
                                      '# (return fail) while a creature touches the gap cells (a player inside at z <= 32.6 does not). Returns 1.',
                                      f'execute if entity @e[x={gx0},y=201,z={gz0},dx={gx1 - gx0},dy=14,dz={gz1 - gz0},{OCCUPANT}] run return fail']
           + [f'fill {x} 201 {z} {x} 215 {z} minecraft:barrier strict' for x, z in gap] + ['return 1'])
    out.fn('field/gate/arena/open', ['# GENERATED by tools/build_field.py: open the arrival gap in the arena\'s barrier ring (walk in from the valley).']
           + [f'fill {x} 201 {z} {x} 215 {z} minecraft:air strict' for x, z in gap])
    # the sky: the frozen clock follows the player (field_terrain.sky_clock), the arena's looks pick its midnight
    sky_functions(out)
    reed_functions(out)
    approach_functions(out)
    D.functions(out, DATA_VERSION)
    out.raw(ROOT / 'data/rlk/timeline/arena_sky.json', (json.dumps(arena_sky_timeline(), indent=2) + '\n').encode('utf-8'))
    out.raw(ROOT / 'data/minecraft/tags/timeline/in_overworld.json',
            (json.dumps({'values': ['rlk:arena_sky']}, indent=2) + '\n').encode('utf-8'))
    # the cards of the arena's sky (moon, halo, marks, mist, clouds, ruins)
    for path, text in F.functions('# GENERATED by tools/build_field.py (tools/field_cards.py).', A.outer_leaf()).items():
        out.raw(FN / f'{path}.mcfunction', text.encode('utf-8'))
    # the reeds stand on the arena's stones too (minecraft:pink_petals: tools/mboss_arena_hr_field.py)
    out.raw(ROOT / 'data/minecraft/tags/block/supports_vegetation.json',
            (json.dumps({'replace': False, 'values': [f'minecraft:{b}' for b in REED_STONES]}, indent=2) + '\n').encode('utf-8'))
    # data
    sp = spawn_point()
    zs = zone_points()
    fb = floor_bounds()
    m = {'spawn': {'x': sp[0], 'y': sp[1], 'z': sp[2], 'yaw': sp[3], 'pitch': sp[4]},
         'zones': [{'id': z['id'], 'c': list(z['c']), 'r': z['r'], 'trig': list(z['trig']), 'trig_r': z['trig_r'],
                    'yaw': z['yaw'], 'mobs': [list(p) for p in z['mobs']]} for z in zs],
         'gates': [{'n': n, 'box': list(b), 'style': T.GATE_STYLE[n], 'back': list(gate_back(n))} for n, b in gates.items()],
         'arena': {'entry': {'x0': ENTRY['x0'], 'x1': ENTRY['x1'], 'z': ENTRY['z']},
                   'respawn': {'x': RESPAWN[0], 'y': RESPAWN[1], 'z': RESPAWN[2], 'yaw': RESPAWN[3], 'pitch': RESPAWN[4]},
                   'gap': [list(c) for c in gap]},
         'floor': {'x0': fb[0], 'z0': fb[1], 'x1': fb[2], 'z1': fb[3], 'y': 201, 'cells': fb[4]},
         'sky': {'base': T.DAY_BASE, 'arena_z': T.SKY_ARENA_Z, 'knots': [[z, t] for z, t in T.SKY_KNOTS],
                 'arena': dict(T.ARENA_CLOCK)}}
    # floats as doubles
    def fl(v):
        if isinstance(v, dict):
            return {k: fl(x) for k, x in v.items()}
        if isinstance(v, list):
            return [fl(x) for x in v]
        if isinstance(v, float):
            return float(v)
        return v
    m = fl(m)
    for z in m['zones']:
        z['r'] = float(z['r'])
    out.fn('field/data', ['# GENERATED by tools/build_field.py: the map points (storage rlk:field map; see tools/dev/plan/split/map.md).',
                          f'data modify storage rlk:field map set value {snbt(m)}'])
    # worldgen
    dim = {'type': 'minecraft:overworld',
           'generator': {'type': 'minecraft:flat',
                         'settings': {'biome': 'minecraft:plains', 'features': False, 'lakes': False,
                                      'layers': [{'block': 'minecraft:bedrock', 'height': 1}, {'block': 'minecraft:stone', 'height': 260},
                                                 {'block': 'minecraft:dirt', 'height': 3}, {'block': 'minecraft:grass_block', 'height': 1}],
                                      'structure_overrides': []}}}
    out.raw(ROOT / 'data/minecraft/dimension/overworld.json', (json.dumps(dim, indent=2) + '\n').encode('utf-8'))
    hook = FN / 'flow/on_field_built.mcfunction'
    if not hook.exists():
        out.raw(hook, b'# Hook (flow lane): called once when rlk:field/build/start has built the whole map. Empty stub from tools/build_field.py.\n')
    removed = out.commit([FN / 'field', ST, ROOT / 'data/rlk/timeline'])
    nb = sum(len(p['blocks']) for p in ps)
    size = sum(len(d) for p, d in out.files.items() if p.suffix == '.nbt')
    print(f'field: {len(ps)} pieces, {nst} steps (<= {STEP_BUDGET} cost), {nb} blocks placed by templates, '
          f'templates {size / 1e6:.2f} MB, floor {fb[4]} cells x {fb[0]}..{fb[2]} z {fb[1]}..{fb[3]}, length {T.LENGTH:.0f} b; '
          f'{removed} stale removed.')
    if stats:
        costs = [sum(p['cost'] for p in st) for st in sts]
        print('step cost max', max(costs), 'mean', sum(costs) // len(costs))
        print('spawn', sp)
        for z in zs:
            print('zone', z)
        for n, b in gates.items():
            print('gate', n, b, len(T.gate_cells(n)))


if __name__ == '__main__':
    main()
