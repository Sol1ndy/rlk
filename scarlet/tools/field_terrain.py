"""field_terrain: the wild valley that leads to the arena hr_field (the 홍련 split, map lane; plan tools/dev/plan/split/map.md).

One shared, deterministic description of the whole map outside the arena's own field: the valley floor (a path through five
clearings), the noise-shaped hills that wall it and ring the arena, their surface / rock / vegetation palette that drifts from a
bright oak-birch meadow (the spawn, t 0) through a spruce-pine forest to the silver-grass field of the arena (t 1), the trees,
boulders, plants, hidden lights, the invisible barrier band along the floor edge and the gates.

Two builders read it and must agree at the seam:
  tools/build_field.py            every column OUTSIDE the arena box (ARENA_BOX) -> structure templates + build functions
  tools/mboss_arena_hr_field.py   every column inside the box (the hill ring, the approach corridor), with its own field
Both call blocks_in(rect) for the same global features (anchored on a jittered grid, clipped to the rect), so a tree that
straddles the box edge is built half by each, identically.

Plain Python, stdlib only (the arena theme imports it), no side effects on import, never writes files. Coordinates are world
blocks; a column (x, z) is "at" its centre (x + 0.5, z + 0.5). The world is flat with grass_block at y 200 (data/minecraft/
dimension/overworld.json), so the floor is the natural ground: floor blocks y 200, stand y 201; hills rise to <= y 238.
"""
import json
import math
from pathlib import Path

B = 'minecraft:'
GROUND = 200                     # the flat world's grass top = the floor block y
STAND = 201
C = (880.0, 8.0)                 # the arena centre (block corner, = api CX, CZ)
ARENA_BOX = (832, -40, 928, 56)  # x0 z0 x1 z1 of the arena box columns (registry arenas.hr_field.box): the arena owns them
HILL_TOP_MAX = 238
TREE_TOP_MAX = 249               # the arena box ends at y 250
MOON = (889.0, 218.0, -34.0)     # api.MOON_POS (the block moon); its sector stays low and treeless
MOON_BEARING = 12.0
MOON_SECTOR = 30.0               # no tree / high ground within +-this of the moon's bearing (from C), up to 170 b out


# ---------------------------------------------------------------------------------------------------------------
# deterministic helpers (independent seeds from the arena theme's)

def mix(*ints):
    h = 0x2545F491
    for v in ints:
        h = (h ^ (v & 0xffffffff)) * 0x9E3779B1 & 0xffffffff
        h ^= h >> 15
        h = h * 0x85EBCA77 & 0xffffffff
    h ^= h >> 13
    h = h * 0xC2B2AE3D & 0xffffffff
    return (h ^ (h >> 16)) / 0xffffffff


def vnoise(x, z, scale, seed):
    fx, fz = x / scale, z / scale
    ix, iz = math.floor(fx), math.floor(fz)
    tx, tz = fx - ix, fz - iz
    tx, tz = tx * tx * (3 - 2 * tx), tz * tz * (3 - 2 * tz)
    a, b = mix(ix, iz, seed), mix(ix + 1, iz, seed)
    c, d = mix(ix, iz + 1, seed), mix(ix + 1, iz + 1, seed)
    return (a * (1 - tx) + b * tx) * (1 - tz) + (c * (1 - tx) + d * tx) * tz


def fbm(x, z, scale, seed):
    return 0.55 * vnoise(x, z, scale, seed) + 0.3 * vnoise(x, z, scale / 2.1, seed + 101) + 0.15 * vnoise(x, z, scale / 4.3, seed + 202)


def vnoise3(x, y, z, scale, seed):
    """cheap 3-D value noise (two 2-D layers blended on y)"""
    fy = y / scale
    iy = math.floor(fy)
    ty = fy - iy
    ty = ty * ty * (3 - 2 * ty)
    return vnoise(x, z, scale, seed + 7919 * iy) * (1 - ty) + vnoise(x, z, scale, seed + 7919 * (iy + 1)) * ty


def smooth(e0, e1, v):
    t = max(0.0, min(1.0, (v - e0) / (e1 - e0)))
    return t * t * (3 - 2 * t)


def lerp(a, b, t):
    return a + (b - a) * t


def smin(a, b, k):
    h = max(k - abs(a - b), 0.0) / k
    return min(a, b) - h * h * k * 0.25


def angdiff(a, b):
    return (a - b + 180) % 360 - 180


def bearing(x, z, c=C):
    """compass bearing of a point from c: 0 north (-z), 90 east (+x), 180 south"""
    return math.degrees(math.atan2(x - c[0], -(z - c[1]))) % 360


def dist_c(x, z):
    return math.hypot(x - C[0], z - C[1])


def in_arena_box(x, z):
    return ARENA_BOX[0] <= x <= ARENA_BOX[2] and ARENA_BOX[1] <= z <= ARENA_BOX[3]


def _keep_out():
    """the column rects (x0, z0, x1, z1) of the other arenas of the registry: their own builds fill their boxes, so the
    map never puts a block there (the hills fade out before them, no tree reaches in, no piece covers them)"""
    reg = json.loads((Path(__file__).resolve().parent / 'mboss_registry.json').read_text(encoding='utf-8'))
    return tuple((a['box']['x0'], a['box']['z0'], a['box']['x1'], a['box']['z1'])
                 for k, a in sorted(reg['arenas'].items()) if k != 'hr_field' and 'box' in a)


KEEP_OUT = _keep_out()


def keep_out_dist(x, z):
    """the distance from point (x, z) to the nearest other arena's box (0 inside)"""
    best = 1e9
    for x0, z0, x1, z1 in KEEP_OUT:
        dx = max(x0 - x, 0.0, x - (x1 + 1))
        dz = max(z0 - z, 0.0, z - (z1 + 1))
        best = min(best, math.hypot(dx, dz))
    return best


def _p(n):
    return B + n


def leaves(kind):
    return _p(f'{kind}_leaves[distance=1,persistent=true,waterlogged=false]')


def log(kind, axis='y'):
    return _p(f'{kind}_log[axis={axis}]')


def light(lv):
    return _p(f'light[level={lv},waterlogged=false]')


BARRIER = _p('barrier')
AIR = _p('air')
WATER = _p('water[level=0]')


# ---------------------------------------------------------------------------------------------------------------
# the path: spawn (Z0) -> Z1 .. Z4 -> the final approach Z5 -> the arena's arrival gap (x 879..881, z 35)
# control points (x, z, floor half width); the clearing centres are control points too

CTRL = (
    (902.0, 606.0, 4.0),     # Z0 spawn clearing (dead end)
    (899.0, 574.0, 5.0),
    (890.0, 548.0, 5.5),
    (880.0, 515.0, 5.0),     # Z1
    (866.0, 487.0, 5.0),
    (850.0, 463.0, 6.0),
    (841.0, 437.0, 5.5),
    (843.0, 404.0, 5.0),     # Z2
    (857.0, 378.0, 5.0),
    (880.0, 358.0, 6.0),
    (902.0, 337.0, 5.5),
    (912.0, 304.0, 5.0),     # Z3
    (906.0, 273.0, 5.0),
    (888.0, 251.0, 6.0),
    (870.0, 228.0, 5.5),
    (862.0, 192.0, 5.0),     # Z4
    (866.0, 158.0, 5.0),
    (881.0, 132.0, 5.5),
    (891.0, 106.0, 5.5),
    (886.0, 84.0, 6.5),      # the final approach Z5: a wide open dell, not a slot (review 12-21: 3-7 b read as a trench)
    (873.5, 67.0, 6.0),
    (875.0, 54.0, 4.8),      # the S-bend inside the arena box: from the gap the valley beyond is hidden
    (880.5, 45.0, 3.3),
    (880.5, 36.5, 1.5),      # the end cap: x 879..881 at z 35 (the wall gap)
)
ZONE_CTRL = {0: 0, 1: 3, 2: 7, 3: 11, 4: 15}           # zone -> control point index of its clearing centre
# (zone, radius, disc offset across the path (+ = right of the walking direction), noise amplitude)
CLEARINGS = ((0, 15.5, 0.0, 2.0), (1, 18.5, 2.5, 2.4), (2, 17.5, -2.5, 2.4), (3, 17.5, 2.0, 2.4), (4, 22.5, -3.0, 2.8))
GATE_AFTER = 9.0                 # a gate stands this far past the clearing's exit edge (along the path)


