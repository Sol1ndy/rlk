"""Arena theme `hr_field` 「억새밭」: a field of knee-high plume reeds under a big moon, where 홍련 (the special boss, module
`scarlet`) waits: silver in the first phase, red in the second.

Theme module (tools/build_mboss_arena.py): plain Python, stdlib only, deterministic, no side effects on import, never writes
files. The arena generator imports `arena_layout`, `slices`, `look_lines`, `after_build`, `SENTINEL` and `CHECK`; the module
generator (api.deco()) reads `DECO`; the tests and renders read `POINTS`, the constants and `look_cells`. The constants copied
from tools/mboss_scarlet/api.py (MOON_POS, SEAT_POS, LOOK_ID) are asserted equal by tools/dev/sim/hr/tests/test_arena_hr.py.

Coordinates: the centre C (880, 201, 8) is a block corner, floor blocks at y 200, stand height 201. A cell (x, z) is "at
distance d" when its centre (x + 0.5, z + 0.5) is d blocks from (880, 8) horizontally; bearings are compass bearings
(0 north = -z: the moon side, 90 east = +x, 180 south = the arrival).

  walk (d <= 25)          y 200 flat full blocks: night earth (EARTH), some soul soil, muddy roots and tuff; reeds on it (below); a
                          flagstone path 2-3 b wide from the arrival to the foot of the stair, its stones half sunk; nothing
                          above the reeds below y 226. The seat clearing round api.SEAT_POS.
  ring (25 < d <= 27)     the same floor; barrier y 201..215 (closed), its lowest cell a hedge (HEDGE: a full block drawn as tall
                          reeds), so the field runs on past it
  reeds                   minecraft:pink_petals (no collision, #rlk:dash_pass, #rlk:view_pass), drawn as reeds by the resource
                          pack (tools/build_field_rp.py): flower_amount 1 tall, 2 knee-high, 3 pressed, 4 cut; facing = the look
                          and the set (REED): north / south carry the reeds that a fight may cut and that grow back, west /
                          east the short ones that belong to the place. On the walk 2 with clearings of 3 / 4, from r 22 on
                          more and more 1; outside the ring 1 up to the feet of the hills
  north (300..60 deg)     the lotus pond r 27-36 (irregular; water 1 deep, a dark rim with reeds, lily pads, big
                          dripleaf leaves; the 8 kit lotus props at DECO), a causeway of the path across it, the rough
                          rock two leaning stone slabs rise from at (888.2 -+ 5.5, -29.2) (the slabs are props of
                          tools/field_cards.py) with a stone stair between them that climbs toward the moon, a stone lantern at
                          the foot of each, one more on a rock islet, two cherry trees beside the slabs, the
                          far bank r 36-41, and the one old pine at 322 deg / r 38 leaning out over the water
  sides (60..300 via S)   low dark dry-stone walls at r 27-28.4 (1-2 b, moss carpet), small stone lanterns every 30 deg (warm
                          froglight fireboxes, drawn as paper lanterns), a 3-b gap at the arrival (x 879..881); four groves and a loose fence
                          of thin black poles (bamboo[stage=1], some with leaves) at r 28.6-41, a few leaning ones as props, six cherry trees at
                          70 / 110 / 135 / 225 / 250 / 290 deg, r 31.5-35
  beyond (r 38-46)        the theme's own ground ends at FIELD_R 46 (the bowl at W.arena_r <= 41); past it the wild hill ring of
                          tools/field_terrain.py (the terrain of the valley outside the box), its stone, earth and grass turned
                          to dark stone and night earth in patches that thin out toward the box edge, the moon's +-30 deg sector
                          low; two dark pagodas on the slopes left and right of the moon; the approach corridor from the
                          valley to the arrival gap (x 879..881, z 33..34) with the barrier band (y <= 207) along its edge
  light                   no hidden light blocks: the night is the timeline rlk:arena_sky's (tools/build_field.py: moonlight on
                          everything, a red light in the look crimson), and the lanterns are real lights. Natural mob spawning
                          is off in the map (rlk:field/init), so no cell needs block light
  moon, sky               no block moon: the moon, its halo, the marks on the slabs, mist, clouds, far ruins and the light round the
                          lanterns are cards (text_displays) of tools/field_cards.py, spawned by after_build() and dressed by the
                          look jobs. The
                          map's rlk:field/sky holds the frozen clock at 114000 (moon) / 306000 (crimson) / 498000 (dark)

Looks: `moon` (P1, the default the framework's ensure restores), `crimson` (P2) and `dark` (the blocks of crimson, only the sky
goes black). Two things change, all by `fill ... replace ... strict`: the facing of every reed (silver <-> red; cut and pressed
reeds are knee-high again; the hedge's block), distance of every cherry leaf (6 lilac <-> 7 crimson: all the trees in and round
the box) and age of the poles with leaves (0 teal <-> 1 dark red).
`look_lines(look)` = 2 slices, one a tick: the cards and the field, then the short reeds, the trees and the pole leaves. The commands are right
from any source look.
"""
import math

import field_cards as F
import field_terrain as W

THEME = 'hr_field'
AID = 'hr_field'

CX, CY, CZ = 880, 201, 8
RAD, WALK, SAFE = 28, 25, 23
BOX = {'x0': 832, 'y0': 190, 'z0': -40, 'x1': 928, 'y1': 250, 'z1': 56}
START = {'x': 880.5, 'y': 201.0, 'z': 31.5, 'yaw': 180.0, 'pitch': 0.0}
LOOKS = ('moon', 'crimson', 'dark')
CHECK = {'n': 5, 'theme': THEME, 'ver': 2, 'cx': CX, 'cy': CY, 'cz': CZ, 'r': RAD, 'walk': WALK, 'safe': SAFE,
         'start': dict(START), 'box': dict(BOX), 'looks': list(LOOKS), 'oob': {'y0': 198, 'y1': 236}}

# copied from tools/mboss_scarlet/api.py (asserted equal by tools/dev/sim/hr/tests/test_arena_hr.py)
MOON_POS = (889.0, 218.0, -34.0)
MOON_BEARING, MOON_ELEV, MOON_R = 12, 22, 9
SEAT_POS = (884.0, 201.0, 5.0)    # I1b (lead decision 1): 5 b nearer start on the same line (D0: 884.5 201 0)
LOOK_ID = {'moon': 1, 'crimson': 2, 'dark': 3}
assert F.MOON == MOON_POS and F.GLYPHS['moon'][1] == 2 * MOON_R

FLOOR_Y = CY - 1                 # 200: the floor top
SENT_Y = 196                     # the sentinel cell under the centre
CLEAR_Y = (202, 225)             # above the reeds of the walk disc: nothing
BARRIER_R, BARRIER_Y = 27.0, (201, 215)
WALL_R = (27.0, 28.4)            # the dry-stone walls (sides and south)
FIELD_R = 46.0                   # the theme's own ground never reaches farther (the bowl ends at W.arena_r <= 41)
GROUND_Y0 = 190                  # the box floor: the ground layers from here (the flat world: stone, dirt 197..199)
EYE = CY + 1.62
MAX_FILL = 32768
# (its block is this version's own: a job that an older version left half done finds the wrong one and builds anew)
SENTINEL = ((CX, SENT_Y, CZ), 'minecraft:polished_deepslate')

B = 'minecraft:'
# the dark ground. Podzol under a snow cover, a state nothing else in the map uses: the resource pack draws it as night earth. (Mud looks
# alike, but a body sinks 2/16 into it: the floor would not be flat)
EARTH = 'podzol[snowy=true]'
# the reeds: flower_amount, and facing per look for the two sets (a fight cuts only the first)
REED = {'tall': 1, 'mid': 2, 'low': 3, 'cut': 4}
REED_FACING = {'moon': ('north', 'west'), 'crimson': ('south', 'east'), 'dark': ('south', 'east')}
LEAF_DIST = {'moon': 6, 'crimson': 7, 'dark': 7}        # cherry_leaves distance (persistent): lilac / crimson
# the hedge: the lowest cell of the barrier ring. Full blocks for the player, drawn as tall reeds by the resource pack
HEDGE = {'moon': 'waxed_oxidized_copper_grate', 'crimson': 'waxed_weathered_copper_grate', 'dark': 'waxed_weathered_copper_grate'}


def _p(n):
    return B + n


