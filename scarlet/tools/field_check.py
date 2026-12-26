#!/usr/bin/env python3
"""field_check.py: whole-map checks of the generated field (the valley pieces + the arena layout), dev tool (numpy).

    python3 tools/field_check.py

 a  the player stays in: a movement flood from the spawn (feet cells = two passable cells over a collision block; a step
    up of 1 with head room, a level step, a drop of any depth; walls / slabs / leaves count as full blocks, which only
    adds reach) with the arena gap open reaches only the walkable valley floor (field_terrain.walkable, at any height:
    the floor boulders), the gap and the arena walk disc; it never leaves the map grid
 b  light: every feet cell of that flood on the floor of the day valley (y 201, south of build_field.APPROACH_Z) has block light
    >= 6 (an independent flood from every light block / froglight of the map: full blocks stop it, leaves and water take one
    more). The last steps of the path and the arena are night: no hidden light there, the lanterns of rlk:field/approach/dress
    stand beside the path, and the crown that rlk:field/cards/ensure looks at is there
 c  the gates: with gate n closed (its close function applied) the flood from the spawn never passes it (no feet cell
    farther along the path than the gate), and with it open again the whole floor is reachable; every close function
    (gates 1-4, the arena gap) first fails while a creature touches its cells (no one shut inside blocks)
 d  the world and the sky: rlk:field/init sets every natural-spawning / clock / weather gamerule false (the hills and the
    box's wild ring are not lit: nothing may spawn there) and starts the sky loop; the generated rlk:field/sky functions,
    run line by line, give field_terrain.sky_clock for every z and arena look; every valley clock is on the new-moon day
    (96000..119999) and never runs backwards along the path; the arena clocks are new-moon midnights; timeline
    rlk:arena_sky (in the tag minecraft:in_overworld) is clear at every clock of the day valley, comes in on the last steps to
    the arena and gives the nights of build_field.NIGHT at the clocks of the three looks
    (python3 tools/field_check.py --sky: only d, no grid)
 e  the leap of 라이징 브레이크 (5 b, player/sk/b2): nothing over the path to stand on at y 203 or above (a second leap from
    there would pass the barrier band), and every closed gate is higher than a leap from every place to stand on beside it
"""
import json
import math
import sys
from pathlib import Path

import numpy as np

TOOLS = Path(__file__).resolve().parent
ROOT = TOOLS.parent
sys.path.insert(0, str(TOOLS))
sys.dont_write_bytecode = True
import field_preview as P  # noqa: E402
import field_terrain as T  # noqa: E402
import build_field as BF  # noqa: E402
import field_door as D  # noqa: E402

FAILS = []


def check(name, ok, info=''):
    print(('ok   ' if ok else 'FAIL ') + name, info if (info and not ok) else '')
    if not ok:
        FAILS.append(name)


PASS = ('air', 'light', 'pink_petals', 'short_dry_grass', 'tall_dry_grass', 'crimson_roots', 'firefly_bush', 'short_grass', 'tall_grass', 'fern',
        'large_fern', 'bush', 'dandelion', 'poppy', 'oxeye_daisy', 'azure_bluet', 'cornflower', 'wildflowers', 'leaf_litter',
        'moss_carpet', 'pale_moss_carpet', 'lily_pad', 'structure_void')
LIGHT_THIN = ('_grate', '_slab', '_stairs', '_wall', '_fence', 'iron_bars', 'bamboo', 'barrier', 'lily_pad', 'big_dripleaf', 'carpet')
EMIT = {'verdant_froglight': 15, 'lantern': 15, 'firefly_bush': 2}


def classes(g):
    n = len(g.names)
    coll = np.zeros(n, bool)
    opq = np.zeros(n, bool)
    damp = np.zeros(n, np.uint8)
    emit = np.zeros(n, np.uint8)
    for i, nm in enumerate(g.names):
        b = nm.split(':')[-1].split('[')[0]
        coll[i] = not (b in PASS or b == 'water')
        damp[i] = 1 if (b.endswith('_leaves') or b == 'water') else 0
        opq[i] = coll[i] and not damp[i] and not b.endswith(LIGHT_THIN) and b not in PASS
        if b == 'light':
            emit[i] = int(nm.split('level=')[1].split(',')[0].rstrip(']'))
        else:
            emit[i] = EMIT.get(b, 0)
    return coll, opq, damp, emit