def _catmull(pts, n_per):
    out = []
    P = [pts[0]] + list(pts) + [pts[-1]]
    for i in range(1, len(P) - 2):
        p0, p1, p2, p3 = P[i - 1], P[i], P[i + 1], P[i + 2]
        for k in range(n_per):
            t = k / n_per
            t2, t3 = t * t, t * t * t
            out.append(tuple(0.5 * ((2 * p1[j]) + (-p0[j] + p2[j]) * t + (2 * p0[j] - 5 * p1[j] + 4 * p2[j] - p3[j]) * t2
                                     + (-p0[j] + 3 * p1[j] - 3 * p2[j] + p3[j]) * t3) for j in range(3)))
    out.append(tuple(pts[-1]))
    return out


def _resample(dense, step):
    """[(x, z, w, s)] every `step` blocks of arc length"""
    cum = [0.0]
    for a, b in zip(dense, dense[1:]):
        cum.append(cum[-1] + math.hypot(b[0] - a[0], b[1] - a[1]))
    L = cum[-1]
    out = []
    j = 0
    n = int(L // step)
    for i in range(n + 1):
        s = i * step
        while j < len(cum) - 2 and cum[j + 1] < s:
            j += 1
        seg = cum[j + 1] - cum[j]
        t = 0.0 if seg <= 0 else (s - cum[j]) / seg
        a, b = dense[j], dense[j + 1]
        out.append((a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, s))
    if out[-1][3] < L - 1e-6:
        e = dense[-1]
        out.append((e[0], e[1], e[2], L))
    return out


PATH = _resample(_catmull(CTRL, 40), 1.0)          # (x, z, base half width, s)
LENGTH = PATH[-1][3]


def path_at(s):
    """(x, z, base w, dir (dx, dz)) at arc length s (clamped)"""
    s = max(0.0, min(LENGTH, s))
    i = min(len(PATH) - 2, int(s))
    a, b = PATH[i], PATH[i + 1]
    t = 0.0 if b[3] == a[3] else (s - a[3]) / (b[3] - a[3])
    dx, dz = b[0] - a[0], b[1] - a[1]
    n = math.hypot(dx, dz) or 1.0
    return a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, (dx / n, dz / n)


def _s_of_ctrl(i):
    x, z = CTRL[i][0], CTRL[i][1]
    return min(PATH, key=lambda p: (p[0] - x) ** 2 + (p[1] - z) ** 2)[3]


ZONE_S = {zn: _s_of_ctrl(ci) for zn, ci in ZONE_CTRL.items()}


def _clearing_discs():
    out = []
    for zn, r, off, amp in CLEARINGS:
        x, z, _w, (dx, dz) = path_at(ZONE_S[zn])
        # right of the walking direction (dx, dz) is (-dz, dx)
        out.append((zn, x - dz * off, z + dx * off, r, amp))
    return tuple(out)


DISCS = _clearing_discs()


def gate_s(n):
    """arc length of gate n (1..4): past the exit edge of clearing n"""
    return ZONE_S[n] + dict((c[0], c[1]) for c in CLEARINGS)[n] + GATE_AFTER


# path segments (4-block chords) in 32-block buckets for the nearest-point queries
_SEG_STEP = 4
_SEGS = []
for _i in range(0, len(PATH) - 1, _SEG_STEP):
    _a, _b = PATH[_i], PATH[min(len(PATH) - 1, _i + _SEG_STEP)]
    _SEGS.append((_a[0], _a[1], _b[0], _b[1], _a[3], _b[3], _a[2], _b[2]))
_BUCKET = 32
_REACH = 80.0                    # beyond this from the path nothing of the valley exists
_BUCKETS = {}
for _k, (_ax, _az, _bx, _bz, *_r) in enumerate(_SEGS):
    for _gx in range(math.floor((min(_ax, _bx) - _REACH) / _BUCKET), math.floor((max(_ax, _bx) + _REACH) / _BUCKET) + 1):
        for _gz in range(math.floor((min(_az, _bz) - _REACH) / _BUCKET), math.floor((max(_az, _bz) + _REACH) / _BUCKET) + 1):
            _BUCKETS.setdefault((_gx, _gz), []).append(_k)


def path_near(x, z):
    """(distance, s, base half width) of the nearest path point, or None beyond _REACH (+ a bucket)"""
    cand = _BUCKETS.get((math.floor(x / _BUCKET), math.floor(z / _BUCKET)))
    if not cand:
        return None
    best = None
    for k in cand:
        ax, az, bx, bz, sa, sb, wa, wb = _SEGS[k]
        vx, vz = bx - ax, bz - az
        ll = vx * vx + vz * vz
        t = 0.0 if ll == 0 else max(0.0, min(1.0, ((x - ax) * vx + (z - az) * vz) / ll))
        px, pz = ax + vx * t, az + vz * t
        d2 = (x - px) ** 2 + (z - pz) ** 2
        if best is None or d2 < best[0]:
            best = (d2, sa + (sb - sa) * t, wa + (wb - wa) * t)
    return math.sqrt(best[0]), best[1], best[2]


# ---------------------------------------------------------------------------------------------------------------
# the floor (signed distance: < 0 inside) and the arena's own flat field

# the arena's open field radius by bearing (inside it the theme builds; the hills rise from here)
_R_KEYS = ((0, 41.0), (30, 41.0), (55, 37.0), (90, 35.0), (120, 35.5), (140, 32.5), (155, 30.0), (180, 29.6), (205, 30.0),
           (220, 32.5), (240, 35.5), (270, 35.0), (305, 37.0), (330, 41.0), (360, 41.0))


def arena_r(br):
    for (b0, r0), (b1, r1) in zip(_R_KEYS, _R_KEYS[1:]):
        if b0 <= br <= b1:
            return r0 + (r1 - r0) * smooth(0.0, 1.0, (br - b0) / (b1 - b0))
    return _R_KEYS[0][1]


def f_arena(x, z):
    """signed distance to the arena's open field (the theme's ground: walk, pond, walls, groves) at a point"""
    br = bearing(x, z)
    return dist_c(x, z) - arena_r(br)


def _warp(x, z):
    a = 3.2 * smooth(36.0, 60.0, dist_c(x, z))
    if a <= 0:
        return x, z
    return (x + a * (fbm(x, z, 26.0, 11) - 0.5) * 2, z + a * (fbm(x, z, 26.0, 13) - 0.5) * 2)


_FV = {}


def f_valley(x, z):
    """signed distance of column (x, z) to the walkable valley floor (the path corridor + the clearings); cached"""
    key = (x, z)
    v = _FV.get(key)
    if v is not None:
        return v
    px, pz = x + 0.5, z + 0.5
    wx, wz = _warp(px, pz)
    pn = path_near(wx, wz)
    if pn is None:
        _FV[key] = 999.0
        return 999.0
    d, s, w = pn
    near_arena = smooth(40.0, 62.0, dist_c(px, pz))
    w += (1.0 + 0.6 * near_arena) * (vnoise(s, 0.0, 9.0, 21) - 0.5) * 2 * near_arena
    f = d - w
    for zn, cx, cz, r, amp in DISCS:
        dd = math.hypot(wx - cx, wz - cz)
        if dd - r - amp > f + 6:
            continue
        a = math.atan2(wz - cz, wx - cx)
        rr = r + amp * (vnoise(math.cos(a) * r / 4.5, math.sin(a) * r / 4.5, 1.0, 31 + zn) - 0.5) * 2
        f = smin(f, dd - rr, 6.0)
    _FV[key] = f
    return f


def walkable(x, z):
    """the walkable valley floor (not the arena's field; the arena walk disc is the theme's)"""
    return f_valley(x, z) <= 0.0


def f_floor(x, z):
    """the flat region (valley floor or the arena's field): hills rise where it is > 0"""
    return smin(f_valley(x, z), f_arena(x + 0.5, z + 0.5), 3.0)


# ---------------------------------------------------------------------------------------------------------------
# zone parameter t (0 spawn .. 1 arena) and the hill heights

_T = {}


def t_at(x, z):
    """the palette parameter of a column: the nearest path point's share of the length, pulled to 1 near the arena"""
    key = (x, z)
    v = _T.get(key)
    if v is not None:
        return v
    pn = path_near(x + 0.5, z + 0.5)
    t = 1.0 if pn is None else pn[1] / LENGTH
    w = 1.0 - smooth(60.0, 105.0, dist_c(x + 0.5, z + 0.5))
    t = t + (1.0 - t) * w
    if z + 0.5 < C[1] - 28.0:
        # the far ridges north of the arena (under the moon): the dusk forest again, not the field's grey
        t = lerp(t, 0.74, smooth(50.0, 74.0, dist_c(x + 0.5, z + 0.5)))
    _T[key] = t
    return t


def _sat(v):
    """linear near 0, saturating to 1"""
    return v / (1.0 + v ** 3) ** (1.0 / 3.0)


_TOP = {}
Z5_CREST = 0.78                  # the final approach: crest height share
Z5_SLOPE = 0.75                  # the final approach: rise per block over the bank (elsewhere 1.3 .. 1.85, the bowl >= 1.6)
Z5_BANK = 2.0                    # the final approach: the first step up from the floor (elsewhere 2.25 .. 3.85)


def hill_params(x, z):
    px, pz = x + 0.5, z + 0.5
    t = t_at(x, z)
    # crest height above the ground: low meadow hills at the spawn, the deepest forest gorge in the middle
    base = 19.0 + 11.0 * smooth(0.08, 0.42, t) - 3.0 * smooth(0.78, 1.0, t)
    hc = base + 7.0 * (fbm(px, pz, 44.0, 41) - 0.5) * 2 + 2.5 * (fbm(px, pz, 13.0, 43) - 0.5) * 2
    s1 = 1.3 + 0.55 * fbm(px, pz, 30.0, 45)
    so = 13.0 + 9.0 * fbm(px, pz, 35.0, 47)
    bank = 2.25 + 1.6 * fbm(px, pz, 9.0, 49)
    # the arena bowl: steeper, its rim near the box edge
    dc = dist_c(px, pz)
    w_ar = 1.0 - smooth(52.0, 78.0, dc)
    if w_ar > 0:
        br = bearing(px, pz)
        hc_ar = 24.0 + 5.0 * (fbm(px, pz, 20.0, 51) - 0.5) * 2
        # the moon's sector: a low saddle (the moon rises over it), the west side (the pine) higher than the east
        dm = angdiff(br, MOON_BEARING)
        notch = smooth(14.0, 44.0 if dm > 0 else 34.0, abs(dm))
        hc_ar = lerp(4.5, hc_ar, notch)
        rr = arena_r(br)
        s1_ar = max(1.6, (hc_ar - 2.0) * 1.5 / max(6.0, 49.0 - rr))
        hc = lerp(hc, hc_ar, w_ar)
        s1 = lerp(s1, s1_ar, w_ar)
        so = lerp(so, 16.0, w_ar)
    # the final approach Z5 (past gate 4, outside the bowl's inner rim): lower crests and a gentle, open slope up from
    # the bank, so the last walk is a wide dell under the sky and not a slot between rock walls
    pn = path_near(px, pz)
    if pn is not None:
        wz5 = smooth(gate_s(4) + 6.0, gate_s(4) + 26.0, pn[1]) * (1.0 - smooth(16.0, 34.0, pn[0])) * smooth(31.0, 44.0, dc)
        if wz5 > 0:
            hc = lerp(hc, hc * Z5_CREST, wz5)
            s1 = lerp(s1, Z5_SLOPE, wz5)
            bank = lerp(bank, Z5_BANK, wz5)
    # the moon's sector far out: low ground only (the moon must stay in open sky from the arena)
    dm = abs(angdiff(bearing(px, pz), MOON_BEARING))
    if dm < MOON_SECTOR + 15 and dc < 170 and pz < C[1]:
        hc = min(hc, lerp(4.5, hc, smooth(MOON_SECTOR - 10, MOON_SECTOR + 15, dm)))
    return t, max(3.0, hc), s1, so, bank


START_EYE = (880.5, 202.62, 31.5)      # the arena start (api ARENA start) eye: the moon is lowest from here
MOON_LINE = math.tan(math.atan2(MOON[1] - 5.0 - START_EYE[1], math.hypot(MOON[0] - START_EYE[0], MOON[2] - START_EYE[2])))


def moon_line_y(x, z):
    """the height of the sight line from the start eye over the moon's lower edge, at column (x, z)"""
    return START_EYE[1] + MOON_LINE * math.hypot(x + 0.5 - START_EYE[0], z + 0.5 - START_EYE[2])


def far_h(x, z):
    """low forested ridges far north of the arena: the horizon under the moon (never above its sight line)"""
    px, pz = x + 0.5, z + 0.5
    if pz > -30:
        return 0.0
    dc = dist_c(px, pz)
    if dc < 56 or dc > 175:
        return 0.0
    da = abs(angdiff(bearing(px, pz), 15.0))
    if da > 80:
        return 0.0
    w = smooth(56.0, 82.0, dc) * (1.0 - smooth(135.0, 175.0, dc)) * (1.0 - smooth(55.0, 80.0, da))
    h = (4.0 + 8.0 * fbm(px, pz, 28.0, 63)) * w
    return min(h, moon_line_y(x, z) - 9.0 - GROUND)


def top_y(x, z):
    """the top block y of column (x, z): GROUND on the flat (floor, arena field, plain), more on a hill; cached"""
    key = (x, z)
    v = _TOP.get(key)
    if v is not None:
        return v
    f = f_floor(x, z)
    if f <= 0.0:
        _TOP[key] = GROUND
        return GROUND
    if f > 75.0:
        y = GROUND + max(0, int(round(far_h(x, z) * smooth(1.0, 18.0, keep_out_dist(x + 0.5, z + 0.5)))))
        _TOP[key] = y
        return y
    t, hc, s1, so, bank = hill_params(x, z)
    bank = min(bank, hc)
    fc = 1.7 * (hc - bank) / s1
    h = bank + (hc - bank) * _sat(f * s1 / max(0.5, hc - bank))
    if f > fc:
        h *= 1.0 - smooth(0.0, so, f - fc)
    if walkable_adjacent_hill(x, z, f):
        h = max(h, 2.0)                # the first hill column beside the floor is a >= 2 b bank (no step up)
    h = max(h, far_h(x, z))
    h *= smooth(1.0, 18.0, keep_out_dist(x + 0.5, z + 0.5))
    y = GROUND + int(round(h))
    y = min(y, GROUND + HILL_TOP_MAX - GROUND)
    _TOP[key] = y
    return y


def walkable_adjacent_hill(x, z, f=None):
    if f is None:
        f = f_floor(x, z)
    if f > 3.0:
        return False
    return any(walkable(x + dx, z + dz) for dx in (-1, 0, 1) for dz in (-1, 0, 1) if dx or dz)


# ---------------------------------------------------------------------------------------------------------------
# palettes along t

def phase(t, x, z, y=0):
    """a dithered phase index 0 meadow, 1 forest, 2 dusk, 3 field"""
    tt = t + 0.07 * (vnoise(x, z + 31 * y, 7.0, 61) - 0.5) * 2
    return 0 if tt < 0.3 else 1 if tt < 0.66 else 2 if tt < 0.85 else 3


def _pick(table, v):
    acc = 0.0
    for blk, share in table:
        acc += share
        if v < acc:
            return blk
    return table[-1][0]


# hill surface top blocks per phase (noise patches: v = fbm in 0..1, so the shares are approximate)
TOPS = (
    (('grass_block', 0.80), ('coarse_dirt', 0.07), ('moss_block', 0.06), ('podzol', 0.07)),
    (('grass_block', 0.55), ('podzol', 0.20), ('moss_block', 0.15), ('coarse_dirt', 0.10)),
    (('podzol', 0.35), ('moss_block', 0.25), ('grass_block', 0.20), ('coarse_dirt', 0.12), ('mycelium', 0.08)),
    (('grass_block', 0.28), ('moss_block', 0.22), ('podzol', 0.18), ('mycelium', 0.18), ('coarse_dirt', 0.08),
     ('pale_moss_block', 0.06)),
)
FLOORS = (
    (('grass_block', 0.88), ('coarse_dirt', 0.05), ('moss_block', 0.04), ('podzol', 0.03)),
    (('grass_block', 0.55), ('podzol', 0.18), ('moss_block', 0.17), ('coarse_dirt', 0.10)),
    (('podzol', 0.30), ('moss_block', 0.25), ('coarse_dirt', 0.20), ('grass_block', 0.12), ('mycelium', 0.13)),
    (('mycelium', 0.55), ('pale_moss_block', 0.14), ('coarse_dirt', 0.14), ('moss_block', 0.09), ('tuff', 0.08)),
)
ROCKS = (
    (('stone', 0.74), ('andesite', 0.18), ('cobblestone', 0.08)),
    (('stone', 0.60), ('andesite', 0.15), ('mossy_cobblestone', 0.15), ('tuff', 0.10)),
    (('stone', 0.40), ('tuff', 0.30), ('andesite', 0.15), ('deepslate', 0.15)),
    (('tuff', 0.45), ('stone', 0.30), ('andesite', 0.15), ('deepslate', 0.10)),
)
BOULDERS = (
    (('stone', 0.4), ('andesite', 0.25), ('mossy_cobblestone', 0.2), ('cobblestone', 0.15)),
    (('mossy_cobblestone', 0.35), ('andesite', 0.2), ('stone', 0.2), ('tuff', 0.15), ('mossy_stone_bricks', 0.1)),
    (('tuff', 0.35), ('mossy_cobblestone', 0.25), ('deepslate', 0.2), ('andesite', 0.2)),
    (('tuff', 0.45), ('andesite', 0.2), ('deepslate', 0.2), ('cobbled_deepslate', 0.15)),
)
SUBSOIL = ('dirt', 'dirt', 'coarse_dirt', 'rooted_dirt')
PLANT_OK = {'grass_block', 'podzol', 'moss_block', 'coarse_dirt', 'dirt', 'rooted_dirt', 'mycelium', 'pale_moss_block'}
DRY_OK = {'grass_block', 'podzol', 'moss_block', 'coarse_dirt', 'dirt', 'rooted_dirt', 'mycelium', 'pale_moss_block'}


def surface_block(x, z, t, on_floor, steep):
    ph = phase(t, x, z)
    v = fbm(x, z, 6.0 if on_floor else 5.0, 71 + ph)
    v = min(0.999, max(0.0, (v - 0.22) / 0.56))
    if steep and not on_floor and fbm(x, z, 4.0, 73) > 0.6:
        return 'coarse_dirt'
    return _pick((FLOORS if on_floor else TOPS)[ph], v)


def rock_block(x, y, z, t):
    ph = phase(t, x, z, y // 6)
    v = vnoise3(x, y, z, 6.0, 81 + ph)
    v = min(0.999, max(0.0, (v - 0.2) / 0.6))
    return _pick(ROCKS[ph], v)


# ---------------------------------------------------------------------------------------------------------------
# features: trees, bushes, boulders (anchored on a jittered grid; deterministic, global)

GRID = 5                         # one candidate anchor per 5 x 5 cell
REACH = 8                        # max horizontal extent of a feature from its anchor


def _anchor(gx, gz):
    return (gx * GRID + int(mix(gx, gz, 301) * GRID), gz * GRID + int(mix(gx, gz, 303) * GRID))


def _moon_sector(x, z):
    return abs(angdiff(bearing(x + 0.5, z + 0.5), MOON_BEARING)) < MOON_SECTOR and dist_c(x + 0.5, z + 0.5) < 170 and z < C[1]


def feature_at(gx, gz):
    """the feature of grid cell (gx, gz): (kind, x, z, params) or None"""
    ax, az = _anchor(gx, gz)
    f = f_floor(ax, az)
    if f > 70 and far_h(ax, az) < 1.0:
        return None
    t = t_at(ax, az)
    ph = phase(t, ax, az)
    r = mix(gx, gz, 307)
    arena = dist_c(ax + 0.5, az + 0.5) < 47.5 and f_arena(ax + 0.5, az + 0.5) < 4.0   # the theme's field + its first bank metres
    if arena:
        return None
    if f <= 0:
        # the floor: boulders near the edges only, clear of the trodden path; trees stand only on the hills
        fv = f_valley(ax, az)
        if fv > 0 or fv < -3.5 or r > 0.10:
            return None
        r_b = 0.9 + 0.7 * mix(gx, gz, 309)
        pl = path_lat(ax, az)
        if pl is not None and abs(pl[0]) < 1.5 + r_b + 1.2:
            return None                # 12-22c: none on or beside the trodden path (four lay across it and slowed a walker)
        return ('boulder', ax, az, {'r': r_b, 'floor': True, 'ph': ph})
    top = top_y(ax, az)
    if top == GROUND or keep_out_dist(ax + 0.5, az + 0.5) < REACH + 2:
        return None                    # the plain beyond the hills stays the world's bare grass; nothing near another arena
    slope = max(abs(top_y(ax + 1, az) - top_y(ax - 1, az)), abs(top_y(ax, az + 1) - top_y(ax, az - 1)))
    if _moon_sector(ax, az):
        room = moon_line_y(ax, az) - 2.0 - (top + 1)          # the tree top stays under the moon's sight line
        if dist_c(ax + 0.5, az + 0.5) > 60 and room >= 5 and r < 0.55:
            return ('spruce' if mix(gx, gz, 311) < 0.6 else 'dark_oak', ax, az,
                    {'ph': 2, 'top': top, 'k': mix(gx, gz, 317), 'hmax': int(room)})
        return ('boulder', ax, az, {'r': 1.0 + 1.0 * mix(gx, gz, 311), 'floor': False, 'ph': ph}) if r < 0.08 else None
    # tree density: none on the first metres of the bank, dense on the upper slopes and the crests
    hh = top - GROUND
    dens = 0.15 + 0.65 * smooth(2.0, 9.0, f) * smooth(3.0, 12.0, hh) - 0.2 * smooth(3.5, 6.0, slope)
    dens += (0.15 if ph == 1 else 0.05 if ph == 2 else 0.0)
    dens *= 1.0 - smooth(1.0, 6.0, -(f - 2.5) if f < 2.5 else 0.0)
    if f > 45:
        dens = dens * (1.0 - smooth(45.0, 62.0, f)) + 0.5 * smooth(1.5, 5.0, far_h(ax, az))
    if r < dens:
        k = mix(gx, gz, 313)
        if ph == 0:
            kind = 'oak_big' if k < 0.22 else 'oak' if k < 0.58 else 'birch' if k < 0.95 else 'bush'
        elif ph == 1:
            kind = 'spruce' if k < 0.48 else 'pine' if k < 0.66 else 'dark_oak' if k < 0.78 else 'birch' if k < 0.86 and t < 0.48 \
                else 'oak' if k < 0.9 else 'bush'
        elif ph == 2:
            kind = 'spruce' if k < 0.4 else 'dark_oak' if k < 0.62 else 'pine' if k < 0.78 else 'cherry' if k < 0.88 else 'bush'
        else:
            kind = 'spruce' if k < 0.34 else 'dark_oak' if k < 0.56 else 'cherry' if k < 0.76 else 'pine' if k < 0.9 else 'bush'
        return (kind, ax, az, {'ph': ph, 'top': top, 'k': mix(gx, gz, 317)})
    if r < dens + 0.08:
        return ('boulder', ax, az, {'r': 1.1 + 1.6 * mix(gx, gz, 319), 'floor': False, 'ph': ph})
    if r < dens + 0.14 and slope <= 3:
        return ('bush', ax, az, {'ph': ph, 'top': top, 'k': mix(gx, gz, 321)})
    return None


def _put(g, c, b, pri):
    """priority writes: 3 trunks / rock, 2 leaves, 1 plants"""
    old = g.get(c)
    if old is None or old[1] < pri:
        g[c] = (b, pri)


def _ellipsoid(g, cx, cy, cz, rx, ry, rz, blk, seed, pri=2, hollow_p=0.08):
    for y in range(math.floor(cy - ry), math.ceil(cy + ry) + 1):
        for z in range(math.floor(cz - rz), math.ceil(cz + rz) + 1):
            for x in range(math.floor(cx - rx), math.ceil(cx + rx) + 1):
                e = ((x + 0.5 - cx) / rx) ** 2 + ((y + 0.5 - cy) / ry) ** 2 + ((z + 0.5 - cz) / rz) ** 2
                if e <= 1.0 and mix(x, y, z, seed) > hollow_p + 0.35 * e * e:
                    _put(g, (x, y, z), blk, pri)


def _trunk(g, x, z, y0, y1, kind):
    for y in range(y0, y1 + 1):
        _put(g, (x, y, z), log(kind), 3)


def _branch(g, x0, y0, z0, x1, y1, z1, kind):
    n = max(abs(x1 - x0), abs(y1 - y0), abs(z1 - z0), 1)
    prev = None
    for i in range(n + 1):
        t = i / n
        c = (round(x0 + (x1 - x0) * t), round(y0 + (y1 - y0) * t), round(z0 + (z1 - z0) * t))
        if prev is not None:
            dx, dy, dz = c[0] - prev[0], c[1] - prev[1], c[2] - prev[2]
            axis = 'y' if dy and not dx and not dz else 'x' if abs(dx) >= abs(dz) and dx else 'z' if dz else 'y'
        else:
            axis = 'y'
        _put(g, c, log(kind, axis), 3)
        prev = c


def _base_y(x, z, r=0):
    """the stand y for a trunk: the lowest top of the footprint + 1 (no floating roots)"""
    return min(top_y(x + dx, z + dz) for dx in range(0, r + 1) for dz in range(0, r + 1)) + 1


def build_feature(feat):
    """{(x, y, z): (block, priority)} of one feature"""
    kind, x, z, p = feat
    g = {}
    k = p.get('k', 0.5)
    if kind == 'boulder':
        ph = p['ph']
        r = p['r']
        base = top_y(x, z) if not p['floor'] else GROUND
        if p['floor']:
            r = min(r, 1.4)
        ry = r * (0.55 + 0.25 * mix(x, z, 331))
        cy = base + 1 + (ry * 0.35)
        rz = r * (0.8 + 0.4 * mix(x, z, 333))
        for yy in range(math.floor(cy - ry), math.ceil(cy + ry) + 1):
            for zz in range(math.floor(z + 0.5 - rz), math.ceil(z + 0.5 + rz) + 1):
                for xx in range(math.floor(x + 0.5 - r), math.ceil(x + 0.5 + r) + 1):
                    e = ((xx + 0.5 - x - 0.5) / r) ** 2 + ((yy + 0.5 - cy) / ry) ** 2 + ((zz + 0.5 - z - 0.5) / rz) ** 2
                    if e <= 1.0 and yy > top_y(xx, zz):
                        if p['floor'] and yy > GROUND + 2:
                            continue
                        v = vnoise3(xx, yy, zz, 2.0, 337)
                        _put(g, (xx, yy, zz), _p(_pick(BOULDERS[ph], min(0.999, max(0.0, (v - 0.2) / 0.6)))), 3)
        # moss on some tops
        for (xx, yy, zz), (b, _pr) in list(g.items()):
            if (xx, yy + 1, zz) not in g and mix(xx, yy, zz, 339) < (0.35 if ph >= 1 else 0.15):
                _put(g, (xx, yy, zz), _p('moss_block'), 3)
        return g
    if kind == 'bush':
        top = top_y(x, z)
        lk = ('oak', 'spruce', 'azalea', 'spruce')[p['ph']] if k > 0.3 else 'oak'
        if p['ph'] >= 2 and k < 0.3:
            lk = 'dark_oak'
        r = 1.2 + 0.9 * k
        _ellipsoid(g, x + 0.5, top + 1.2, z + 0.5, r, 1.1 + 0.4 * k, r * 0.9, leaves(lk), 341, pri=2, hollow_p=0.15)
        if lk == 'azalea' and mix(x, z, 343) < 0.5:
            for c in list(g):
                if mix(*c, 345) < 0.3:
                    g[c] = (leaves('flowering_azalea'), 2)
        return g
    base = _base_y(x, z, 1 if kind == 'dark_oak' else 0)
    if kind == 'oak':
        h = 4 + int(3 * k)
        _trunk(g, x, z, base, base + h, 'oak')
        _ellipsoid(g, x + 0.5, base + h + 0.2, z + 0.5, 2.6 + 0.8 * k, 2.2 + 0.4 * k, 2.6 + 0.6 * mix(x, z, 351), leaves('oak'), 353)
    elif kind == 'oak_big':
        h = 6 + int(3 * k)
        _trunk(g, x, z, base, base + h, 'oak')
        n = 3 + int(2 * mix(x, z, 361))
        for i in range(n):
            a = 2 * math.pi * (i / n + mix(x, z, 363 + i))
            d = 2.2 + 1.2 * mix(x, z, 365 + i)
            bx, bz = x + 0.5 + d * math.cos(a), z + 0.5 + d * math.sin(a)
            by = base + h - 1 + 2.0 * mix(x, z, 367 + i)
            _branch(g, x, base + h - 3, z, math.floor(bx), math.floor(by), math.floor(bz), 'oak')
            _ellipsoid(g, bx, by + 1.0, bz, 2.4 + 0.6 * mix(x, z, 369 + i), 1.9, 2.4, leaves('oak'), 371 + i)
        _ellipsoid(g, x + 0.5, base + h + 1.0, z + 0.5, 2.8, 2.2, 2.8, leaves('oak'), 379)
    elif kind == 'birch':
        h = 5 + int(3 * k)
        _trunk(g, x, z, base, base + h, 'birch')
        _ellipsoid(g, x + 0.5, base + h - 0.5, z + 0.5, 1.7 + 0.5 * k, 2.8, 1.7 + 0.4 * mix(x, z, 381), leaves('birch'), 383)
        _put(g, (x, base + h + 1, z), leaves('birch'), 2)
    elif kind in ('spruce', 'pine'):
        h = (8 + int(6 * k)) if kind == 'spruce' else (11 + int(5 * k))
        h = min(h, p.get('hmax', 99) - 1)
        _trunk(g, x, z, base, base + h - 1, 'spruce')
        top = base + h
        start = base + (2 if kind == 'spruce' else int(h * 0.55))
        rmax = (2.6 + 0.9 * k) if kind == 'spruce' else (2.2 + 0.6 * k)
        for y in range(start, top + 1):
            u = (top - y) / max(1, top - start)
            rad = (0.6 + rmax * u) if kind == 'spruce' else (0.8 + rmax * math.sin(math.pi * min(1.0, u * 1.15)) * 0.9)
            if kind == 'spruce' and (top - y) % 2 == 1:
                rad *= 0.7
            for dz in range(-4, 5):
                for dx in range(-4, 5):
                    if (dx or dz) and math.hypot(dx, dz) <= rad and mix(x + dx, y, z + dz, 391) > 0.1:
                        _put(g, (x + dx, y, z + dz), leaves('spruce'), 2)
        _put(g, (x, top, z), leaves('spruce'), 2)
        _put(g, (x, top + 1, z), leaves('spruce'), 2)
    elif kind == 'dark_oak':
        h = min(5 + int(4 * k), p.get('hmax', 99) - 3)
        for dx in (0, 1):
            for dz in (0, 1):
                _trunk(g, x + dx, z + dz, base, base + h, 'dark_oak')
        for i in range(3):
            a = 2 * math.pi * (i / 3 + mix(x, z, 401 + i))
            ex, ez = x + 1 + 2.6 * math.cos(a), z + 1 + 2.6 * math.sin(a)
            _branch(g, x, base + h - 1, z, math.floor(ex), base + h + 1, math.floor(ez), 'dark_oak')
        _ellipsoid(g, x + 1.0, base + h + 1.3, z + 1.0, 4.2 + 1.0 * k, 2.0, 4.0 + 0.8 * mix(x, z, 405), leaves('dark_oak'), 407)
    elif kind == 'cherry':
        h = 4 + int(2 * k)
        _trunk(g, x, z, base, base + h - 2, 'cherry')
        sx = 1 if mix(x, z, 411) < 0.5 else -1
        _branch(g, x, base + h - 2, z, x + 2 * sx, base + h, z, 'cherry')
        _branch(g, x, base + h - 2, z, x - sx, base + h + 1, z + (1 if mix(x, z, 413) < 0.5 else -1), 'cherry')
        _ellipsoid(g, x + 0.5 + 0.8 * sx, base + h + 1.2, z + 0.5, 3.8 + 0.7 * k, 1.9, 3.6, leaves('cherry'), 415)
        # hanging tips
        for dz in range(-4, 5):
            for dx in range(-4, 5):
                if 2.2 < math.hypot(dx, dz) <= 3.6 and mix(x + dx, z + dz, 417) < 0.2:
                    _put(g, (x + dx, base + h - 1, z + dz), leaves('cherry'), 1)
    # nothing above the box roof; leaves never inside the floor's reach (y < 205 over the walkable floor)
    out = {}
    for (cx, cy, cz), v in g.items():
        if cy > TREE_TOP_MAX:
            continue
        if v[1] < 3 and cy <= top_y(cx, cz):
            continue
        if v[1] < 3 and cy < STAND + 4 and walkable(cx, cz):
            continue
        out[(cx, cy, cz)] = v
    return out


_FEAT = {}


def features_near(x0, z0, x1, z1):
    """features whose anchor may reach the rect, in a fixed global order"""
    out = []
    for gz in range(math.floor((z0 - REACH) / GRID) - 1, math.floor((z1 + REACH) / GRID) + 2):
        for gx in range(math.floor((x0 - REACH) / GRID) - 1, math.floor((x1 + REACH) / GRID) + 2):
            key = (gx, gz)
            if key not in _FEAT:
                _FEAT[key] = feature_at(gx, gz)
            f = _FEAT[key]
            if f is not None:
                ax, az = f[1], f[2]
                if x0 - REACH <= ax <= x1 + REACH and z0 - REACH <= az <= z1 + REACH:
                    out.append((key, f))
    return out


# ---------------------------------------------------------------------------------------------------------------
# gates: one across the passage past each fight clearing (n 1..4); the base map is the OPEN state (no block in the box)

GATE_STYLE = {1: 'oak', 2: 'rocks', 3: 'spruce', 4: 'bamboo'}
GATE_Y = (STAND, STAND + 6)      # y 201..207: a 2-b pile + barrier over it, as high as the band (BAND_Y): the leap of 라이징 브레이크 lifts her 5 b
_GATES = {}


def gate_cells(n):
    """{(x, z): along} of gate n: the walkable cells of a 2-cell band across the passage (along = signed distance along
    the path from the gate line)"""
    if n in _GATES:
        return _GATES[n]
    px, pz, w, (dx, dz) = path_at(gate_s(n))
    out = {}
    R = int(w + 8)
    for z in range(math.floor(pz) - R, math.floor(pz) + R + 1):
        for x in range(math.floor(px) - R, math.floor(px) + R + 1):
            a = (x + 0.5 - px) * dx + (z + 0.5 - pz) * dz
            lat = (x + 0.5 - px) * (-dz) + (z + 0.5 - pz) * dx
            if -1.0 <= a < 1.0 and abs(lat) <= w + 6 and walkable(x, z):
                out[(x, z)] = a
    _GATES[n] = out
    return out


def gate_columns():
    cols = set()
    for n in GATE_STYLE:
        cols |= set(gate_cells(n))
    return cols


def gate_blocks(n):
    """{(x, y, z): block} of the closed gate n (every cell of its box, GATE_Y, gets something solid)"""
    cells = gate_cells(n)
    px, pz, w, (dx, dz) = path_at(gate_s(n))
    style = GATE_STYLE[n]
    axis = 'x' if abs(dz) > abs(dx) else 'z'          # logs lie across the path
    out = {}
    for (x, z), a in sorted(cells.items()):
        lat = (x + 0.5 - px) * (-dz) + (z + 0.5 - pz) * dx
        v = mix(x, z, 601 + n)
        if style == 'oak':
            out[(x, 201, z)] = log('oak', axis)
            out[(x, 202, z)] = log('oak', axis) if v < 0.75 else leaves('oak')
            out[(x, 203, z)] = leaves('oak') if v < 0.35 else BARRIER
        elif style == 'spruce':
            out[(x, 201, z)] = log('spruce', axis)
            out[(x, 202, z)] = log('spruce', axis) if v < 0.7 else leaves('spruce')
            out[(x, 203, z)] = leaves('spruce') if v < 0.3 else BARRIER
        elif style == 'rocks':
            r = ('mossy_cobblestone', 'andesite', 'stone', 'mossy_cobblestone', 'cobblestone')[int(v * 5)]
            out[(x, 201, z)] = _p(r)
            out[(x, 202, z)] = _p(('moss_block', 'mossy_cobblestone', 'andesite')[int(mix(x, z, 611) * 3)])
            out[(x, 203, z)] = _p('moss_carpet') if v < 0.4 else BARRIER
        else:
            # bamboo: a fence on the line nearest a = 0 (4-connected), stalks behind
            out[(x, 201, z)] = _p('bamboo_block[axis=y]') if a >= 0 else _p('bamboo[age=1,leaves=none,stage=1]')
            out[(x, 202, z)] = _p('bamboo_block[axis=y]') if a >= 0 else _p('bamboo[age=1,leaves=small,stage=1]')
            out[(x, 203, z)] = BARRIER if a >= 0 else _p('bamboo[age=1,leaves=large,stage=1]')
        for y in range(204, GATE_Y[1] + 1):
            out[(x, y, z)] = BARRIER
    return out


def gate_box(n):
    cells = gate_cells(n)
    xs = [c[0] for c in cells]
    zs = [c[1] for c in cells]
    return (min(xs), GATE_Y[0], min(zs), max(xs), GATE_Y[1], max(zs))


# ---------------------------------------------------------------------------------------------------------------
# ground cover, path, lights

def path_offset(s):
    return 2.4 * (vnoise(s, 0.0, 26.0, 501) - 0.5) * 2


def path_lat(x, z):
    """(signed lateral distance of a column's centre from the trodden path's centreline, s) or None far from the path"""
    pn = path_near(x + 0.5, z + 0.5)
    if pn is None:
        return None
    d, s, w = pn
    px, pz, _w, (dx, dz) = path_at(s)
    off = path_offset(s) * min(1.0, max(0.0, (w - 2.5) / 2.0))
    return (x + 0.5 - px) * (-dz) + (z + 0.5 - pz) * dx - off, s


def path_cell(x, z):
    """the trodden path on the floor: (width class) or None"""
    pl = path_lat(x, z)
    if pl is None or not walkable(x, z):
        return None
    lat, s = pl
    half = 1.15 + 0.35 * vnoise(s, 3.0, 11.0, 503)
    if s > LENGTH - 12:
        return None
    return abs(lat) <= half


def floor_light_level(t, zone_dist):
    """the hidden light level over the floor: brighter in the fight clearings (a feet cell is <= 7 from a light: >= 6)"""
    clear = 1.0 - smooth(0.0, 6.0, zone_dist)
    return int(round(lerp(13.0, 15.0, clear)))


def zone_dist(x, z):
    """distance outside the nearest fight clearing disc (<= 0 inside)"""
    best = 999.0
    for zn, cx, cz, r, amp in DISCS:
        if zn == 0:
            continue
        best = min(best, math.hypot(x + 0.5 - cx, z + 0.5 - cz) - r)
    return best


LIGHT_Y = 203                    # hidden lights over the floor (2 above the stand: no plant cell, no head bump)


def light_lattice(x, z):
    return (x + 7 * z) % 25 == 0


def _light_ok(x, z):
    return walkable(x, z) and (x, z) not in gate_columns()


_LS = {}


def light_spot(x, z):
    """True: column (x, z) carries a floor light (y LIGHT_Y). The lattice (every cell within L1 3 of a lattice point); a
    lattice point off the floor (on the bank) or in a gate passes its light to the nearest floor column within L1 2
    (ties: the smaller (x, z)), so the floor edge is lit as well as the middle"""
    key = (x, z)
    v = _LS.get(key)
    if v is not None:
        return v
    v = False
    if _light_ok(x, z):
        if light_lattice(x, z):
            v = True
        else:
            for dx in range(-2, 3):
                for dz in range(-2 + abs(dx), 3 - abs(dx)):
                    px, pz = x + dx, z + dz
                    if not light_lattice(px, pz) or _light_ok(px, pz):
                        continue
                    best = None
                    for ex in range(-2, 3):
                        for ez in range(-2 + abs(ex), 3 - abs(ex)):
                            q = (px + ex, pz + ez)
                            if _light_ok(*q):
                                k = (abs(ex) + abs(ez), q)
                                if best is None or k < best:
                                    best = k
                    if best and best[1] == key:
                        v = True
    _LS[key] = v
    return v


# ---------------------------------------------------------------------------------------------------------------
# the column content

def column_blocks(x, z, out, tops=None):
    """ground, hill body and surface plants of column (x, z) into out {(x, y, z): (block, pri)}"""
    top = top_y(x, z)
    t = t_at(x, z)
    on_floor = top == GROUND
    nb = (top_y(x + 1, z), top_y(x - 1, z), top_y(x, z + 1), top_y(x, z - 1))
    lo = min(nb)
    steep = top - lo >= 3
    if on_floor:
        fv = f_valley(x, z)
        if fv > 0:
            # the plain beyond the hills (or a sliver at the arena box): the world's own grass, nothing on it (the pieces
            # drop it, so the built area never shows its chunk edges)
            out[(x, GROUND, z)] = (_p('grass_block'), 3)
            return 'plain'
        sb = surface_block(x, z, t, True, False)
        if fv <= 0 and path_cell(x, z):
            ph = phase(t, x, z)
            v = mix(x, z, 511)
            sb = ('dirt_path' if v < 0.8 else 'coarse_dirt') if ph == 0 else \
                 ('coarse_dirt' if v < 0.45 else 'dirt_path' if v < 0.75 else 'gravel') if ph == 1 else \
                 ('coarse_dirt' if v < 0.5 else 'gravel' if v < 0.7 else 'tuff' if v < 0.85 else 'podzol') if ph == 2 else \
                 ('tuff' if v < 0.3 else 'coarse_dirt' if v < 0.65 else 'gravel' if v < 0.8 else 'pale_moss_block')
            out[(x, GROUND, z)] = (_p(sb), 3)
            return 'path'
        out[(x, GROUND, z)] = (_p(sb), 3)
        return sb
    # a hill column: surface, subsoil, rock; the bank face rocky
    bankish = f_floor(x, z) < 3.0
    sb = surface_block(x, z, t, False, steep)
    dd = 0 if bankish else 1 if steep else 2 + int(mix(x, z, 521) < 0.5)
    ph = phase(t, x, z)
    out[(x, GROUND, z)] = (_p('dirt'), 3)
    for y in range(GROUND + 1, top + 1):
        depth = top - y
        if depth == 0:
            b = sb if not (bankish and sb in ('coarse_dirt',)) else 'moss_block'
        elif depth <= dd:
            v = vnoise3(x, y, z, 4.0, 523 + ph)
            b = 'coarse_dirt' if v > (0.62 if ph < 2 else 0.5) else 'rooted_dirt' if v < 0.16 and ph == 1 else 'dirt'
        else:
            exposed = y > lo
            b = rock_block(x, y, z, t) if exposed or bankish else 'stone'
        out[(x, y, z)] = (_p(b), 3)
    return sb


def plant_for(x, z, sb, t, on_floor):
    """the plant on a surface block (or None): [(dy, block)]"""
    if sb not in PLANT_OK:
        return None
    ph = phase(t, x, z)
    v = mix(x, z, 531)
    patch = fbm(x, z, 7.0, 533)
    dense = 1.0 if not on_floor else 0.75
    if ph == 0:
        if patch > 0.62 and v < 0.28 * dense:
            fl = ('dandelion', 'poppy', 'oxeye_daisy', 'azure_bluet', 'cornflower')[int(vnoise(x, z, 9.0, 535) * 5) % 5]
            return [(1, _p(fl))]
        if patch > 0.55 and v < 0.36 * dense:
            return [(1, _p(f'wildflowers[facing={("north", "east", "south", "west")[int(mix(x, z, 537) * 4)]},flower_amount={1 + int(mix(x, z, 539) * 4)}]'))]
        if v < 0.30 * dense:
            return [(1, _p('short_grass'))]
        if v < 0.36 * dense:
            return [(1, _p('tall_grass[half=lower]')), (2, _p('tall_grass[half=upper]'))]
        if v < 0.38 * dense:
            return [(1, _p('bush'))]
        return None
    if ph == 1:
        if sb == 'moss_block' and v < 0.35:
            return [(1, _p('moss_carpet'))]
        if v < 0.14 * dense:
            return [(1, _p('fern'))]
        if v < 0.18 * dense:
            return [(1, _p('large_fern[half=lower]')), (2, _p('large_fern[half=upper]'))]
        if v < 0.34 * dense:
            return [(1, _p('short_grass'))]
        if v < 0.38 * dense and patch > 0.5:
            return [(1, _p(f'leaf_litter[facing={("north", "east", "south", "west")[int(mix(x, z, 541) * 4)]},segment_amount={1 + int(mix(x, z, 543) * 4)}]'))]
        return None
    if ph == 2:
        if sb == 'moss_block' and v < 0.3:
            return [(1, _p('moss_carpet'))]
        if v < 0.1 * dense:
            return [(1, _p('fern'))]
        if v < 0.24 * dense:
            return [(1, _p('short_dry_grass'))]
        if v < 0.30 * dense:
            return [(1, _p('tall_dry_grass'))]
        if v < 0.36 * dense and patch > 0.5:
            return [(1, _p(f'leaf_litter[facing={("north", "east", "south", "west")[int(mix(x, z, 545) * 4)]},segment_amount={1 + int(mix(x, z, 547) * 4)}]'))]
        return None
    if sb == 'pale_moss_block' and v < 0.45:
        return [(1, _p('pale_moss_carpet[bottom=true,east=none,north=none,south=none,west=none]'))]
    if v < 0.26 * dense:
        return [(1, _p('short_dry_grass'))]
    if v < 0.38 * dense:
        return [(1, _p('tall_dry_grass'))]
    if v < 0.39 * dense and sb != 'mycelium':
        return [(1, _p('firefly_bush'))]
    return None


def blocks_in(x0, z0, x1, z1, skip=None):
    """{(x, y, z): block} of the wild terrain in the column rect (y >= GROUND - 1): ground, hills, features, plants, the
    floor lights and the barrier band. skip(x, z) -> True drops a column (the arena's own field)."""
    g = {}
    surf = {}
    cols = [(x, z) for z in range(z0, z1 + 1) for x in range(x0, x1 + 1) if not (skip and skip(x, z))]
    for x, z in cols:
        surf[(x, z)] = column_blocks(x, z, g)
    colset = set(cols)
    for key, f in features_near(x0, z0, x1, z1):
        for c, v in build_feature(f).items():
            if (c[0], c[2]) in colset:
                old = g.get(c)
                if old is None or old[1] < v[1]:
                    g[c] = v
    gates = gate_columns()
    for c in [c for c in g if (c[0], c[2]) in gates and c[1] > GROUND]:
        del g[c]
    # a trunk / rock on a grass or mycelium surface: dirt under it (grass / mycelium under a cover turns to dirt at a
    # random tick: the same block from the start, nothing drifts)
    for (x, y, z), (b, pri) in list(g.items()):
        if pri >= 3 and y > GROUND and b not in (BARRIER,):
            below = g.get((x, y - 1, z))
            if below and below[0] in (_p('grass_block'), _p('mycelium')):
                g[(x, y - 1, z)] = (_p('dirt'), below[1])
    # plants on free surfaces
    for x, z in cols:
        top = top_y(x, z)
        sb = surf[(x, z)]
        if sb == 'path' or (x, top + 1, z) in g or (x, z) in gates:
            continue
        on_floor = top == GROUND
        pl = plant_for(x, z, sb, t_at(x, z), on_floor)
        if pl and all((x, top + dy, z) not in g for dy, _b in pl):
            for dy, b in pl:
                g[(x, top + dy, z)] = (b, 1)
    # floor lights
    for x, z in cols:
        if light_spot(x, z) and (x, LIGHT_Y, z) not in g:
            g[(x, LIGHT_Y, z)] = (light(floor_light_level(t_at(x, z), zone_dist(x, z))), 1)
    # the barrier band: every non-floor column touching the walkable floor gets barrier from its top + 1 up to BAND_Y
    for x, z in cols:
        if walkable(x, z) or not walkable_adjacent_hill(x, z):
            continue
        top = top_y(x, z)
        y = top + 1
        while y <= BAND_Y:
            if (x, y, z) in g and g[(x, y, z)][1] >= 2:
                y += 1
                continue
            g[(x, y, z)] = (BARRIER, 4)
            y += 1
    # a rock's or a tree's overhang over the path that the leap of 라이징 브레이크 (5 b, player/sk/b2) reaches (a stand of y 203..207): barrier on
    # it up to BAND_Y. A second leap from there would pass the band
    solid = lambda c: c in g and (g[c][1] >= 2 or '_leaves' in g[c][0])      # (a hanging leaf has the weight of a plant, but it carries her)
    for x, z in cols:
        if not walkable(x, z):
            continue
        for y in range(STAND + 2, BAND_Y + 1):
            if solid((x, y - 1, z)) and not solid((x, y, z)) and not solid((x, y + 1, z)):
                for yy in range(y, BAND_Y + 1):
                    if not solid((x, yy, z)):
                        g[(x, yy, z)] = (BARRIER, 4)
    return {c: v[0] for c, v in g.items()}


BAND_Y = 207                     # the barrier band reaches y 207 (the stand 201 + 6)


# ---------------------------------------------------------------------------------------------------------------
# the sky: the world clock stays frozen (gamerule advance_time false); rlk:field/sky sets its time from the player's z
# (the path runs strictly north, z falling from 621 to 35), so each place has its own hour: a bright late morning at the
# spawn, noon in Z1, afternoon in Z2, late afternoon in Z3, sunset in Z4, dusk along the final approach and the
# new-moon midnight from the S-bend on (the arena: no real moon beside the block moon). Constant inside a clearing.
# All on day 4 of the moon cycle (DAY_BASE): timeline minecraft:moon is new_moon from 96000 to 119999.

DAY_BASE = 96000                 # + time of day (0 sunrise, 6000 noon, 12000 sunset, 18000 midnight)
SKY_Q = 20                       # the time is set in steps of this many ticks
SKY_ARENA_Z = 62                 # z <= this: the arena's midnight (its look picks the clock: ARENA_CLOCK)
ARENA_CLOCK = {'moon': 114000, 'crimson': 306000, 'dark': 498000, 'plane': 690000}   # (plane: 라이덴's 일심정토, tools/mboss_arena_rd_plane.py); all new-moon midnight (day 18000, moon 114000)
_SKY_TOD = {0: 4500, 1: 6000, 2: 8000, 3: 10000, 4: 11800}          # time of day inside each clearing
_SKY_DUSK = (95, 13700)          # (z, tod) on the final approach: the sky is night-dark from here on (day timeline 13670)


def _sky_knots():
    """((z, tod) ...) with z falling: a plateau over each clearing's z extent, linear ramps between, the arena last"""
    out = []
    for zn, cx, cz, r, amp in DISCS:
        hi, lo = math.ceil(cz + r + amp + 1.0), math.floor(cz - r - amp - 1.0)
        out += [(hi, _SKY_TOD[zn]), (lo, _SKY_TOD[zn])]
    out += [_SKY_DUSK, (SKY_ARENA_Z, 18000)]
    for (za, _ta), (zb, _tb) in zip(out, out[1:]):
        assert za > zb, out
    return tuple(out)


SKY_KNOTS = _sky_knots()


def sky_clock(z, look='moon'):
    """the clock value rlk:field/sky sets for a player at block z (integer floor of Pos[2]); the same integer maths as
    the generated functions (tools/build_field.py)"""
    if z <= SKY_ARENA_Z:
        return ARENA_CLOCK[look]
    if z >= SKY_KNOTS[0][0]:
        return DAY_BASE + SKY_KNOTS[0][1]
    for (za, ta), (zb, tb) in zip(SKY_KNOTS, SKY_KNOTS[1:]):
        if zb <= z < za:
            if ta == tb:
                return DAY_BASE + ta
            return DAY_BASE + ta + (za - z) * (tb - ta) // ((za - zb) * SKY_Q) * SKY_Q
    raise ValueError(z)