def reed(kind, look='moon'):
    """the block of one reed cell: tall and mid of the first set, low and cut of the second"""
    k = 0 if kind in ('tall', 'mid') else 1
    return _p(f'pink_petals[facing={REED_FACING[look][k]},flower_amount={REED[kind]}]')


# ---------------------------------------------------------------------------------------------------------------
# deterministic helpers

def _mix(*ints):
    h = 0x9E3779B1
    for v in ints:
        h = (h ^ (v & 0xffffffff)) * 0x85EBCA77 & 0xffffffff
        h ^= h >> 13
    h = h * 0xC2B2AE3D & 0xffffffff
    return (h ^ (h >> 16)) / 0xffffffff


def _vnoise(x, z, scale, seed):
    fx, fz = x / scale, z / scale
    ix, iz = math.floor(fx), math.floor(fz)
    tx, tz = fx - ix, fz - iz
    tx, tz = tx * tx * (3 - 2 * tx), tz * tz * (3 - 2 * tz)
    a, b = _mix(ix, iz, seed), _mix(ix + 1, iz, seed)
    c, d = _mix(ix, iz + 1, seed), _mix(ix + 1, iz + 1, seed)
    return (a * (1 - tx) + b * tx) * (1 - tz) + (c * (1 - tx) + d * tx) * tz


def _fbm(x, z, scale, seed):
    return 0.6 * _vnoise(x, z, scale, seed) + 0.4 * _vnoise(x, z, scale / 2.3, seed + 17)


def _d(x, z):
    return math.hypot(x + 0.5 - CX, z + 0.5 - CZ)


def _bearing(x, z):
    """compass bearing of a cell centre: 0 north (-z), 90 east (+x), 180 south (+z)"""
    return math.degrees(math.atan2(x + 0.5 - CX, -(z + 0.5 - CZ))) % 360


def _angdiff(a, b):
    return (a - b + 180) % 360 - 180


def _smooth(e0, e1, v):
    t = max(0.0, min(1.0, (v - e0) / (e1 - e0)))
    return t * t * (3 - 2 * t)


def _in_box(x, y, z):
    return BOX['x0'] <= x <= BOX['x1'] and BOX['y0'] <= y <= BOX['y1'] and BOX['z0'] <= z <= BOX['z1']


def polar_point(d, bearing, y=201.0):
    """absolute (x, y, z) of the point d blocks from the centre on a compass bearing"""
    a = math.radians(bearing)
    return (round(CX + d * math.sin(a), 3), y, round(CZ - d * math.cos(a), 3))


def polar_cell(d, bearing):
    x, _, z = polar_point(d, bearing)
    return math.floor(x), math.floor(z)


def yaw_to(src, dst):
    """Minecraft yaw from src (x, _, z) toward dst"""
    return round(math.degrees(math.atan2(-(dst[0] - src[0]), dst[2] - src[2])) % 360, 2)


# ---------------------------------------------------------------------------------------------------------------
# blocks

def hedge(look='moon'):
    return _p(f'{HEDGE[look]}[waterlogged=false]')


def _leaves(kind):
    return _p(f'{kind}_leaves[distance=1,persistent=true,waterlogged=false]')


def cherry_leaves(look='moon'):
    return _p(f'cherry_leaves[distance={LEAF_DIST[look]},persistent=true,waterlogged=false]')


def _stairs(kind, facing, half):
    return _p(f'{kind}_stairs[facing={facing},half={half},shape=straight,waterlogged=false]')


def _slab(kind, half='bottom'):
    return _p(f'{kind}_slab[type={half},waterlogged=false]')


def _wall(kind):
    return _p(f'{kind}_wall[east=none,north=none,south=none,up=true,waterlogged=false,west=none]')


def _bars(ew):
    return _p(f'iron_bars[east={"true" if ew else "false"},north={"false" if ew else "true"},'
              f'south={"false" if ew else "true"},waterlogged=false,west={"true" if ew else "false"}]')


def _pole(leaves='none', look='moon'):
    """a thin black pole (tools/build_field_rp.py); leaves small / large: with bamboo leaves, teal in the moon's light, dark red in the red night"""
    return _p(f'bamboo[age={0 if look == "moon" or leaves == "none" else 1},leaves={leaves},stage=1]')


WATER = _p('water')
BARRIER = _p('barrier')
FIRE = _p('verdant_froglight[axis=y]')          # drawn as a paper lantern by the resource pack (nothing else in the map uses the block)
LOG_Y = {k: _p(f'{k}_log[axis=y]') for k in ('spruce', 'cherry', 'dark_oak')}

# block classes: free cells (no collision, no fluid), what a sight line passes, blocks that are not full
_PLANT = {'pink_petals', 'short_dry_grass', 'tall_dry_grass', 'firefly_bush', 'short_grass', 'fern', 'bush', 'tall_grass', 'large_fern',
          'leaf_litter', 'wildflowers'}
_FREE = {'air', 'light'} | _PLANT
_SEE = _FREE | {'barrier', 'bamboo'}
_THIN = ('_wall', '_stairs', '_slab', 'iron_bars', '_grate', '_carpet', 'lily_pad', 'big_dripleaf', 'bamboo')
_DAMP = ('_leaves', 'water')


def _bid(b):
    return b.split('[', 1)[0][len(B):]


def _opaque(b):
    """a full, solid, opaque block"""
    if b is None:
        return False
    n = _bid(b)
    return not (n in _FREE or n == 'barrier' or n.endswith(_THIN) or n.endswith(_DAMP))


# ---------------------------------------------------------------------------------------------------------------
# the field: ground, path, reeds, pond

def _walk_cells():
    return [(x, z) for z in range(CZ - 26, CZ + 26) for x in range(CX - 26, CX + 26) if _d(x, z) <= WALK]


def _ring_cells():
    return [(x, z) for z in range(CZ - 28, CZ + 28) for x in range(CX - 28, CX + 28) if WALK < _d(x, z) <= BARRIER_R]


def _earth(x, z):
    """the dark ground: night earth, in patches with soul soil, muddy roots and a little tuff"""
    t = _mix(x, z, 204)
    if _vnoise(x, z, 5.0, 221) < 0.46 or t > 0.24:
        return EARTH
    return 'soul_soil' if t > 0.12 else 'muddy_mangrove_roots' if t > 0.03 else 'tuff'


def path_x(z):
    """x of the middle of the flagstone path at z: the line start -> seat -> moon"""
    return 880.5 + (33.5 - z) * 8.5 / 67.5


def on_path(x, z):
    w = 1.35 + 0.9 * (_vnoise(0, z, 5.0, 221) - 0.5)
    return abs(x + 0.5 - path_x(z + 0.5) + 1.4 * (_vnoise(3, z, 5.0, 221) - 0.5)) < w


def _flag(x, z):
    """a stone of the path, or the earth between two"""
    if _mix(x, z, 206) >= 0.62:
        return _earth(x, z)
    v = _mix(x, z, 207)
    return 'deepslate_tiles' if v < 0.30 else 'cobbled_deepslate' if v < 0.65 else 'tuff_bricks'


def _reed_value(x, z):
    """0..1: how thick the reeds stand (clumps of 3 b in patches of 8 b)"""
    return (0.62 * _vnoise(x, z, 3.3, 203) + 0.23 * _vnoise(x, z, 8.0, 205) + 0.15 * _vnoise(x, z, 1.7, 209)
            + 0.10 * (_mix(x, z, 211) - 0.5))


def _reed_walk(x, z):
    """the reed of a walk or ring cell: 'mid', toward the edge 'tall'; in the clearings 'low', 'cut' or none"""
    d = _d(x, z)
    if on_path(x, z):
        return 'cut' if _mix(x, z, 215) < 0.18 else None
    if math.hypot(x + 0.5 - SEAT_POS[0], z + 0.5 - SEAT_POS[2]) <= SEAT_CLEAR:
        return 'cut'
    v = _reed_value(x, z)
    lo = 0.40 - 0.10 * min(1.0, max(0.0, (d - 3.0) / 10.0))
    if v < lo - 0.06:
        return None if _mix(x, z, 216) < 0.12 else 'cut'
    if v < lo:
        return 'cut'
    if v < lo + 0.05:
        return 'low'
    return 'tall' if d > 22.0 and _mix(x, z, 217) < (d - 21.0) / 5.0 else 'mid'