def flood_light(g, opq, damp, emit):
    a = g.a
    nx, ny, nz = a.shape
    flat = a.reshape(-1)
    op = opq[flat].astype(np.uint8)
    dm = damp[flat]
    lv = emit[flat].copy()
    N = lv.size
    offs = (ny * nz, -ny * nz, nz, -nz, 1, -1)
    buckets = [[] for _ in range(16)]
    for i in np.nonzero(lv)[0].tolist():
        buckets[lv[i]].append(i)
    opb, dmb = bytes(op), bytes(dm)
    lvb = bytearray(lv.tobytes())
    for L in range(15, 1, -1):
        for i in buckets[L]:
            if lvb[i] != L:
                continue
            for o in offs:
                j = i + o
                if 0 <= j < N and not opb[j]:
                    nl = L - 1 - dmb[j]
                    if nl > lvb[j]:
                        lvb[j] = nl
                        buckets[nl].append(j)
    return np.frombuffer(bytes(lvb), np.uint8).reshape(a.shape)


def reach(g, coll, start):
    """feet cells reachable from start (grid indices), and the steps that left the grid"""
    a = g.a
    nx, ny, nz = a.shape
    C = coll[a]

    def col(i, j, k):
        return 0 <= j < ny and C[i, j, k]

    def free(i, j, k):
        return j >= ny or (j >= 0 and not C[i, j, k])
    seen, todo, out = {start}, [start], []
    while todo:
        i, j, k = todo.pop()
        for di, dk in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            ni, nk = i + di, k + dk
            if not (0 <= ni < nx and 0 <= nk < nz):
                out.append((ni, j, nk))
                continue
            nxt = None
            if col(ni, j, nk):
                if free(ni, j + 1, nk) and free(ni, j + 2, nk) and free(i, j + 2, k):
                    nxt = (ni, j + 1, nk)
            elif free(ni, j + 1, nk):
                nj = j
                while nj > 0 and not col(ni, nj - 1, nk):
                    nj -= 1
                nxt = (ni, nj, nk)
            if nxt and nxt not in seen:
                seen.add(nxt)
                todo.append(nxt)
    return seen, out


def name_at(g, x, y, z):
    return g.names[g.a[x - g.x0, y - P.Y0, z - g.z0]]


def apply(g, lines):
    for ln in lines:
        t = ln.split()
        if t[0] == 'setblock':
            g.set(int(t[1]), int(t[2]), int(t[3]), t[4])
        elif t[0] == 'fill':
            x0, y0, z0, x1, y1, z1 = map(int, t[1:7])
            only = t[9] if len(t) > 9 and t[8] == 'replace' else None                   # a block without states
            for x in range(x0, x1 + 1):
                for y in range(y0, y1 + 1):
                    for z in range(z0, z1 + 1):
                        if only is None or name_at(g, x, y, z).split('[')[0] == only:
                            g.set(x, y, z, t[7])


def fn_lines(rel):
    return [ln for ln in (ROOT / f'data/rlk/function/{rel}.mcfunction').read_text().splitlines() if ln and not ln.startswith('#')]


