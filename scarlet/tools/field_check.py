#!/usr/bin/env python3
"""field_check.py: whole-map checks of the generated field (the valley pieces + the arena layout), dev tool (numpy).

    python3 tools/field_check.py

 a  the player stays in: a movement flood from the spawn (feet cells = two passable cells over a collision block; a step
    up of 1 with head room, a level step, a drop of any depth; walls / slabs / leaves count as full blocks, which only
    adds reach) with the arena gap open reaches only the walkable valley floor (field_terrain.walkable, at any height:
    the floor boulders), the gap and the arena walk disc; it never leaves the map grid
 b  light: every feet cell of that flood on the valley floor (y 201) has block light >= 6 (an independent flood from
    every light block / froglight of the map: full blocks stop it, leaves and water take one more)
 c  the gates: with gate n closed (its close function applied) the flood from the spawn never passes it (no feet cell
    farther along the path than the gate), and with it open again the whole floor is reachable
"""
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

FAILS = []


def check(name, ok, info=''):
    print(('ok   ' if ok else 'FAIL ') + name, info if (info and not ok) else '')
    if not ok:
        FAILS.append(name)


PASS = ('air', 'light', 'short_dry_grass', 'tall_dry_grass', 'crimson_roots', 'firefly_bush', 'short_grass', 'tall_grass', 'fern',
        'large_fern', 'bush', 'dandelion', 'poppy', 'oxeye_daisy', 'azure_bluet', 'cornflower', 'wildflowers', 'leaf_litter',
        'moss_carpet', 'pale_moss_carpet', 'lily_pad', 'structure_void')
LIGHT_THIN = ('_slab', '_stairs', '_wall', '_fence', 'iron_bars', 'bamboo', 'barrier', 'lily_pad', 'big_dripleaf', 'carpet')
EMIT = {'ochre_froglight': 15, 'pearlescent_froglight': 15, 'lantern': 15, 'firefly_bush': 2}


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


def apply(g, lines):
    for ln in lines:
        t = ln.split()
        if t[0] == 'setblock':
            g.set(int(t[1]), int(t[2]), int(t[3]), t[4])
        elif t[0] == 'fill':
            x0, y0, z0, x1, y1, z1 = map(int, t[1:7])
            for x in range(x0, x1 + 1):
                for y in range(y0, y1 + 1):
                    for z in range(z0, z1 + 1):
                        g.set(x, y, z, t[7])


def fn_lines(rel):
    return [ln for ln in (ROOT / f'data/rlk/function/{rel}.mcfunction').read_text().splitlines() if ln and not ln.startswith('#')]


def main():
    g = P.load('moon')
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
    lv = flood_light(g, opq, damp, emit)
    dark = sorted((c[0] + g.x0, c[1] + P.Y0, c[2] + g.z0, int(lv[c])) for c in seen
                  if c[1] + P.Y0 == 201 and T.walkable(c[0] + g.x0, c[2] + g.z0) and lv[c] < 6)
    vals = [int(lv[c]) for c in seen if c[1] + P.Y0 == 201 and T.walkable(c[0] + g.x0, c[2] + g.z0)]
    check(f'b every floor feet cell has block light >= 6 (min {min(vals)}, mean {sum(vals) / len(vals):.1f})', not dark, dark[:6])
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