def _reed_outer(x, z, top):
    """True: tall reeds on an outer cell whose ground is `top` (thick at the ring, none from 5 b up the slopes)"""
    hi = top - FLOOR_Y
    p = (0.90, 0.90, 0.45, 0.45, 0.12)[hi] if 0 <= hi <= 4 else 0.0
    if _d(x, z) > 43.0:
        p *= 0.6
    return _mix(x, z, 218) < p * (0.55 + 0.9 * _reed_value(x, z))


# the pond (north): bearings within +-60 of north, from the barrier ring out to an irregular shore
POND_HALF = 60.0


def _pond_env(br):
    return _smooth(POND_HALF, POND_HALF - 16.0, abs(_angdiff(br, 0.0)))


def pond_outer(br):
    """the pond's outer shore radius on a bearing (27.9 at its ends .. ~37)"""
    e = _pond_env(br)
    return 27.9 + e * (6.6 + 2.6 * _vnoise(br / 9.0, 0.0, 1.0, 41))


ISLET_C = polar_point(31.0, 44.0)                 # the rock islet of the third lantern
ISLET_R = 2.4
LANTERN_CELL = (math.floor(ISLET_C[0]), math.floor(ISLET_C[2]))
# the slabs and the stair between them: the middle x, the row of the slabs, the feet's distance from the middle and the lean
SLAB_X, SLAB_Z, SLAB_OUT = F.SLAB['x'], -29.2, F.SLAB['foot']
STAIR_X, STAIR_Z = (885, 891), (-26, -34)         # the steps: one block up every two, from the south to the north
FOOT_LANTERNS = ((881, -24), (895, -24))          # the stone lanterns at the feet of the slabs


def _islet(x, z):
    return math.hypot(x + 0.5 - ISLET_C[0], z + 0.5 - ISLET_C[2]) <= ISLET_R


def _causeway(x, z):
    """the path across the pond, 3 b wide"""
    return -27 <= z <= -18 and abs(x - math.floor(path_x(z + 0.5))) <= 1


def _terrace(x, z):
    """the stone ground under the slabs, the stair and the lanterns at their feet"""
    e = ((x + 0.5 - SLAB_X) / 11.0) ** 2 + ((z + 0.5 - (SLAB_Z + 0.5)) / 6.8) ** 2
    return e + 0.35 * (_vnoise(x, z, 2.6, 225) - 0.5) < 1.0


def _pond_kind(x, z):
    """'rim' / 'water' / 'islet' / 'stone' (the causeway, the terrace of the slabs) / None (not pond) for a cell outside the
    barrier ring"""
    d, br = _d(x, z), _bearing(x, z)
    if d <= BARRIER_R or abs(_angdiff(br, 0.0)) >= POND_HALF:
        return None
    if _terrace(x, z):
        return 'stone'
    ro = pond_outer(br)
    if d > ro:
        return None
    if _causeway(x, z):
        return 'stone'
    if _islet(x, z):
        return 'islet'
    if d <= 27.9 or d > ro - 0.6:
        return 'rim'
    return 'water'


def ground_top(x, z):
    """the ground top y of a cell outside the ring (the pond: 200, its water level), None past FIELD_R (the wild
    terrain's)"""
    d, br = _d(x, z), _bearing(x, z)
    if d > FIELD_R + 0.5:
        return None
    if _pond_kind(x, z):
        return FLOOR_Y
    rise = 0.0
    north = abs(_angdiff(br, 0.0)) < POND_HALF + 8
    if north:
        ro = pond_outer(br)
        bank = _smooth(ro, ro + 3.0, d) * (1.2 + 1.6 * _fbm(x, z, 5.0, 43))
        rise = max(rise, bank)
    rise += 4.5 * _smooth(39.5, 46.0, d) * (0.7 + 0.6 * _fbm(x, z, 7.0, 47))
    rise += 0.6 * _smooth(30.0, 36.0, d) * (_fbm(x, z, 4.0, 49) - 0.3)
    return FLOOR_Y + max(0, int(math.floor(rise + 0.15)))


def _outer_top_block(x, z, top):
    """the top block of the outer field (sides / south / beyond) or the bank"""
    d, br = _d(x, z), _bearing(x, z)
    if abs(_angdiff(br, 0.0)) < POND_HALF + 8 and top > FLOOR_Y:
        v = _fbm(x, z, 3.0, 53)
        return EARTH if v > 0.42 else 'deepslate' if v > 0.25 else 'cobbled_deepslate'
    return _earth(x, z)


# ---------------------------------------------------------------------------------------------------------------
# small builders

def _put(g, x, y, z, b, force=False):
    if not _in_box(x, y, z):
        return
    if force or (x, y, z) not in g:
        g[(x, y, z)] = b


WALL_GAP = (879, 881)            # x of the 3-b gap at the arrival (south)
WALL_LANTERNS = (75, 105, 135, 165, 195, 225, 255, 285)


def _wall_sector(br):
    return abs(_angdiff(br, 0.0)) >= POND_HALF


def _walls(g):
    """the dry-stone walls (1-2 b, moss carpet on most tops) and the small lanterns every 30 deg"""
    lantern_cells = {}
    for b in WALL_LANTERNS:
        best = None
        for z in range(CZ - 30, CZ + 30):
            for x in range(CX - 30, CX + 30):
                d = _d(x, z)
                if WALL_R[0] < d <= WALL_R[1]:
                    k = (abs(d - 27.7) + 0.05 * abs(_angdiff(_bearing(x, z), b)) * d * math.pi / 180, x, z)
                    if abs(_angdiff(_bearing(x, z), b)) < 3.0 and (best is None or k < best):
                        best = k
        lantern_cells[(best[1], best[2])] = b
    for z in range(CZ - 30, CZ + 30):
        for x in range(CX - 30, CX + 30):
            d, br = _d(x, z), _bearing(x, z)
            if not (WALL_R[0] < d <= WALL_R[1]) or not _wall_sector(br):
                continue
            if z > CZ and WALL_GAP[0] <= x <= WALL_GAP[1]:
                continue
            if (x, z) in lantern_cells:
                g[(x, 201, z)] = _p('polished_blackstone_bricks')
                g[(x, 202, z)] = FIRE
                g[(x, 203, z)] = _slab('deepslate_tile')
                continue
            h = 2 if _vnoise(x, z, 3.0, 61) > 0.52 else 1
            for y in range(201, 201 + h):
                v = _mix(x, y, z, 63)
                g[(x, y, z)] = _p('cobbled_deepslate' if v < 0.45 else 'deepslate' if v < 0.78 else 'blackstone')
            if _mix(x, z, 65) < 0.45:
                g[(x, 201 + h, z)] = _p('moss_carpet')
    return lantern_cells


def _stone_lantern(g, lx, lz, y=201):
    """a stone lantern (6 b) standing at y: petal base, post, upturned cup, firebox with four windows, roof, bud finial"""
    out = {'n': (0, -1), 's': (0, 1), 'e': (1, 0), 'w': (-1, 0)}
    names = {'n': 'north', 's': 'south', 'e': 'east', 'w': 'west'}
    inward = {'n': 'south', 's': 'north', 'e': 'west', 'w': 'east'}
    for k, (dx, dz) in out.items():
        g[(lx + dx, y, lz + dz)] = _stairs('polished_blackstone_brick', names[k], 'top')           # drooping petals
        g[(lx + dx, y + 2, lz + dz)] = _stairs('polished_blackstone_brick', names[k], 'bottom')    # the upturned cup
        g[(lx + dx, y + 3, lz + dz)] = _bars(k in ('n', 's'))                                      # the windows
        g[(lx + dx, y + 4, lz + dz)] = _stairs('deepslate_tile', inward[k], 'bottom')              # the roof
    for dx, dz in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
        g[(lx + dx, y, lz + dz)] = _p('polished_blackstone')
        g[(lx + dx, y + 3, lz + dz)] = _wall('blackstone')
        g[(lx + dx, y + 4, lz + dz)] = _slab('deepslate_tile')
    g[(lx, y, lz)] = _p('chiseled_polished_blackstone')
    g[(lx, y + 1, lz)] = _wall('blackstone')
    g[(lx, y + 2, lz)] = _p('polished_blackstone')
    g[(lx, y + 3, lz)] = FIRE
    g[(lx, y + 4, lz)] = _p('deepslate_tiles')
    g[(lx, y + 5, lz)] = _wall('blackstone')