def _ev(state, rel, look):
    """run the generated function rel (the sky files' command forms) on the scoreboard dict state; returns True on return"""
    for ln in fn_lines(rel):
        t = ln.split()
        if t[0] == 'schedule' or ln.startswith(('execute unless entity', 'execute if entity @a[', 'execute as @a', 'execute store')):
            continue
        conds_ok = True
        while t and t[0] == 'execute':
            t = t[1:]
            while t[0] != 'run':
                kind = t[0]
                if t[1] == 'score' and t[4] == 'matches':
                    v = state.get(t[2])
                    lo, sep, hi = t[5].partition('..')
                    lo, hi = (int(lo) if lo else None), (int(hi) if hi else None) if sep else int(lo)
                    m = v is not None and (lo is None or v >= lo) and (hi is None or v <= hi)
                    t = t[6:]
                elif t[1] == 'score':
                    a, b = state.get(t[2]), state.get(t[5])
                    m = a is not None and b is not None and {'=': a == b, '<': a < b, '>': a > b, '<=': a <= b,
                                                             '>=': a >= b}[t[4]]
                    t = t[7:]
                elif t[1] == 'data':
                    m = t[4] == '{look_hr_field:"' + look + '"}'
                    t = t[5:]
                else:
                    raise ValueError(ln)
                conds_ok = conds_ok and (m if kind == 'if' else not m)
            t = t[1:]
            if t[0] == 'return' and t[1] == 'run':
                if conds_ok:
                    _cmd(state, t[2:], look)
                    return True
                t = []
                break
            if t[0] == 'return':
                if conds_ok:
                    return True
                t = []
                break
        if t and conds_ok:
            if _cmd(state, t, look):
                return True
    return False