def slab_cells():
    """{cell: block} of the rough rock the two slabs rise from (the slabs themselves are props: tools/field_cards.py)"""
    out = {}
    rock = ('blackstone', 'blackstone', 'polished_blackstone', 'deepslate')
    for s in (-1, 1):
        for y in range(FLOOR_Y, 203):
            t = max(0.0, (y - 200) / 3)
            cx, hw, hd = SLAB_X + s * SLAB_OUT, 2.9 - 0.9 * t, 1.9 - 0.6 * t
            for x in range(math.floor(cx - hw) - 1, math.ceil(cx + hw) + 2):
                for z in range(-32, -26):
                    e = 0.5 * (_mix(x, z, 227) - 0.5) * (1 - t)
                    if abs(x + 0.5 - cx) < hw + e and abs(z + 0.5 - SLAB_Z) < hd + e:
                        out[(x, y, z)] = _p(rock[int(_mix(x * 3 + y, z * 5 - y, 229) * 4)])
    return out


def _slabs(g):
    """the slabs, the stair between them and the lanterns at their feet"""
    g.update(slab_cells())
    south, north = STAIR_Z
    for i, z in enumerate(range(south, north - 1, -1)):
        top = 201 + i // 2
        for x in range(STAIR_X[0], STAIR_X[1] + 1):
            if (x, 201, z) in g and _bid(g[(x, 201, z)]) in ('blackstone', 'polished_blackstone', 'deepslate'):
                continue                                     # a slab's foot
            for y in range(FLOOR_Y, top):
                g[(x, y, z)] = _p('cobbled_deepslate')
            worn = _mix(x, z, 231) < 0.12
            g[(x, top, z)] = _slab('cobbled_deepslate' if worn else 'deepslate_brick') if i % 2 == 0 else _p('cobbled_deepslate' if worn else 'deepslate_bricks')
    for lx, lz in FOOT_LANTERNS:
        _stone_lantern(g, lx, lz)


# the old pine: rooted on a boulder at 322 deg / r 38, the trunk leaning in steps toward the moon over the water
PINE_BASE = polar_point(38.0, 322.0)
PINE_AIM = polar_point(33.0, 345.0)
PINE_H = 13                      # trunk cells above the boulder (y 203..215)


def _pine_dir():
    ux, uz = PINE_AIM[0] - PINE_BASE[0], PINE_AIM[2] - PINE_BASE[2]
    n = math.hypot(ux, uz)
    return ux / n, uz / n


def pine_trunk():
    """[(x, y, z)] trunk cells (connected) from the boulder top up"""
    ux, uz = _pine_dir()
    cells = []
    prev = None
    for t in range(PINE_H):
        s = 0.85 * t * (0.6 + 0.4 * t / PINE_H)
        c = (math.floor(PINE_BASE[0] + ux * s), 203 + t, math.floor(PINE_BASE[2] + uz * s))
        if prev and (c[0], c[2]) != (prev[0], prev[2]):
            cells.append((c[0], prev[1], c[2]))         # a horizontal step at the old height: the trunk stays connected
        cells.append(c)
        prev = c
    return cells


def _pine(g):
    bx, bz = math.floor(PINE_BASE[0]), math.floor(PINE_BASE[2])
    for dz in range(-3, 4):
        for dx in range(-3, 4):
            r = math.hypot(dx, dz)
            for y in range(201, 203):
                lim = 2.6 if y == 201 else 1.8
                if r <= lim and _mix(bx + dx, y, bz + dz, 71) > 0.08:
                    v = _mix(bx + dx, y, bz + dz, 73)
                    _put(g, bx + dx, y, bz + dz, _p('deepslate' if v < 0.5 else 'cobbled_deepslate' if v < 0.8 else 'tuff'),
                         force=True)
    trunk = pine_trunk()
    for i, (x, y, z) in enumerate(trunk):
        nxt = trunk[i + 1] if i + 1 < len(trunk) else None
        axis = 'y'
        if nxt and nxt[1] == y:
            axis = 'x' if nxt[0] != x else 'z'
        g[(x, y, z)] = _p(f'spruce_log[axis={axis}]')
    ux, uz = _pine_dir()
    tx, ty, tz = trunk[-1]
    # (centre along the lean from the trunk top / a side, y, half length along u, half width, kind)
    crowns = ((3.5, 0.0, 215, 6.0, 3.6), (3.0, 0.0, 214, 4.2, 2.6), (1.5, -2.4, 211, 3.4, 2.2), (-2.0, 1.5, 209, 2.6, 1.8))
    for along, side, y, hl, hw in crowns:
        cx, cz = tx + 0.5 + ux * along - uz * side, tz + 0.5 + uz * along + ux * side
        for dz in range(-8, 9):
            for dx in range(-8, 9):
                px, pz = math.floor(cx) + dx, math.floor(cz) + dz
                rx, rz = px + 0.5 - cx, pz + 0.5 - cz
                a, w = rx * ux + rz * uz, -rx * uz + rz * ux
                e = (a / hl) ** 2 + (w / hw) ** 2
                if e <= 1.0 and _mix(px, y, pz, 75) > 0.06 + 0.3 * e:
                    _put(g, px, y, pz, _leaves('spruce' if _mix(px, y, pz, 77) < 0.6 else 'dark_oak'))
                    if e < 0.45 and _mix(px, y + 1, pz, 79) < 0.55:
                        _put(g, px, y + 1, pz, _leaves('spruce'))
        # a branch from the trunk to the crown centre
        for k in range(1, 8):
            f = k / 8
            bxp = math.floor(tx + 0.5 + (cx - tx - 0.5) * f)
            bzp = math.floor(tz + 0.5 + (cz - tz - 0.5) * f)
            if (bxp, y - 1, bzp) not in g and y - 1 > 203:
                _put(g, bxp, y - 1, bzp, _p('spruce_log[axis=x]' if abs(ux) > abs(uz) else 'spruce_log[axis=z]'))


# (bearing, r, height of the trunk, size of the crown): six round the field, two beside the slabs
CHERRIES = ((70.0, 34.0, 5, 1.15), (110.0, 33.0, 4, 1.0), (135.0, 31.5, 5, 1.0), (225.0, 31.5, 5, 1.0), (250.0, 33.0, 4, 1.1), (290.0, 35.0, 5, 1.1),
            (346.0, 37.0, 5, 1.35), (37.5, 38.5, 5, 1.35))


def _cherry(g, tops, b, r, h, size):
    x0, z0 = polar_cell(r, b)
    base = tops.get((x0, z0), FLOOR_Y) + 1
    for y in range(base, base + h):
        g[(x0, y, z0)] = LOG_Y['cherry']
    # one short branch leaning outward
    bx, bz = (1 if _mix(x0, z0, 81) < 0.5 else -1), (1 if _mix(x0, z0, 83) < 0.5 else -1)
    g[(x0 + bx, base + h - 1, z0)] = _p('cherry_log[axis=x]')
    g[(x0 + bx, base + h, z0 + bz)] = LOG_Y['cherry']
    top = base + h
    cx, cz = x0 + 0.5 + 0.6 * bx, z0 + 0.5 + 0.5 * bz
    for y in range(top - 1, top + 4 + (size > 1.2)):
        rad = size * ((2.5, 3.6, 3.8, 3.3, 2.1) if size <= 1.2 else (2.3, 3.5, 4.0, 3.8, 3.0, 1.8))[y - (top - 1)]
        for dz in range(-7, 8):
            for dx in range(-7, 8):
                px, pz = x0 + dx, z0 + dz
                # (a wavy edge: a crown of clouds, not a disc)
                dd = math.hypot(px + 0.5 - cx, pz + 0.5 - cz) * (0.88 + 0.30 * _vnoise(px, pz + 7 * y, 2.6, 89))
                if dd <= rad and _mix(px, y, pz, 85) > 0.07 + 0.25 * (dd / rad) ** 3 and _d(px, pz) > BARRIER_R + 1.0:
                    if (px, y, pz) not in g and _in_box(px, y, pz):
                        g[(px, y, pz)] = ('crown',)
    # a few hanging tips below the crown
    for dz in range(-5, 6):
        for dx in range(-5, 6):
            px, pz = x0 + dx, z0 + dz
            dd = math.hypot(px + 0.5 - cx, pz + 0.5 - cz)
            if 2.0 < dd <= 3.4 * size and _mix(px, pz, 87) < 0.22 and (px, top - 2, pz) not in g and _d(px, pz) > BARRIER_R + 1.0:
                g[(px, top - 2, pz)] = ('crown',)


GROVES = ((88.0, 101.0, 30.5, 37.0), (121.0, 132.0, 30.0, 36.0), (228.0, 241.0, 30.5, 37.0), (262.0, 279.0, 30.0, 36.5))
POLE_R = (28.6, 41.0)
POLES = 120                      # loose poles of the fence round the field (the groves have more)
MOON_CLEAR = (9.0, 8.0)          # no pole within 8 deg of the bearing of the moon and the stair
MOON_LANE = (879, 898, -10)      # nor in x 879..898 north of z -10: the slabs, the stair and the moon stay free from every side of the field


def _poles(g, tops):
    """the thin black poles: four groves, and a loose fence between the field and the wood. Near the slabs and in the groves
    some carry bamboo leaves on their upper third"""
    def grow(x, z, h, leafy):
        top = tops.get((x, z), FLOOR_Y if _pond_kind(x, z) in ('rim', 'stone') else None)
        if top is None:
            return False
        col = [(x, y, z) for y in range(top + 1, top + 1 + h)]
        if any(c in g for c in col[:h - 3]) or not isinstance(g.get((x, top, z)), str) or not _opaque(g[(x, top, z)]):
            return False
        for i, c in enumerate(col):
            if c in g:
                break
            left = h - 1 - i
            leaves = 'none' if not leafy or left > h // 3 or (left > 2 and _mix(*c, 97) < 0.45) else 'large' if left <= 2 else 'small'
            g[c] = _pole() if leaves == 'none' else ('pole', leaves)
        return True
    for b0, b1, r0, r1 in GROVES:
        for z in range(BOX['z0'], BOX['z1'] + 1):
            for x in range(BOX['x0'], BOX['x1'] + 1):
                if r0 <= _d(x, z) <= r1 and b0 <= _bearing(x, z) <= b1 and _mix(x, z, 91) < 0.30:
                    grow(x, z, 7 + int(_mix(x, z, 93) * 8), _mix(x, z, 95) < 0.35)
    spots = []
    for z in range(BOX['z0'], BOX['z1'] + 1):
        for x in range(BOX['x0'], BOX['x1'] + 1):
            br = _bearing(x, z)
            if POLE_R[0] < _d(x, z) <= POLE_R[1] and abs(_angdiff(br, MOON_CLEAR[0])) > MOON_CLEAR[1] and not (z > CZ and 873 <= x <= 888) \
                    and not (z < MOON_LANE[2] and MOON_LANE[0] <= x <= MOON_LANE[1]):
                spots.append((_mix(x, z, 233) + 0.8 * _vnoise(x, z, 4.0, 235), x, z))
    n = 0
    stand = []
    for _k, x, z in sorted(spots):
        if n >= POLES:
            break
        if any(abs(x - a) + abs(z - b) < 2 for a, b in stand):
            continue
        near = abs(_angdiff(_bearing(x, z), MOON_CLEAR[0]))
        if grow(x, z, 9 + int(_mix(x, z, 237) * 9), near < 34.0 and _mix(x, z, 239) < 0.6 or _mix(x, z, 239) < 0.12):
            n += 1
            stand.append((x, z))
    return n


# the pagodas on the slopes: the middle, the floor, the size (half width, half depth) of the lower storey
PAGODAS = ((852, -28, 212, 5, 4), (913, -29, 206, 5, 4))


def _roof(g, cx, cz, hx, hz, y, steps):
    """a hipped roof with a slow curve and raised corners; hx, hz = the half size of its eaves"""
    prof = ((0, 'b'), (0, 't'), (1, 's'), (2, 's'), (3, 's'), (4, 's'))
    for k in range(steps):
        dy, kind = prof[k]
        ax, az = hx - k, hz - k
        if ax < 0 or az < 0:
            break
        for x in range(cx - ax, cx + ax + 1):
            for z in range(cz - az, cz + az + 1):
                ex, ez = abs(x - cx) == ax, abs(z - cz) == az
                if not (ex or ez):
                    continue
                if kind == 's' and not (ex and ez):
                    f = ('west' if x > cx else 'east') if ex else ('north' if z > cz else 'south')
                    b = _stairs('deepslate_tile', f, 'bottom')
                else:
                    b = _slab('deepslate_tile', 'top' if kind == 't' else 'bottom') if kind != 's' else _p('deepslate_tiles')
                _put(g, x, y + dy, z, b, force=True)
                if kind != 'b':
                    _put(g, x, y + dy - 1, z, _p('dark_oak_planks'), force=(kind == 's'))
    for sx in (-1, 1):                                       # the raised corners
        for sz in (-1, 1):
            _put(g, cx + sx * hx, y, cz + sz * hz, _slab('deepslate_tile', 'top'), force=True)
            _put(g, cx + sx * (hx + 1), y + 1, cz + sz * (hz + 1), _slab('deepslate_tile'), force=True)
            _put(g, cx + sx * hx, y + 1, cz + sz * hz, _slab('deepslate_tile'), force=True)


def _storey(g, cx, cz, hx, hz, y, h):
    for x in range(cx - hx, cx + hx + 1):
        for z in range(cz - hz, cz + hz + 1):
            ex, ez = abs(x - cx) == hx, abs(z - cz) == hz
            for yy in range(y, y + h):
                if ex and ez or (ez and (x - cx) % 3 == 0 and ex is False and hx > 3 and (x - cx) != 0):
                    b = LOG_Y['dark_oak']
                elif ex or ez:
                    b = _p('spruce_planks' if yy == y else 'dark_oak_planks')
                    if yy > y and yy < y + h - 1 and (x - cx + z - cz) % 3 == 1:
                        b = _p('black_stained_glass')
                else:
                    b = _p('dark_oak_planks') if yy in (y, y + h - 1) else 'minecraft:air'
                _put(g, x, yy, z, b, force=True)


def pagoda_cells(cx, cz, y, hx, hz):
    """a dark two-storeyed pagoda whose floor is y (the block under it y - 1)"""
    g = {}
    for x in range(cx - hx - 2, cx + hx + 3):
        for z in range(cz - hz - 2, cz + hz + 3):
            g[(x, y - 1, z)] = _p('deepslate_bricks' if _mix(x, z, 241) < 0.7 else 'cobbled_deepslate')
    _storey(g, cx, cz, hx, hz, y, 4)
    _roof(g, cx, cz, hx + 4, hz + 4, y + 4, 5)
    _storey(g, cx, cz, hx - 2, hz - 1, y + 7, 3)
    _roof(g, cx, cz, hx + 1, hz + 2, y + 10, 6)
    for x in range(cx - max(0, hx - 4) - 1, cx + max(0, hx - 4) + 2):   # the ridge
        g[(x, y + 14, cz)] = _p('deepslate_tiles')
        g[(x, y + 15, cz)] = _slab('deepslate_tile')
    for s in (-1, 1):
        x = cx + s * (max(0, hx - 4) + 2)
        g[(x, y + 14, cz)] = _p('polished_blackstone')
        g[(x, y + 15, cz)] = _p('polished_blackstone')
        g[(x, y + 16, cz)] = _wall('polished_blackstone')
    for s in (-1, 1):                                        # two lamps under the eaves toward the field
        g[(cx + s * (hx - 1), y + 3, cz + hz + 2)] = _p('lantern[hanging=true,waterlogged=false]')
    return {c: b for c, b in g.items() if b != 'minecraft:air' and _in_box(*c)}


def pagoda_cap(x, z):
    """(the highest ground y a pagoda leaves at this column, its middle) or None: its own site level, the slope before it
    kept below its floor, the slope behind it rising again"""
    for cx, cz, y, hx, hz in PAGODAS:
        dx, dz = max(0, abs(x - cx) - hx - 2), max(0, abs(z - cz) - hz - 2)
        q = max(dx, dz)
        if q > 9:
            continue
        front = _d(x, z) < _d(cx, cz) - 3.0
        cap = y - 1 + (0 if q == 0 else -1 if front else math.floor(0.9 * q))
        return cap, (cx, cz)
    return None


# ---------------------------------------------------------------------------------------------------------------
# the layout

_CACHE = {}
BAND_Y = W.BAND_Y                # the barrier band over the field beside the approach corridor (= the valley's)