def _cmd(state, t, look):
    if t[0] == 'function':
        if len(t) == 2 and not t[1].startswith(('rlk:field/cards/', 'rlk:field/reeds/', 'rlk:field/door/moon')):       # none of them moves the clock
            _ev(state, t[1].split(':')[1], look)
    elif t[:2] == ['scoreboard', 'players']:
        op, a = t[2], t[3]
        if op == 'set':
            state[a] = int(t[5])
        elif op == 'add':
            state[a] = state.get(a, 0) + int(t[5])
        elif op == 'reset':
            state.pop(a, None)
        elif op == 'operation':
            o, b = t[5], state[t[6]]
            v = state.get(a)
            state[a] = {'=': lambda: b, '-=': lambda: v - b, '+=': lambda: v + b, '*=': lambda: v * b,
                        '/=': lambda: v // b}[o]()
        else:
            raise ValueError(t)
    elif t[0] == 'return':
        return True
    else:
        raise ValueError(t)
    return False


def _key_at(keys, tick, period):
    """the value of a timeline track at a tick (linear between keyframes, wrapping over the period)"""
    ks = [(k['ticks'], k['value']) for k in keys]
    tick %= period
    for (t0, v0), (t1, v1) in zip(ks + [(ks[0][0] + period, ks[0][1])], ks[1:] + [(ks[0][0] + period, ks[0][1])]):
        if t0 <= tick <= t1:
            u = (tick - t0) / max(1, t1 - t0)
            if isinstance(v0, str):
                a = [int(v0[i:i + 2], 16) for i in (1, 3, 5, 7)]
                b = [int(v1[i:i + 2], 16) for i in (1, 3, 5, 7)]
                return '#' + ''.join(f'{round(x + (y - x) * u):02x}' for x, y in zip(a, b))
            return v0 + (v1 - v0) * u
    raise ValueError(tick)


def _step(keys, tick, period):
    """the alpha of a timeline track at a tick: 0 or 1 on its plateaus, between them the ramp"""
    return _key_at([{'ticks': t, 'value': v} for t, v in keys], tick, period)


def check_sky():
    init = fn_lines('field/init')
    miss = [g for g in BF.GAMERULES if f'gamerule {g} false' not in init]
    check(f'd rlk:field/init sets {len(BF.GAMERULES)} gamerules false (no natural spawning, the clock / weather frozen) and '
          f'starts the sky loop', not miss and 'schedule function rlk:field/sky/tick 1t replace' in init, miss)
    bad = []
    for look in ('moon', 'crimson', 'dark'):
        for z in range(-80, 760):
            st = {'#fz': z, '#fieldSky': 1}
            _ev(st, 'field/sky/tick', look)
            if st.get('#fieldSkyT') != T.sky_clock(z, look):
                bad.append((look, z, st.get('#fieldSkyT'), T.sky_clock(z, look)))
    check('d the generated sky functions give field_terrain.sky_clock (z -80..759, 3 looks)', not bad, bad[:4])
    bad = []
    for z in range(-80, 760):
        night = D.NIGHT_Z[0] <= z <= D.NIGHT_Z[1]
        for tick in (None, 0, 30, D.END):
            st = {'#fz': z, '#fieldSky': 1, '#dr': 1, **({} if tick is None else {'#drT': tick})}
            _ev(st, 'field/sky/tick', 'moon')
            want = T.sky_clock(z) + (D.ROUND if night else 0) if tick is None or not night else min(D.OPENING[1], D.OPENING[0] + max(0, tick - 8))
            if st['#fieldSkyT'] != want:
                bad.append((z, tick, st['#fieldSkyT'], want))
    check('d once the gate to 일심정토 is open: one round of the moon later before it and on its road, the way there while it opens', not bad, bad[:4])
    clocks = [T.sky_clock(math.floor(p[1])) for p in T.PATH]
    back = [i for i in range(1, len(clocks)) if clocks[i] < clocks[i - 1]]
    off = [c for c in clocks if not 96000 <= c < 120000]
    check(f'd the valley clocks lie on the new-moon day and never run backwards along the path '
          f'({min(clocks)}..{max(clocks)})', not back and not off, (back[:3], off[:3]))
    arena = {lk: T.sky_clock(0, lk) for lk in ('moon', 'crimson', 'dark')}
    check(f'd the arena clocks are new-moon midnights {arena}',
          all(c % 24000 == 18000 and c % 192000 == 114000 for c in arena.values()))
    tl = json.loads((ROOT / 'data/rlk/timeline/arena_sky.json').read_text())
    tag = json.loads((ROOT / 'data/minecraft/tags/timeline/in_overworld.json').read_text())
    per = tl['period_ticks']
    tr = tl['tracks']
    probs = []
    come = BF.NIGHT_FROM
    names = {'sky_color': 'sky', 'fog_color': 'fog', 'sky_light_color': 'light', 'sky_light_factor': 'strength',
             'ambient_light_color': 'ambient', 'star_brightness': 'stars'}
    for k, field in names.items():
        keys = tr['minecraft:visual/' + k]['keyframes']
        alpha = [(k0['ticks'], (int(k0['value'][1:3], 16) / 255 if isinstance(k0['value'], str) else k0['value']['alpha'])) for k0 in keys]
        for c in sorted(set(clocks)):
            if c <= come and _step(alpha, c, per) != 0:
                probs.append((c, k))
        for lk in ('moon', 'crimson', 'dark'):
            at = [k0['value'] for k0 in keys if k0['ticks'] == arena[lk]]
            want = BF.NIGHT[lk][field]
            if at != ['#ff' + want[1:] if isinstance(want, str) else {'value': want, 'alpha': 1}] or _step(alpha, arena[lk] + 400, per) != 1:
                probs.append((lk, k, at))
        # the gate's own looks: violet before it while it is shut, the arena's night while it is open; one runs into the other at both ends of its road
        for c, lk in ((T.sky_clock(114), 'gate'), (T.sky_clock(D.NIGHT_Z[0]), 'moon'), (D.ROUND + T.sky_clock(114), 'moon'), (D.ROUND + T.sky_clock(D.NIGHT_Z[0]), 'moon'), (D.OPENING[0], 'gate'), (D.OPENING[1], 'moon')):
            want = BF.NIGHT[lk][field]
            got = _key_at(keys if isinstance(want, str) else [{'ticks': k0['ticks'], 'value': k0['value']['value']} for k0 in keys], c, per)
            if got != ('#ff' + want[1:] if isinstance(want, str) else want) or _step(alpha, c, per) != 1:
                probs.append((c, lk, k, got))
        if _step(alpha, D.ROUND + T.sky_clock(D.NIGHT_Z[1] + 1), per) != 0:
            probs.append(('the south end of the night', k))
    cl = tr['minecraft:visual/cloud_color']
    if cl['modifier'] != 'multiply' or any(not k['value'].startswith('#00') for k in cl['keyframes']):
        probs.append(('clouds', cl))
    check('d timeline rlk:arena_sky: clear at the clocks of the day valley, the nights of the looks at their clocks, no clouds, in the tag',
          not probs and tag['values'] == ['rlk:arena_sky'] and tl['clock'] == 'minecraft:overworld', probs[:4])


def check_guards():
    probs = []
    for n in list(sorted(T.GATE_STYLE)) + ['arena']:
        ls = fn_lines(f'field/gate/{n}/close')
        first = next(i for i, ln in enumerate(ls) if ln.startswith(('setblock', 'fill')))
        guards = [ln for ln in ls[:first] if ln.startswith('execute if entity @e[') and ln.endswith('run return fail')]
        cells = set(BF.arena_gap_cells()) if n == 'arena' else set(T.gate_cells(n))
        cov = set()
        for ln in guards:
            sel = dict(kv.split('=') for kv in ln.split('@e[')[1].split(']')[0].split(',') if not kv.startswith('type='))
            x, z, dx, dz = int(sel['x']), int(sel['z']), int(sel['dx']), int(sel['dz'])
            cov |= {(a, b) for a in range(x, x + dx + 1) for b in range(z, z + dz + 1)}
        if not guards or not cells <= cov or ls[-1] != 'return 1':
            probs.append((n, len(guards), len(cells - cov)))
    check('c every close function fails first while a creature touches its cells (gates 1-4, the arena gap)', not probs, probs)


def check_leap(g, coll):
    """라이징 브레이크 lifts the player LEAP blocks (player/sk/b2/air). A closed gate is higher than a leap from every place to stand on beside it, and
    nothing on the path lets a second leap pass the barrier band (top BAND_Y + 1): no rock, trunk or leaves to stand on at y 203 or above"""
    LEAP = 5.0
    C = coll[g.a]
    B = np.array(['barrier' in nm for nm in g.names])[g.a]
    gates = {n: T.gate_cells(n) for n in T.GATE_STYLE}
    high, low, columns = [], [], 0
    nx, _ny, nz = g.a.shape
    for i in range(nx):
        for k in range(nz):
            x, z = i + g.x0, k + g.z0
            if not T.walkable(x, z):
                continue
            columns += 1
            for y in range(T.STAND, T.BAND_Y + 1):
                j = y - P.Y0
                if not C[i, j - 1, k] or C[i, j, k] or C[i, j + 1, k] or B[i, j - 1, k]:
                    continue
                if y >= T.STAND + 2:
                    high.append((x, y, z))
                for n, cells in gates.items():
                    if T.GATE_Y[1] + 1 - y <= LEAP and any(abs(x - gx) <= 3 and abs(z - gz) <= 3 for gx, gz in cells):
                        low.append((n, x, y, z))
    check(f'e no place to stand on at y {T.STAND + 2}..{T.BAND_Y} over the path ({columns} columns)', not high, high[:6])
    check(f'e the closed gates (top y {T.GATE_Y[1] + 1}) hold a leap of {LEAP:g} b from every place beside them', not low, low[:6])


def main():
    if '--sky' in sys.argv:
        check_sky()
        check_guards()
        print('field_check:', 'all passed' if not FAILS else f'{len(FAILS)} FAILED: {FAILS}')
        return 1 if FAILS else 0
    check_sky()
    check_guards()
    g = P.load('moon')
    leaf = BF.A.outer_leaf()
    check(f'b the leaf {leaf} of a crown outside the arena box is as the valley builds it', 'cherry_leaves' in name_at(g, *leaf)
          and 'distance=1,' in name_at(g, *leaf) + ',', name_at(g, *leaf))
    apply(g, fn_lines('field/approach/dress'))
    z0, z1 = BF.APPROACH_Z
    hid = [(int(i) + g.x0, int(j) + P.Y0, int(k) + g.z0) for n, nm in enumerate(g.names) if nm.startswith('minecraft:light[')
           for i, j, k in zip(*np.nonzero(g.a == n)) if int(k) + g.z0 <= z1]
    check(f'b no hidden light at z <= {z1}, the {len(BF.POSTS)} lanterns beside the approach stand', not hid
          and all('verdant_froglight' in name_at(g, x, y + 1, z) for x, y, z in BF.posts()), hid[:4])
    apply(g, fn_lines('field/gate/arena/open'))
    coll, opq, damp, emit = classes(g)
    sp = BF.spawn_point()
    st = (math.floor(sp[0]) - g.x0, round(sp[1]) - P.Y0, math.floor(sp[2]) - g.z0)
    seen, out = reach(g, coll, st)
    gap = {(x, z) for x, z in BF.arena_gap_cells()}

    def allowed(c):
        x, y, z = c[0] + g.x0, c[1] + P.Y0, c[2] + g.z0
        if T.walkable(x, z):
            return True
        d = math.hypot(x + 0.5 - 880, z + 0.5 - 8)
        return y == 201 and (d <= 25 or (x, z) in gap)
    bad = [(c[0] + g.x0, c[1] + P.Y0, c[2] + g.z0) for c in seen if not allowed(c)]
    floor = {(c[0] + g.x0, c[2] + g.z0) for c in seen if c[1] + P.Y0 == 201 and T.walkable(c[0] + g.x0, c[2] + g.z0)}
    nwalk = BF.floor_bounds()[4]
    check(f'a the player stays on the floor / the gap / the walk disc ({len(seen)} feet cells, {len(floor)} of {nwalk} floor '
          f'columns at y 201, {len(out)} steps out of the grid)', not bad and not out, (sorted(bad)[:6], out[:3]))
    check_leap(g, coll)
    lv = flood_light(g, opq, damp, emit)
    dark = sorted((c[0] + g.x0, c[1] + P.Y0, c[2] + g.z0, int(lv[c])) for c in seen
                  if c[1] + P.Y0 == 201 and c[2] + g.z0 > z1 and T.walkable(c[0] + g.x0, c[2] + g.z0) and lv[c] < 6)
    vals = [int(lv[c]) for c in seen if c[1] + P.Y0 == 201 and c[2] + g.z0 > z1 and T.walkable(c[0] + g.x0, c[2] + g.z0)]
    check(f'b every floor feet cell of the day valley has block light >= 6 (min {min(vals)}, mean {sum(vals) / len(vals):.1f})', not dark, dark[:6])
    for n in sorted(T.GATE_STYLE):
        g2 = P.load('moon')
        apply(g2, fn_lines(f'field/gate/{n}/close'))
        c2, _o, _d, _e = classes(g2)
        s2, out2 = reach(g2, c2, st)
        gs = T.gate_s(n)
        past = []
        for c in s2:
            x, z = c[0] + g2.x0, c[2] + g2.z0
            pn = T.path_near(x + 0.5, z + 0.5)
            if pn and pn[1] > gs + 3:
                past.append((x, c[1] + P.Y0, z))
        check(f'c gate {n} closed: nothing past it is reached ({len(s2)} feet cells before it)', not past and not out2, past[:4])
        apply(g2, fn_lines(f'field/gate/{n}/open'))
        c3, _o, _d, _e = classes(g2)
        s3, _out3 = reach(g2, c3, st)
        f3 = {(c[0] + g2.x0, c[2] + g2.z0) for c in s3 if c[1] + P.Y0 == 201 and T.walkable(c[0] + g2.x0, c[2] + g2.z0)}
        check(f'c gate {n} open again: the whole floor reachable ({len(f3)} columns)', f3 == floor, len(floor ^ f3))
    print('field_check:', 'all passed' if not FAILS else f'{len(FAILS)} FAILED: {FAILS}')
    return 1 if FAILS else 0


if __name__ == '__main__':
    sys.exit(main())