def own(x, z):
    """True: a column of the theme's own field (the walk, the ring, the pond, the walls, the groves: the open bowl
    inside W.arena_r); False: the wild terrain of tools/field_terrain.py (the hill ring, the approach corridor),
    built here exactly as the valley generator builds it outside the box"""
    if _d(x, z) <= BARRIER_R:
        return True
    return W.f_arena(x + 0.5, z + 0.5) <= 0.0 and not W.walkable(x, z)


def _wild():
    """({cell: block} of the wild columns of the box (W.blocks_in, the same code as the valley pieces) with the flat
    world's layers under them, {cell: block} of the wild trees' cells over the own field (crowns leaning in),
    {(x, z): top y} of the wild columns)"""
    x0, z0, x1, z1 = BOX['x0'], BOX['z0'], BOX['x1'], BOX['z1']
    cells = W.blocks_in(x0, z0, x1, z1, skip=own)
    tops = {}
    for z in range(z0, z1 + 1):
        for x in range(x0, x1 + 1):
            if own(x, z):
                continue
            tops[(x, z)] = W.top_y(x, z)
            for y in range(GROUND_Y0, FLOOR_Y):
                cells.setdefault((x, y, z), _p('dirt') if y >= FLOOR_Y - 3 else _p('stone'))
    lean = {}
    for _key, f in W.features_near(x0, z0, x1, z1):
        for c, (b, _pri) in W.build_feature(f).items():
            if _in_box(*c) and own(c[0], c[2]) and _d(c[0], c[2]) > BARRIER_R + 1.5:
                lean.setdefault(c, b)
    return cells, lean, tops


SEAT_CLEAR = 1.8                 # only cut reeds within this of the seat point (the seat rock prop stands there)
LOTUS_TARGETS = ((316.0, 29.6), (330.0, 31.4), (343.0, 29.3), (356.0, 31.8), (2.0, 29.2), (24.0, 29.2), (31.0, 31.6), (337.0, 34.0))
# the hill ring at night: the wild surface blocks and what they turn into
NIGHT = {'stone': 'deepslate', 'andesite': 'deepslate', 'tuff': 'deepslate', 'cobblestone': 'cobbled_deepslate', 'mossy_cobblestone': 'cobbled_deepslate',
         'mossy_stone_bricks': 'cobbled_deepslate', 'gravel': 'tuff', 'dirt': EARTH, 'coarse_dirt': EARTH, 'rooted_dirt': EARTH, 'podzol': EARTH,
         'grass_block': EARTH, 'moss_block': EARTH, 'mycelium': EARTH, 'pale_moss_block': EARTH}


def _night(x, z):
    """True: this wild column wears the night blocks: all near the field, in patches farther out, none at the box edge"""
    e = min(x - BOX['x0'], BOX['x1'] - x, z - BOX['z0'], BOX['z1'] - z)
    p = (1.15 - _smooth(44.0, 60.0, _d(x, z))) * _smooth(0.0, 9.0, e)
    return 0.55 * W.fbm(x, z, 5.0, 711) + 0.45 * _mix(x, z, 713) < p


def _site(g, tops):
    """the ground of the pagodas: the slopes are cut down to pagoda_cap and what stood on them goes; {(x, z): top}"""
    cut = {}
    for z in range(BOX['z0'], BOX['z1'] + 1):
        for x in range(BOX['x0'], BOX['x1'] + 1):
            cap = pagoda_cap(x, z)
            if cap and tops.get((x, z), FLOOR_Y) > cap[0] and _d(x, z) > 37.0:
                cut[(x, z)] = cap[0]
    # a tree or a rock whose foot stands on ground that goes: all of it
    for _key, f in W.features_near(BOX['x0'], BOX['z0'], BOX['x1'], BOX['z1']):
        if (math.floor(f[1]), math.floor(f[2])) not in cut and not any(math.hypot(f[1] - q[0], f[2] - q[1]) < 11 for q in PAGODAS):
            continue
        for c, (b, _pri) in W.build_feature(f).items():
            v = g.get(c)
            if v == b or v == ('crown',):
                del g[c]
    for (x, z), top in cut.items():
        for y in range(top + 1, BOX['y1'] + 1):
            g.pop((x, y, z), None)
        for y in range(top - 2, top + 1):
            g[(x, y, z)] = _p(EARTH if y == top or _mix(x, z, 243) < 0.5 else 'deepslate')
    return cut


def _base():
    """({cell: block or a look marker}, {(x, z): ground top y} of every box column): the own field (the walk, the ring,
    the pond, the slabs, the walls, the groves) composed with the wild terrain round it; markers ('reed', kind) / ('crown',),
    resolved per look by _resolve"""
    g = {}
    tops = {}
    walk = _walk_cells()
    ring = _ring_cells()
    # ground columns
    for z in range(BOX['z0'], BOX['z1'] + 1):
        for x in range(BOX['x0'], BOX['x1'] + 1):
            d = _d(x, z)
            if not own(x, z):
                continue
            if d <= BARRIER_R:
                for y in range(GROUND_Y0, FLOOR_Y):
                    g[(x, y, z)] = _p('dirt') if y >= FLOOR_Y - 2 else _p('stone')
                g[(x, FLOOR_Y, z)] = _p(_flag(x, z) if on_path(x, z) else _earth(x, z))
                continue
            pk = _pond_kind(x, z)
            if pk:
                for y in range(GROUND_Y0, FLOOR_Y - 1):
                    g[(x, y, z)] = _p('clay') if y >= FLOOR_Y - 3 else _p('stone')
                if pk == 'water':
                    g[(x, FLOOR_Y - 1, z)] = _p(EARTH)
                    g[(x, FLOOR_Y, z)] = WATER
                elif pk == 'rim':
                    g[(x, FLOOR_Y - 1, z)] = _p(EARTH)
                    g[(x, FLOOR_Y, z)] = _p(EARTH if _mix(x, z, 121) < 0.7 else 'muddy_mangrove_roots')
                else:
                    g[(x, FLOOR_Y - 1, z)] = _p('deepslate')
                    v = _mix(x, z, 123)
                    g[(x, FLOOR_Y, z)] = _p('cobbled_deepslate' if v < 0.45 else 'deepslate' if v < 0.75 else 'deepslate_tiles' if pk == 'stone' else EARTH)
                continue
            top = ground_top(x, z)
            if top is None:
                continue
            tops[(x, z)] = top
            for y in range(GROUND_Y0, top):
                g[(x, y, z)] = _p('dirt') if y >= top - 2 else _p('stone')
            g[(x, top, z)] = _p(_outer_top_block(x, z, top))
    g[SENTINEL[0]] = SENTINEL[1]
    # water: every water cell has water / solid horizontal neighbours (no flow)
    changed = True
    while changed:
        changed = False
        for (x, y, z), b in list(g.items()):
            if b != WATER:
                continue
            for q in ((x + 1, y, z), (x - 1, y, z), (x, y, z + 1), (x, y, z - 1)):
                nb = g.get(q)
                if nb is None or _bid(nb) in _FREE:
                    g[(x, y, z)] = _p(EARTH)
                    changed = True
                    break
    # the north: the slabs and their stair, the islet lantern, the pine; walls and lanterns; trees, poles
    _slabs(g)
    _stone_lantern(g, *LANTERN_CELL)
    _pine(g)
    _walls(g)
    for b, r, h, size in CHERRIES:
        _cherry(g, tops, b, r, h, size)
    # boulders on the far bank (1-2 b)
    for (x, z), top in tops.items():
        if abs(_angdiff(_bearing(x, z), 0.0)) < POND_HALF and pond_outer(_bearing(x, z)) + 0.5 < _d(x, z) < 41.0:
            v = _vnoise(x, z, 2.2, 133)
            if v > 0.72 and (x, top + 1, z) not in g:
                for y in range(top + 1, top + 2 + (v > 0.82)):
                    g[(x, y, z)] = _p('deepslate' if _mix(x, y, z, 135) < 0.55 else 'cobbled_deepslate')
    # lily pads and dripleaf leaves on the pond, away from the lotus points
    lotus = lotus_cells()
    assert all(g.get((x + dx, FLOOR_Y, z + dz)) == WATER for x, z in lotus for dx in (-1, 0, 1) for dz in (-1, 0, 1))
    keep = {(x + dx, z + dz) for x, z in lotus for dx in (-1, 0, 1) for dz in (-1, 0, 1)}
    for (x, y, z), b in list(g.items()):
        if b != WATER or (x, z) in keep:
            continue
        v = _mix(x, z, 139)
        if v < 0.09 and (x, y + 1, z) not in g:
            g[(x, y + 1, z)] = _p('lily_pad')
        elif v > 0.95:
            f = ('north', 'east', 'south', 'west')[int(_mix(x, z, 141) * 4) % 4]
            g[(x, y, z)] = _p(f'big_dripleaf[facing={f},tilt=none,waterlogged=true]')
    # the wild terrain round the field: its columns as the valley has them (without its hidden floor lights); a design cell (a
    # crown, the pine) over a wild column only above its ground and never in place of a wild trunk / rock; the wild crowns
    # leaning over the field
    wild, lean, wtops = _wild()
    wild = {c: b for c, b in wild.items() if _bid(b) != 'light'}
    for c, b in wild.items():
        v = g.get(c)
        if v is not None and c[1] > wtops[(c[0], c[2])] and not _opaque(b):
            continue
        g[c] = b
    for c, b in lean.items():
        if c not in g and c[1] > tops.get((c[0], c[2]), FLOOR_Y):
            g[c] = b
    # the wild cherries: every crown cell in the box takes part in the looks (their cells outside the box: outer_leaves())
    for c, b in list(g.items()):
        if isinstance(b, str) and _bid(b) == 'cherry_leaves':
            g[c] = ('crown',)
    alltops = dict(wtops)
    alltops.update(tops)
    for q, top in _site(g, alltops).items():
        alltops[q] = top
        if q in tops:
            tops[q] = top
    for cx, cz, y, hx, hz in PAGODAS:
        g.update(pagoda_cells(cx, cz, y, hx, hz))
    # night on the hills: dark stone and night earth, no green plants on them; on the way in only the bright green goes (moss, grass)
    for (x, z), top in alltops.items():
        if own(x, z) or not _night(x, z):
            continue
        if W.walkable(x, z):
            v, over = g.get((x, top, z)), g.get((x, top + 1, z))
            if isinstance(v, str) and _bid(v) in ('moss_block', 'grass_block'):
                g[(x, top, z)] = _p('podzol')
            if isinstance(over, str) and _bid(over) == 'moss_carpet':
                del g[(x, top + 1, z)]
            continue
        for y in range(FLOOR_Y + 1, BOX['y1'] + 1):
            v = g.get((x, y, z))
            if isinstance(v, str) and _bid(v) in NIGHT:
                g[(x, y, z)] = _p(NIGHT[_bid(v)])
            elif isinstance(v, str) and y > top and _bid(v) in _PLANT | {'moss_carpet', 'pale_moss_carpet'}:
                del g[(x, y, z)]
    _poles(g, {q: h for q, h in alltops.items() if q in tops or h <= FLOOR_Y + 4})
    # the field beside the corridor: barrier from its ground up to BAND_Y (the corridor's own band, the field side)
    for (x, z), top in tops.items():
        if _d(x, z) <= BARRIER_R or not any(W.walkable(x + dx, z + dz) for dx in (-1, 0, 1) for dz in (-1, 0, 1)):
            continue
        for y in range(top + 1, BAND_Y + 1):
            v = g.get((x, y, z))
            if v is None or isinstance(v, str) and _bid(v) in _FREE:
                g[(x, y, z)] = BARRIER
    # the barrier ring
    for (x, z) in ring:
        for y in range(BARRIER_Y[0], BARRIER_Y[1] + 1):
            g[(x, y, z)] = BARRIER
    # the reeds: the walk, the ring (its lowest barrier is a hedge of reeds, solid like the barrier), the shore, the field outside
    for (x, z) in walk:
        k = _reed_walk(x, z)
        if k:
            g[(x, CY, z)] = ('reed', k)
    for (x, z) in ring:
        if not on_path(x, z) and not (z > CZ and WALL_GAP[0] <= x <= WALL_GAP[1]):
            g[(x, CY, z)] = ('hedge',)
    for z in range(BOX['z0'], BOX['z1'] + 1):
        for x in range(BOX['x0'], BOX['x1'] + 1):
            if _d(x, z) <= BARRIER_R or W.walkable(x, z):
                continue
            top = alltops.get((x, z), FLOOR_Y if _pond_kind(x, z) in ('rim', 'islet') else None)
            c = (x, (top or 0) + 1, z)
            if top is None or c in g or not _in_box(*c) or not isinstance(g.get((x, top, z)), str):
                continue
            if _bid(g[(x, top, z)]) in REED_SOIL and _reed_outer(x, z, top):
                g[c] = ('reed', 'tall')
    # a grass / mycelium block under a cover that blocks light fully turns to dirt at a random tick: it is dirt from the start
    for (x, y, z), v in list(g.items()):
        if isinstance(v, str) and _bid(v) in ('grass_block', 'mycelium') and _smothers(_resolve_one(g.get((x, y + 1, z)), 'moon')):
            g[(x, y, z)] = _p('dirt')
    return g, alltops


# what reeds stand on (data/minecraft/tags/block/supports_vegetation.json adds the stones to the vanilla soils)
REED_SOIL = (EARTH, 'soul_soil', 'muddy_mangrove_roots', 'coarse_dirt', 'tuff', 'dirt', 'podzol', 'grass_block', 'moss_block', 'mycelium',
             'rooted_dirt', 'pale_moss_block', 'deepslate_tiles', 'cobbled_deepslate', 'tuff_bricks')


def _resolve_one(v, look):
    """the block of one base value in `look` (None stays None)"""
    if v is None or not isinstance(v, tuple):
        return v
    return _resolve({(0, 0, 0): v}, look)[(0, 0, 0)]


def _smothers(b):
    """the cover kills a grass / mycelium block below it at a random tick: it blocks light fully, or it holds full water"""
    if b is None:
        return False
    return _opaque(b) or _bid(b) == 'water' or 'waterlogged=true' in b


def lotus_cells():
    """the 8 lotus cells: for each target (bearing, r) the nearest pond water cell whose 3 x 3 neighbourhood is water
    (no lily pad or leaf is put there)"""
    out = []
    for b, r in LOTUS_TARGETS:
        tx, _, tz = polar_point(r, b)
        best = None
        for z in range(math.floor(tz) - 4, math.floor(tz) + 5):
            for x in range(math.floor(tx) - 4, math.floor(tx) + 5):
                if all(_pond_kind(x + dx, z + dz) == 'water' for dx in (-1, 0, 1) for dz in (-1, 0, 1)) \
                        and (x, z) not in out:
                    k = (math.hypot(x + 0.5 - tx, z + 0.5 - tz), x, z)
                    if best is None or k < best:
                        best = k
        assert best, f'no water for the lotus at {b}/{r}'
        out.append((best[1], best[2]))
    return out


def _resolve(base, look):
    out = {}
    for c, v in base.items():
        if not isinstance(v, tuple):
            out[c] = v
        elif v[0] == 'reed':
            out[c] = reed(v[1], look)
        elif v[0] == 'crown':
            out[c] = cherry_leaves(look)
        elif v[0] == 'hedge':
            out[c] = hedge(look)
        elif v[0] == 'pole':
            out[c] = _pole(v[1], look)
        else:
            raise ValueError(v)
    return out


def _build():
    if 'all' not in _CACHE:
        base, tops = _base()
        _CACHE['all'] = ({lk: _resolve(base, lk) for lk in LOOKS}, base, tops)
    return _CACHE['all']


def arena_layout(look=None):
    """{(x, y, z): block} of every non-air block of the box in `look` (None = 'moon')."""
    look = look or LOOKS[0]
    assert look in LOOKS, look
    return dict(_build()[0][look])


def base_markers():
    """{cell: marker tuple} of the look-variant cells (renders, tests)"""
    return {c: v for c, v in _build()[1].items() if isinstance(v, tuple)}


SLICE_ONE = 19                   # the build slices: single layers y 190..208 (the ground, the dense hill feet), then pairs


def slices():
    """40 build slices (the engine's maximum): single layers of the whole box from y 190 to 208 (the solid ground and the
    dense lower hills: 9 409 cells each), then 2-layer slabs y 209..250 (the upper hills, the crowns, the slabs); disjoint,
    covering the box, each <= 32 768 blocks. One slice a tick keeps a build tick near the valley's (map.md)."""
    out = []
    y = BOX['y0']
    while y <= BOX['y1']:
        y1 = y if y < BOX['y0'] + SLICE_ONE else min(BOX['y1'], y + 1)
        out.append(((BOX['x0'], y, BOX['z0']), (BOX['x1'], y1, BOX['z1'])))
        y = y1 + 1
    return out


# ---------------------------------------------------------------------------------------------------------------
# looks

def look_cells():
    """{cell: {look: block or None}} of every cell some look changes (the union of the differences)"""
    lays = {lk: arena_layout(lk) for lk in LOOKS}
    cells = set()
    for a in LOOKS:
        for b in LOOKS:
            if a < b:
                cells |= {c for c in set(lays[a]) | set(lays[b]) if lays[a].get(c) != lays[b].get(c)}
    return {c: {lk: lays[lk].get(c) for lk in LOOKS} for c in sorted(cells)}


OUT = 12                         # the trees whose crowns cross the box edge or stand just outside it reach this far out


def outer_leaves():
    """[(x0, y0, z0, x1, y1, z1)] boxes round the crowns of the wild cherries that lie (partly) outside the box, within OUT of
    it: the valley builds them (distance=1), after_build(), the look jobs and rlk:field/approach/crowns dress them like the trees
    inside"""
    return sorted(tuple(min(c[k] for c in cs) for k in range(3)) + tuple(max(c[k] for c in cs) for k in range(3)) for cs in _outer_crowns())


def outer_leaf():
    """one leaf of a crown outside the box: while it is as the valley built it (distance=1), the crowns are not dressed yet"""
    cs = min(_outer_crowns(), key=lambda c: min(c))
    mid = [sum(c[k] for c in cs) / len(cs) for k in range(3)]
    return min(cs, key=lambda c: (sum((c[k] - mid[k]) ** 2 for k in range(3)), c))


def _outer_crowns():
    out = []
    for _key, f in W.features_near(BOX['x0'] - OUT, BOX['z0'] - OUT, BOX['x1'] + OUT, BOX['z1'] + OUT):
        if f[0] != 'cherry':
            continue
        cs = [c for c, (b, _pri) in W.build_feature(f).items() if _bid(b) == 'cherry_leaves' and not _in_box(*c)]
        if not cs or not (BOX['x0'] - OUT <= f[1] <= BOX['x1'] + OUT and BOX['z0'] - OUT <= f[2] <= BOX['z1'] + OUT):
            continue
        out.append(cs)
    return out


def _boxes(cells, step=8, gap=3):
    """boxes of at most MAX_FILL blocks that cover the cells: columns of step x step b, merged along x"""
    tiles = {}
    for x, y, z in cells:
        k = (x // step, z // step)
        lo, hi = tiles.get(k, (y, y))
        tiles[k] = (min(lo, y), max(hi, y))
    out = []
    for (tx, tz) in sorted(tiles, key=lambda k: (k[1], k[0])):
        lo, hi = tiles[(tx, tz)]
        b = [tx * step, lo, tz * step, tx * step + step - 1, hi, tz * step + step - 1]
        p = out[-1] if out else None
        if p and p[2] == b[2] and p[3] + 1 == b[0] and abs(p[1] - lo) <= gap and abs(p[4] - hi) <= gap:
            q = [p[0], min(p[1], lo), p[2], b[3], max(p[4], hi), p[5]]
            if (q[3] - q[0] + 1) * (q[4] - q[1] + 1) * (q[5] - q[2] + 1) <= MAX_FILL:
                out[-1] = q
                continue
        out.append(b)
    return [tuple(max(v, BOX[k]) if i < 3 else min(v, BOX[k]) for i, (v, k) in enumerate(zip(b, ('x0', 'y0', 'z0', 'x1', 'y1', 'z1')))) for b in out]


def _swap(boxes, old, new):
    return [f'fill {x0} {y0} {z0} {x1} {y1} {z1} {new} replace {old} strict' for x0, y0, z0, x1, y1, z1 in boxes]


def _reed_boxes():
    """the reeds of the box in boxes of at most MAX_FILL blocks: z bands over the full height they stand on"""
    cs = [c for c, v in base_markers().items() if v[0] == 'reed']
    x0, x1 = min(c[0] for c in cs), max(c[0] for c in cs)
    y0, y1 = min(c[1] for c in cs), max(c[1] for c in cs)
    z0, z1 = min(c[2] for c in cs), max(c[2] for c in cs)
    rows = MAX_FILL // ((x1 - x0 + 1) * (y1 - y0 + 1))
    return [(x0, y0, z, x1, y1, min(z + rows - 1, z1)) for z in range(z0, z1 + 1, rows)]


def look_lines(look):
    """[[cmd]]: the job that turns any built look into `look`, one slice a tick: 0 the cards and the reeds of the first set (cut
    and pressed ones are knee-high again), 1 the short reeds of the second set, every cherry crown and the leaves of the poles"""
    assert look in LOOKS, look
    a, b = REED_FACING[look]
    oa, ob = REED_FACING['crimson' if look == 'moon' else 'moon']

    def r(facing, n):
        return f'{B}pink_petals[facing={facing},flower_amount={n}]'
    rb = _reed_boxes()
    first = [f'function rlk:field/cards/look/{"moon" if look == "moon" else "red"}']
    for n, to in ((1, 1), (2, 2), (3, 2), (4, 2)):
        first += _swap(rb, r(oa, n), r(a, to))
    for n in (3, 4):
        first += _swap(rb, r(a, n), r(a, 2))
    e = math.ceil(BARRIER_R)
    first += _swap([(CX - e, CY, CZ - e, CX + e - 1, CY, CZ + e - 1)], _p(HEDGE['crimson' if look == 'moon' else 'moon']), hedge(look))
    second = []
    for n in (3, 4):
        second += _swap(rb, r(ob, n), r(b, n))
    crowns = [c for c, v in base_markers().items() if v[0] == 'crown']
    old, new = (f'{B}cherry_leaves[distance={LEAF_DIST[k]}]' for k in ('crimson' if look == 'moon' else 'moon', look))
    second += _swap(_boxes(crowns), old, cherry_leaves(look))
    second += _swap(outer_leaves(), f'{B}cherry_leaves', cherry_leaves(look))
    other = 'crimson' if look == 'moon' else 'moon'
    for lv in ('small', 'large'):
        second += _swap(_boxes([c for c, v in base_markers().items() if v == ('pole', lv)]), _pole(lv, other), _pole(lv, look))
    return [first, second]


def after_build():
    """commands at the end of the last build slice (the look moon): the crowns outside the box put on the look, the cards of the
    sky stand. (Far from the player the chunks outside the box are not loaded: rlk:field/approach/ensure dresses the crowns later.)"""
    return _swap(outer_leaves(), f'{B}cherry_leaves', cherry_leaves('moon')) + ['function rlk:field/cards/spawn_moon']


def props(look=None):
    """No arena display props (the lotus flowers and the seat rock are kit props the module spawns at DECO)."""
    look = look or LOOKS[0]
    assert look in LOOKS, look
    return []


# ---------------------------------------------------------------------------------------------------------------
# named points (absolute world coordinates) and the decor prop points (api.deco())

# the decor prop points (api.deco(): S3 spawns the kit props there): the 8 lotus flowers on the pond water (the cell centre at the
# water surface y 200.9), the seat rock at api.SEAT_POS
DECO = {'lotus': tuple((x + 0.5, CY - 0.1, z + 0.5) for x, z in lotus_cells()),
        'seat_rock': SEAT_POS}

POINTS = {
    'centre': (float(CX), float(CY), float(CZ), 0.0),
    'spawn': (float(CX), float(CY), float(CZ), 0.0),            # the boss anchor (yaw 0 faces south, the arrival)
    'start': (START['x'], START['y'], START['z'], START['yaw']),
    'moon': (MOON_POS[0], MOON_POS[1], MOON_POS[2], 0.0),       # the middle of the moon card (it faces south)
    'seat': (SEAT_POS[0], SEAT_POS[1], SEAT_POS[2], yaw_to(SEAT_POS, MOON_POS)),
    'lantern': (LANTERN_CELL[0] + 0.5, 201.0, LANTERN_CELL[1] + 0.5, 0.0),
    'pine': (PINE_BASE[0], 203.0, PINE_BASE[2], 0.0),
}


def render_hints():
    return {'top': {'centre': (CX, CZ), 'r': 48}, 'eye': START, 'boss': (CX, CY, CZ), 'moon': MOON_POS}
