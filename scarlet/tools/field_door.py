"""The gate to 라이덴's 일심정토 on the last stretch of the path and the ground round it (rlk:field/door/**; tools/build_field.py calls functions(out, version)).
Built over the finished map (worlds of older builds get it too). State: #dr field (0 or nothing: the vortex turns in the gate; 1: gone, the way north is open).

  functions      ensure (once a second while he is near: builds, mends, follows the state), open (the vortex goes), reset (it turns again), kill (rlk:uninstall)
  scores field   #drS the lot of the ground that is written (none: not building), #drT the tick of the opening (none: it does not run), #drP how long the opening has
                 waited for the place to be read, #drLd checks with the place read, #drN / #drV things that stand there, #drL how long the story has been over
                 (5: taken note of), #drH the hum, #drM the moon is shown, #drZ the z for which it hangs right
  tags           rlk_dc everything; _x the vortex and its image; _s its light in the air; _l what the vortex lights; _h the mist; _m the moon over the road; _w wisps of the opening
"""
import math
import zlib
from pathlib import Path

import field_nbt as N
import field_terrain as T

GX, GZ = 890.5, 102.5                           # the middle of the gate's threshold
BOX = (862, 78, 919, 124)                       # x0 z0 x1 z1: every column that may change lies in it
FLOOR = 200                                     # the floor's blocks (feet at 201)
WET = 'blue_stained_glass'                      # the water, which one walks on: a clear skin at y 200.889 that lets half of what lies under it through, the feet at 201. The game's own water
                                                # lets only three tenths through, too little for a mirror. This map has no other glass of this kind; its look: tools/field_door_rp.py
WATERLINE = .889                                # how high the water stands in its block
DEEP = 188                                      # the hollow under the water reaches down to here: the image of the gate hangs in it
HOLLOW = 'dark_prismarine'                      # its walls: they show through the water and give it its colour. This map has no other block of this kind; its look
                                                # here is one plain blue without light or shade (tools/field_door_rp.py), so that nobody sees a pit under the water
RIM = 'prismarine_bricks'                       # the blocks of the shore, of which none other stands here either: rock above the water, below it their side goes over into that blue
LEAF = 'mangrove_leaves[distance=6,persistent=true,waterlogged=false]'      # night-blue (tools/field_door_rp.py)
FADE = 7                                        # in how many steps the light of the vortex leaves the gate: as many further sheets has its model (tools/field_door_rp.py)


# the models of tools/field_door_rp.py: name -> (the middle of the model over the point it stands on (x, y, z), how many blocks it spans). A display of it has the scale span / 3
BOULDERS = {'rock_a': (361, (1.7, 1.5, 1.2), 5), 'rock_b': (373, (1.0, .9, .8), 4), 'rock_c': (383, (2.3, 1.9, 1.6), 6)}      # (seed, half of it along x, its height, half of it along z, blocks)
MODEL = {'road_a': ((0, 0, 0), 16), 'road_b': ((0, 0, 0), 16), 'torii': ((0, 5.6, 0), 16.8), 'torii_m': ((0, -5.6, 0), 16.8), 'stones': ((0, 0, 8), 16), 'hokora': ((0, .75, 0), 3.0), 'petals': ((0, 0, 0), 6.0),
         'flowers_a': ((0, -.28, 0), 4.2), 'flowers_b': ((0, -.28, 0), 4.2), 'shrub_a': ((0, .75, 0), 2.2), 'shrub_b': ((0, .75, 0), 2.2), **{k: ((0, .75, 0), 3.0) for k in ('candle_a', 'candle_b', 'candle_c')},
         **{k: ((0, s[1] * .35, 0), 3.2 * max(s[0], s[2], s[1] * .8)) for k, (_r, s, _n) in BOULDERS.items()}}
# what stands there: (model, x, height above the ground of its column (None = y 201 itself; the image in the water: its own), z, how large, which way it looks)
THINGS = (
    ('torii', GX, None, GZ, 1, 0), ('torii_m', GX, -.222, GZ, 1, 0), ('stones', GX, None, GZ, 1, 0),
    ('candle_a', 883.55, 0, 103.75, 1.0, 0), ('candle_b', 882.55, 0, 102.6, 1.05, 60), ('candle_c', 880.4, 0, 105.45, 1.0, 200), ('candle_b', 878.6, 0, 109.3, 1.0, 100),
    ('candle_a', 897.6, 0, 104.0, 1.05, 130), ('candle_c', 898.55, 0, 102.5, 1.0, 20), ('candle_b', 900.5, 0, 105.5, 1.0, 250),
    ('hokora', 881.7, 0, 104.4, 1.3, 24), ('hokora', 877.8, 0, 107.4, 1.45, 48), ('hokora', 900.6, 0, 104.4, 1.3, -28),
    ('shrub_a', 888.0, None, 103.75, .9, 0), ('shrub_b', 893.35, None, 103.9, .8, 40), ('shrub_b', 885.2, None, 104.0, 1.0, 120), ('shrub_a', 896.0, None, 104.1, .95, 200),
    ('rock_a', 882.6, None, 115.0, 1.0, 25), ('rock_c', 899.6, None, 114.2, 1.0, 160), ('rock_b', 884.7, None, 106.0, .7, 70), ('rock_b', 896.5, None, 105.9, .75, 10), ('rock_a', 901.2, None, 109.6, .9, 100),
    ('rock_b', 880.0, None, 111.6, 1.0, 140), ('rock_b', 895.4, None, 117.6, .9, 200), ('rock_b', 884.9, None, 117.2, .7, 30),
    ('rock_b', 886.5, None, 99.0, .75, 50), ('rock_a', 895.2, None, 97.6, .6, 20),
    ('flowers_a', 884.6, None, 109.4, 1, 0), ('flowers_b', 886.3, None, 107.2, 1, 40), ('flowers_a', 896.8, None, 109.2, 1, 90), ('flowers_b', 898.8, None, 107.4, 1, 10), ('flowers_b', 883.2, None, 112.4, 1, 200),
    ('flowers_a', 897.2, None, 112.9, .95, 180), ('flowers_b', 886.0, None, 115.2, .9, 300),
    ('road_a', 888.5, None, 93.0, 1, 0), ('road_b', 878.5, None, 77.0, 1, 0),
    ('petals', 890.6, None, 112.2, 1, 0), ('petals', 888.6, None, 118.6, 1.1, 80), ('petals', 890.2, None, 105.4, .8, 160))
LEVEL = ('candle_a', 'candle_b', 'candle_c', 'hokora')        # they need an even top under them, and no leaves before them
# mist that lies low: (x, y of its middle, z, which way it looks (its yaw), how large): along the shore on both sides of the hollow, the last two on the road behind the gate. Where
# such a card lies before the water, the game leaves the water out: it stands so near to the rock that nobody sees it there
MIST = ((882.6, 202.55, 105.3, -18, .75), (898.6, 202.4, 105.6, 18, .7), (880.2, 202.4, 109.6, -62, .6), (900.4, 202.4, 109.8, 62, .6), (889.2, 202.0, 97.0, 0, .8), (885.6, 202.0, 86.0, -20, 1.0))


# ---------------------------------------------------------------------------------------------------------------
# shapes

def curve(ks, v):
    """smooth curve through ((v, value), ...)"""
    if v <= ks[0][0]:
        return ks[0][1]
    for (a, p), (b, q) in zip(ks, ks[1:]):
        if v <= b:
            return p + (q - p) * T.smooth(0, 1, (v - a) / (b - a))
    return ks[-1][1]


def wob(x, z, scale, seed, amp):
    return (T.fbm(x, z, scale, seed) - .5) * 2 * amp


def shore(x, z):
    """blocks from the edge of the water, < 0 in it: a pool before the gate that reaches under it, ledges of rock left and right of the pillars"""
    dx, dz = x + .5 - GX, z + .5 - 109.8
    a, b = 11.6 if dx < 0 else 10.8, 8.6 if dz < 0 else 7.4
    e = 2.3 if dz > 0 else 1.55 if dx < 0 else 1.7
    r = (abs(dx / a) ** e + abs(dz / b) ** e) ** (1 / e)
    s = (r - 1) * 9.0 + wob(x, z, 4.6, 1201, 2.0) * T.smooth(4.0, 7.5, math.hypot(dx, dz + 7.3))
    return min(s, abs(dx) - 5.4) if dz < -3 else s                            # round the feet of the pillars it is always open


# low steps of rock beside the pillars and under the tree, where the lights stand: (x, z, half its width, half its depth, its top block)
LEDGES = ((881.4, 104.1, 3.1, 1.9, 201), (878.0, 107.4, 2.5, 2.7, 201), (882.9, 102.4, 1.5, .8, 202), (899.3, 104.3, 2.8, 1.8, 201), (902.2, 107.0, 1.8, 2.3, 201), (898.1, 102.3, 1.6, .8, 202))


def ledge(x, z):
    """the top of the step at (x, z), or None"""
    tops = [y for i, (cx, cz, a, b, y) in enumerate(LEDGES) if ((x + .5 - cx) / a) ** 2 + ((z + .5 - cz) / b) ** 2 < 1 + .5 * (T.mix(x, z, 1239 + i) - .5)]
    return max(tops) if tops else None


def wet(x, z):
    return z >= 102 and shore(x, z) < 0 and not ledge(x, z)


# the ridge that closes the hollow: how high it stands over x, from the high ground in the west to that in the east
CREST = ((863, 219.0), (868, 216.6), (872, 214.4), (876, 215.6), (879, 213.4), (882, 214.8), (884.6, 212.6), (886.6, 210.4),
         (894.0, 210.0), (896.2, 212.4), (899, 215.4), (902, 213.4), (906, 215.8), (910, 216.4), (915, 219.4))


def cleft(y):
    """half the width of the opening in it at the height y"""
    return 3.6 + .13 * max(0, y - 204)


def recess(x, y, z):
    """how much further back the rock stands in the pass behind the gate: each bed another way, the higher the more, so that there are shelves on which something grows"""
    s = 1 if x + .5 > GX else -1
    b = math.floor((y + 1.3 * s + wob(z, 7 * s, 5.0, 1261, 1.4)) / 2.7)
    return max(0, .34 * (y - 203) + 3.2 * (T.mix(b, s, 1263) - .45) + wob(z + 37 * b, 40 * s, 2.8, 1205, 1.6))


def rocky(x, y, z):
    """the ridge fills this cell: thick beds that stand out and back by turns, steep towards the pool, a slope behind"""
    if ledge(x, z) and y < 210:
        return False
    bed = (y + int(3 * T.vnoise(x, z, 9.0, 1207))) // 3
    zc = 99.3 + wob(x, 3, 6.0, 1203, 1.2) + .0040 * (x - GX) ** 2
    out = (T.mix(bed, 1209) - .5) * 1.5 + wob(x + 17 * bed, z, 5.0, 1211, 1.3)
    d = z + .5 - zc - out
    if y > curve(CREST, x + .5) + wob(x, z, 3.0, 1213, .8) - (max(0, d - 1.5) * 3.0 if d > 0 else max(0, -d - 1.2) * 1.7):
        return False
    if abs(x + .5 - GX) < cleft(y) + recess(x, y, z) * T.smooth(99, 96.5, z) + .30 * max(0, 99 - z):       # the pass: narrow close behind the pillars (nobody looks past them), wider further on
        return False
    if z >= 101 and abs(x - 890) < (9 if y >= 207 else 4 if z == 101 else 6 + (y > 203) * int(2.6 * T.vnoise(1.1 * y, 9 * (x > 890), 2.0, 1265))):
        return False                                                                # room for the gate itself: the rock reaches close behind the pillars, beside them it has no straight edge
    return True


def bank(x, z, base):
    """the top of a column beside the water: low ledges next to the gate and on the left, where the lights stand, then beds of rock that climb to
    the ground there was"""
    s = shore(x, z)
    if ledge(x, z):
        return ledge(x, z)
    flat = 3.4 * T.smooth(113.0, 108.5, z) + .8 if x < GX else 2.6 * T.smooth(107.0, 104.0, z) + .9
    h = 201.5 + wob(x, z, 2.4, 1223, .75) + max(0, s - flat) * (1.4 + 1.3 * T.vnoise(x, z, 4.0, 1219))
    return min(base, max(FLOOR + 1, math.floor(h)))


ROCKS = (('blackstone', .15), ('smooth_basalt', .43), ('tuff', .42))
CUT = {'blackstone': 'blackstone', 'smooth_basalt': 'cobbled_deepslate', 'tuff': 'tuff'}       # what their slabs and stairs are called


def rock(x, y, z):
    """beds of dark stone, each a few blocks thick; they rise a little to the east"""
    b = y + .10 * (x - GX) + wob(x, z, 12.0, 1215, 2.4)
    v = .62 * T.vnoise(b, 0, 2.7, 1217) + .38 * T.vnoise3(x, y, z, 4.0, 1225)
    return T._pick(ROCKS, min(.999, max(0, (v - .18) / .64)))


def ground():
    """({(x, z): top of the ground}, the cells {(x, y, z)} of the ridge above it, the walkable columns, the changed ones), all of the box"""
    x0, z0, x1, z1 = BOX
    top, body, floor = {}, set(), set()
    changed = set()
    for z in range(z0, z1 + 1):
        for x in range(x0, x1 + 1):
            base = T.top_y(x, z)
            up = [y for y in range(FLOOR + 1, 221) if rocky(x, y, z)] if 90 <= z <= 106 else []
            if wet(x, z) or T.walkable(x, z) and not (up and up[0] <= 207 and not wet(x, z) and z < 102):
                top[x, z] = FLOOR
                floor.add((x, z))
                if wet(x, z):
                    changed.add((x, z))
                    up = [y for y in up if y >= 208]
            else:
                s = shore(x, z)
                t = bank(x, z, base) if z >= 100 and s < 11 else base
                top[x, z] = t
                if t != base:
                    changed.add((x, z))
            up = [y for y in up if y > top[x, z]]
            if up:
                changed.add((x, z))
                body |= {(x, y, z) for y in up}
    return top, body, floor, changed


# an old tree that leans over the ledge on the left: the way of its stem and of its limbs (x, y, z), the clouds of its leaves (x, y, z, half its width, half its height)
WOOD = 'dark_oak_wood[axis=%s]'
STEMS = (((875, 202, 110), (876, 205, 109), (878, 208, 108), (879, 211, 108), (879, 213, 107)), ((878, 208, 108), (881, 210, 108), (883, 211, 109), (885, 211, 109)),
         ((876, 206, 109), (875, 209, 111), (876, 211, 113)), ((875, 202, 110), (877, 201, 111)), ((875, 202, 110), (874, 202, 108)))
CROWN = ((878.6, 213.6, 107.0, 3.6, 1.7), (882.2, 212.4, 108.8, 2.7, 1.3), (875.6, 212.4, 112.6, 3.0, 1.6), (885.6, 211.6, 109.4, 1.7, .9), (879.4, 211.6, 111.4, 2.0, 1.1))
STRANDS = ((884, 210, 109, 2), (886, 210, 110, 3), (882, 210, 110, 1), (880, 210, 111, 2), (877, 210, 113, 2), (886, 210, 108, 1), (883, 210, 107, 2))


def tree():
    """{(x, y, z): block} of it"""
    g = {}
    for way in STEMS:
        for (x0, y0, z0), (x1, y1, z1) in zip(way, way[1:]):
            n = max(abs(x1 - x0), abs(y1 - y0), abs(z1 - z0)) * 2
            for i in range(n + 1):
                c = tuple(round(a + (b - a) * i / n) for a, b in ((x0, x1), (y0, y1), (z0, z1)))
                g[c] = WOOD % ('y' if abs(y1 - y0) >= max(abs(x1 - x0), abs(z1 - z0)) else 'x' if abs(x1 - x0) >= abs(z1 - z0) else 'z')
    for cx, cy, cz, r, ry in CROWN:
        for y in range(math.floor(cy - ry), math.ceil(cy + ry) + 1):
            for z in range(math.floor(cz - r), math.ceil(cz + r) + 1):
                for x in range(math.floor(cx - r), math.ceil(cx + r) + 1):
                    e = ((x + .5 - cx) / r) ** 2 + ((y + .5 - cy) / ry) ** 2 + ((z + .5 - cz) / r) ** 2
                    if e < 1.1 and T.mix(x, y, z, 1237) > .10 + .30 * e * e:
                        g.setdefault((x, y, z), LEAF)
    for x, y, z, n in STRANDS:
        for k in range(n):
            g.setdefault((x, y - k, z), LEAF)
    return g


SOFT = {'moss_carpet', 'pink_petals', 'fern', 'short_grass', 'leaf_litter', 'large_fern', 'tall_grass', 'firefly_bush', 'pale_moss_carpet', 'mangrove_leaves', 'short_dry_grass', 'tall_dry_grass'}
GREEN = {'moss_block', 'grass_block', 'dirt', 'coarse_dirt', 'rooted_dirt', 'podzol', 'pale_moss_block', 'mycelium'}
SIDE = ((1, 0, 'east'), (-1, 0, 'west'), (0, 1, 'south'), (0, -1, 'north'))
BUSHES = ((880.5, 203.0, 103.2, 1.7, 1.2), (877.0, 203.2, 106.8, 1.9, 1.5), (876.4, 203.0, 111.4, 2.0, 1.5), (881.0, 202.0, 116.6, 1.5, 1.1), (900.4, 206.0, 103.4, 1.6, 1.2),
          (902.6, 203.4, 108.4, 1.8, 1.4), (901.8, 203.0, 113.2, 1.6, 1.2), (884.2, 213.4, 99.0, 2.0, 1.3), (896.4, 212.8, 98.6, 1.7, 1.2), (892.6, 211.0, 97.0, 1.3, .9))


REED = {'tall_dry_grass': 'pink_petals[facing=north,flower_amount=1]', 'short_dry_grass': 'pink_petals[facing=north,flower_amount=2]'}      # the arena's silver reeds
# the lanterns of the road behind the gate, in the order in which they light up: (x, y of the post, z). Three of them stand there already (tools/build_field.py posts())
LAMPS = ((895, 202, 94), (881, 202, 90), (892, 203, 86), (873, 203, 80), (867, 203, 72), (877, 203, 62))
POST, CAP = 'polished_blackstone_bricks', 'deepslate_tile_slab[type=bottom,waterlogged=false]'
LIT, DARK = 'verdant_froglight[axis=y]', 'purpur_block'         # the paper lantern, burning and not (the second drawn by tools/field_door_rp.py; no purpur block stands on this map)
CANDLE = 10                                     # the light a group of candles gives


def paved(z, s):
    """half the width of the flagged part of the road (blocks): it begins wide in the gate and thins out towards the arena"""
    return (1.7 + .8 * T.vnoise(s, 5.0, 6.0, 1241) + 1.1 * T.smooth(95, 101, z)) * T.smooth(66, 74, z)


def stood(x, z):
    """a rock that is a model stands in this column: nobody walks through it"""
    for name, px, _h, pz, k, yaw in THINGS:
        if name in BOULDERS:
            (a, _y, b), t = BOULDERS[name][1], math.radians(yaw)
            dx, dz = x + .5 - px, z + .5 - pz
            u, w = dx * math.cos(t) + dz * math.sin(t), -dx * math.sin(t) + dz * math.cos(t)
            if (u / (a * k * .95)) ** 2 + (w / (b * k * .95)) ** 2 < 1:
                return True
    return False


def blocks():
    """({(x, y, z): block or None (air)} of every cell that is written, the changed columns, the walkable ones, [the valley's features that go])"""
    top, body, floor, changed = ground()
    g = {}
    solid = lambda x, y, z: (x, y, z) in body or y <= (top[x, z] if (x, z) in top else T.top_y(x, z))
    high = {}
    for x, y, z in body:
        high[x, z] = max(high.get((x, z), 0), y)
    for x, z in changed:
        for y in range(FLOOR + 1, 224):
            g[x, y, z] = None
        if wet(x, z):
            g[x, FLOOR, z] = WET
            for y in range(DEEP + 1, FLOOR):
                g[x, y, z] = None
            g[x, DEEP, z] = HOLLOW
            for i, k, _f in SIDE:
                if not wet(x + i, z + k):
                    for y in range(DEEP + 1, FLOOR):
                        g[x + i, y, z + k] = HOLLOW
        elif (x, z) not in floor:
            g[x, FLOOR, z] = 'deepslate'
        for y in range(FLOOR + 1, max(top[x, z], high.get((x, z), 0)) + 1):
            if solid(x, y, z):
                g[x, y, z] = rock(x, y, z)
    even = {(math.floor(p[1]), math.floor(p[3])) for p in THINGS if p[0] in LEVEL}
    # what grows and what breaks the edges: on every top of the rock, by how far the ground falls or climbs beside it
    for x, y, z in [c for c, b in g.items() if b and c[1] > FLOOR and not solid(c[0], c[1] + 1, c[2]) and (c[0], c[2]) in changed]:
        if (x, z) in even and y < 205:
            continue
        near = shore(x, z)
        kind = CUT[g[x, y, z]]
        falls = [f for i, k, f in SIDE if not solid(x + i, y, z + k)]
        climbs = [f for i, k, f in SIDE if solid(x + i, y + 1, z + k)]
        v = T.mix(x, y, z, 1231)
        back = {'east': 'west', 'west': 'east', 'south': 'north', 'north': 'south'}
        if len(falls) == 1 and v < .42 and (x, y + 1, z) in g:
            g[x, y, z] = f'{kind}_stairs[facing={back[falls[0]]},half=bottom,shape=straight,waterlogged=false]'
            continue
        if climbs and len(falls) <= 2 and v < .5:
            g[x, y + 1, z] = f'{kind}_slab[type=bottom,waterlogged=false]'
            continue
        soil = T.fbm(x, z, 4.5, 1233) + .05 * min(4, max(0, near - 3)) - (.10 if falls else 0)
        if y > 208 and soil > .46 or near > 7 and soil > .5:
            b = T.surface_block(x, z, T.t_at(x, z), False, False)
            g[x, y, z] = 'podzol[snowy=true]' if falls and near < 9 or b in ('coarse_dirt', 'podzol', 'rooted_dirt') else b
            pl = T.plant_for(x, z, b, T.t_at(x, z), False)
            for dy, p in pl or ():
                name = p.split('[')[0].split(':')[1]
                g[x, y + dy, z] = REED.get(name, p)
    clear = [(p[1], p[3]) for p in THINGS if p[0] in LEVEL]
    for cx, cy, cz, r, ry in BUSHES:
        for y in range(math.floor(cy - ry), math.ceil(cy + ry) + 1):
            for z in range(math.floor(cz - r), math.ceil(cz + r) + 1):
                for x in range(math.floor(cx - r), math.ceil(cx + r) + 1):
                    e = ((x + .5 - cx) / r) ** 2 + ((y + .5 - cy) / ry) ** 2 + ((z + .5 - cz) / r) ** 2
                    if e < 1.15 and T.mix(x, y, z, 1235) > .25 * e and not solid(x, y, z) and (x, z) not in floor \
                            and not (y < 204 and any(abs(x + .5 - px) < 1.4 and z + .5 > pz - .9 for px, pz in clear)):
                        g[x, y, z] = LEAF
    for c, b in tree().items():
        if not solid(*c) and (b == LEAF or (c[0], c[2]) not in floor or c[1] > 208):
            g[c] = b
    # leaves that hang down the walls of the pass; none in the west close behind the gate: there the moon stands beside the pillar when the vortex has gone
    for z in range(94, 101):
        for s in (-1, 1):
            for y in range(210, 208 - int(5 * T.mix(z, s, 1253)), -1):
                x = next((x for x in range(math.floor(GX), math.floor(GX) + s * 9, s) if solid(x + s, y, z)), None)
                if x is not None and not solid(x, y, z):
                    g[x, y, z] = None if s < 0 and z > 98 else LEAF
    # round the pool and beside the road the earth is dark like the field's; the green of the valley comes back a few blocks away
    way = [(x, z) for x, z in floor if z < 102]
    for (x, y, z), b in T.blocks_in(*BOX).items():
        if y > FLOOR and (x, z) not in changed and b.split(':')[1].split('[')[0] in GREEN:
            far = min(math.hypot(x - a, z - c) for a, c in way) / T.smooth(BOX[1] - 1, BOX[1] + 5, z) if z < 100 else max(0, shore(x, z) - 1)
            if far < 3 + 5 * T.vnoise(x, z, 4.0, 1255):
                g[x, y, z] = 'podzol[snowy=true]'
    # the road behind the gate: slates, the reeds close beside it, its lanterns
    for z in range(64, 102):
        for x in range(860, 902):
            if (x, z) not in floor and not T.walkable(x, z) or (x, z) in changed and (x, z) not in floor or wet(x, z):
                continue
            pl = T.path_lat(x, z)
            lat = abs(pl[0]) - paved(z, pl[1]) if pl else 9
            if lat < .6:
                g[x, FLOOR, z] = 'podzol[snowy=true]'
                g[x, FLOOR + 1, z] = None
            elif z >= BOX[1]:
                p, v = .86 - .10 * max(0, lat - 1.5), T.mix(x, z, 1249)
                g[x, FLOOR, z] = 'podzol[snowy=true]' if T.fbm(x, z, 5.0, 1251) > .47 else 'mycelium'
                g[x, FLOOR + 1, z] = (REED['tall_dry_grass'] if v < .22 * p else REED['short_dry_grass']) if v < p else None
    for x, y, z in LAMPS:
        g[x, y, z], g[x, y + 1, z], g[x, y + 2, z] = POST, DARK, CAP
    for x, z in changed:
        for i, k, _f in SIDE if wet(x, z) else ():
            c = (x + i, FLOOR + 1, z + k)
            if not wet(x + i, z + k):
                g[x + i, FLOOR, z + k] = RIM
                if (x + i, z + k) in floor:                      # (what grew on it)
                    g[c] = None
    # nobody climbs out of the hollow: barrier over every column beside the floor up to the height of the valley's band, and where a rock stands in the water
    dry = lambda b: b is None or b.split('[')[0].split(':')[-1] in SOFT
    for z in range(BOX[1], BOX[3] + 1):
        for x in range(BOX[0], BOX[2] + 1):
            if (x, z) in floor:
                if stood(x, z):
                    for y in range(FLOOR + 1, T.BAND_Y + 1):
                        g[x, y, z] = 'barrier'
                continue
            by = [(x + i, z + k) for i in (-1, 0, 1) for k in (-1, 0, 1)]
            if not any(c in floor for c in by) or not any(c in changed for c in by):
                continue
            for y in range(FLOOR + 1, T.BAND_Y + 1):
                if (x, y, z) in g and dry(g[x, y, z]) or (x, y, z) not in g and y > T.top_y(x, z):
                    g[x, y, z] = 'barrier'
    # nor by a leap onto what hangs over the floor (as in field_terrain.blocks_in): barrier on it up to the same height
    full = lambda x, y, z: (g[x, y, z] or 'light').split('[')[0] not in SOFT - {'mangrove_leaves'} | {'light'} if (x, y, z) in g else y <= T.top_y(x, z)
    for x, z in floor:
        for y in range(FLOOR + 3, T.BAND_Y + 1):
            if full(x, y - 1, z) and not full(x, y, z) and not full(x, y + 1, z):
                for up in range(y, T.BAND_Y + 1):
                    if not full(x, up, z):
                        g[x, up, z] = 'barrier'
    # nor walks through the pillars
    for x in (GX - 4, GX + 4):
        for y in range(FLOOR + 1, 209):
            g[math.floor(x), y, math.floor(GZ)] = 'barrier'
    # the candles light the stone round them: a hidden light in the nearest free cell
    for name, px, _h, pz, _k, _yaw in THINGS:
        if name.startswith('candle'):
            x, y, z = math.floor(px), math.floor(stand(g, px, pz)), math.floor(pz)
            near = sorted((i * i + j * j + k * k, x + i, y + j, z + k) for i in (-1, 0, 1) for j in (0, 1, 2) for k in (-1, 0, 1) if g.get((x + i, y + j, z + k), 0) is None)
            assert near, (name, px, pz)
            g[near[0][1:]] = f'light[level={CANDLE},waterlogged=false]'
    # the trees and rocks of the valley that stood on changed ground go, with all that hangs on them
    gone = []
    for _key, f in T.features_near(BOX[0] - 8, BOX[1] - 8, BOX[2] + 8, BOX[3] + 8):
        goes = (f[1], f[2]) in changed
        if goes:
            gone.append(f)
        for c in T.build_feature(f):
            if goes:
                g.setdefault(c, None)
            elif c in g and g[c] is None:                        # the crown of a tree that stays
                del g[c]
    return g, changed, floor, gone


# ---------------------------------------------------------------------------------------------------------------
# functions

TAG, LOT = 'rlk_dc', 5000                       # the tag of everything that stands here; cells written in one tick
OUT = Path(__file__).resolve().parent.parent / 'data/rlk/structure/field'
VORTEX = (7.0, 7.8, 204.86, 102.26)             # its width and height, the height and the z of its middle: behind the middle of the pillars, nobody can look past it
MIRROR = 2 * (FLOOR + WATERLINE)                     # y + the y of its image in the water
HAZE = 0xe920                                   # the low mist in the font rlk:door; the next one is the mist without the vortex, the one after it the light of the vortex in the air
SPILL, VEIL = 235, 225                          # how strong that light and the mist are (text_opacity)
MISTY = ('#fbd8ff', '#fb90ff')                  # its colour byte says how bright it is: with the vortex, without it
TURNS, GONE = 'colors:[64254]', 50              # the vortex (rlk:op/gate, tools/build_story_surf.py): its colour while it turns; the ticks in which it goes after story/surf/gate_go
END = 96                                        # ticks of the opening
MOON, HIDE = (171.7, -9.6), 82                  # where the moon hangs over the road, seen from the gate (yaw, pitch); north of this z it is the arena's own
ARENA_MOON = (889.0, 218.0, -34.0)              # tools/field_cards.py MOON
PETAL = 'minecraft:tinted_leaves{color:[1.0,0.40,0.48,1.0]}'      # a red petal that falls
# the wisps that leave the vortex: (x, y of their start, the way they drift x, y, z, how large, the tick)
WISPS = ((888.6, 206.6, -2.6, 1.9, 1.6, .20, 8), (892.3, 203.4, 2.8, .5, 2.2, .26, 13), (889.2, 202.4, -2.2, -.3, 2.6, .30, 19), (891.6, 206.8, 2.0, 2.4, 1.2, .18, 24), (890.2, 204.2, -.8, 1.6, 2.0, .22, 30))


# ---------------------------------------------------------------------------------------------------------------
# the hour: the look `gate` (violet dusk) and the arena's `moon` on the clock of the timeline rlk:arena_sky. The clock follows his z (field_terrain.sky_clock); while the
# gate is shut it is that clock, once it is open the same hour one round of the moon later (OPEN), while it opens a short stretch of the round after that (OPENING)
LOOK = {'sky': '#2a1758', 'fog': '#463096', 'light': '#c292ff', 'strength': 1.0, 'ambient': '#2a2070', 'stars': .25}
AIRY = {'fog_start_distance': 6.0, 'fog_end_distance': 70.0, 'sky_fog_end_distance': 62.0}
ROUND = 192000                                  # one round of the moon
NIGHT_Z = (66, 164)                             # where it is night once the gate is open
OPENING = (2 * ROUND + T.sky_clock(114), 2 * ROUND + T.sky_clock(114) + 60)


def hours():
    """[(clock, look, alpha)] of the timeline's keys that belong to the gate, in order"""
    c = T.sky_clock
    shut = [(c(166), 'gate', 0), (c(150), 'gate', .35), (c(130), 'gate', .92), (c(120), 'gate', 1), (c(97), 'gate', 1), (c(NIGHT_Z[0]), 'moon', 1)]
    open_ = [(ROUND + c(NIGHT_Z[1] + 1), 'moon', 0), (ROUND + c(150), 'moon', .4), (ROUND + c(126), 'moon', 1), (ROUND + c(NIGHT_Z[0]), 'moon', 1), (ROUND + c(NIGHT_Z[0]) + 100, 'moon', 0)]
    a, b = OPENING
    return shut, open_, [(a - 150, 'gate', 0), (a - 50, 'gate', 1), (a, 'gate', 1), (b, 'moon', 1), (b + 50, 'moon', 1), (b + 150, 'moon', 0)]


def byte(a):
    """an opacity 0 .. 255 as text_opacity counts it: from 128 on it runs from -128"""
    a = round(a)
    return a if a < 128 else a - 256


def full(b):
    return b if ':' in b.split('[')[0] else 'minecraft:' + b


def num(v):
    s = f'{v:.3f}'.rstrip('0')
    return s + '0' if s.endswith('.') else s


def vec(v):
    return '[' + ','.join(f'{round(a, 5) + 0.0:g}f' for a in v) + ']'


def item(tags, model, x, y, z, yaw=0, move=(0, 0, 0), size=(1, 1, 1), look=None, far=1.6, warm=0):
    """a display of an item model that faces south at yaw 0 (the game turns every item display by half a turn: right_rotation takes that back)"""
    data = '' if look is None else f',"minecraft:custom_model_data":{{{look}}}'
    return (f'summon minecraft:item_display {num(x)} {num(y)} {num(z)} {{Tags:[{",".join(f"{chr(34)}{t}{chr(34)}" for t in tags)}],view_range:{far}f,brightness:{{sky:15,block:{warm}}},'
            f'Rotation:[{yaw}f,0f],item_display:"none",item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"rlk:{model}"{data}}}}},'
            f'transformation:{{translation:{vec(move)},left_rotation:[0f,0f,0f,1f],scale:{vec(size)},right_rotation:[0f,1f,0f,0f]}}}}')


def card(tags, font, code, x, y, z, colour, size, yaw=0, pitch=0, alpha=-2, bill='fixed', far=1.6, extra='', move=(0, 0, 0)):
    return (f'summon minecraft:text_display {num(x)} {num(y)} {num(z)} {{Tags:[{",".join(f"{chr(34)}{t}{chr(34)}" for t in tags)}],view_range:{far}f,billboard:"{bill}",text_opacity:{alpha}b,background:0,'
            f'shadow:0b,line_width:4000,Rotation:[{yaw}f,{pitch}f],text:{{text:"\\u{code:04x}",font:"{font}",color:"{colour}"}}{extra},'
            f'transformation:{{translation:{vec(move)},left_rotation:[0f,0f,0f,1f],scale:{vec(size)},right_rotation:[0f,0f,0f,1f]}}}}')


def hung(yaw, pitch, far):
    """the part of a transformation that hangs a card `far` blocks away in this direction, its face to the point it hangs from"""
    y, p = math.radians(yaw), math.radians(pitch)
    d = (-math.sin(y) * math.cos(p) * far, -math.sin(p) * far, math.cos(y) * math.cos(p) * far)
    a, b = (math.pi - y) / 2, -p / 2                             # about y, then about x
    return f'translation:{vec(d)},left_rotation:{vec((math.cos(a) * math.sin(b), math.sin(a) * math.cos(b), -math.sin(a) * math.sin(b), math.cos(a) * math.cos(b)))}'


def stand(g, x, z):
    """the height on which a thing stands in the column at (x, z)"""
    x, z = math.floor(x), math.floor(z)
    for y in range(208, FLOOR, -1):
        b = g.get((x, y, z)) if (x, y, z) in g else 'x' if y <= T.top_y(x, z) else None
        name = b and b.split('[')[0].split(':')[-1]
        if b and name != 'barrier' and name not in SOFT and name != 'light':
            return y + (.5 if 'slab[type=bottom' in b else 1)
    return FLOOR + 1


def functions(out, version):
    g, changed, floor, gone = blocks()
    note = '# GENERATED by tools/build_field.py (tools/field_door.py). '
    fn = lambda name, *lines: out.fn('field/door/' + name, [note + lines[0], *lines[1:]])
    run = 'function rlk:field/door/'
    # the ground in lots, strip by strip
    cells = sorted(g, key=lambda c: (c[2], c[0], c[1]))
    lots = [cells[i:i + LOT] for i in range(0, len(cells), LOT)]
    crc = 0
    places = []
    for k, lot in enumerate(lots):
        lo, hi = [min(c[i] for c in lot) for i in (0, 1, 2)], [max(c[i] for c in lot) for i in (0, 1, 2)]
        b = N.dumps(N.template({tuple(p - q for p, q in zip(c, lo)): full(g[c] or 'air') for c in lot}, [q - p + 1 for p, q in zip(lo, hi)], version))
        crc = zlib.crc32(b, crc)
        out.raw(OUT / f'door_{k}.nbt', b)
        places.append(f'place template rlk:field/door_{k} {lo[0]} {lo[1]} {lo[2]} none none 1 0 strict')
    # two note blocks deep in the rock, seen by nobody, tell which ground stands here: worlds of an older build get the new one
    stone = {c for c, b in g.items() if b and c[1] > FLOOR and b.split(':')[-1] in dict(ROCKS)}
    deep = [c for c in sorted(stone) if all((c[0] + i, c[1] + j, c[2] + k) in stone for i, j, k in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)))]
    marks = [('{} {} {}'.format(*c), f'minecraft:note_block[note={n}]') for c, n in zip((deep[0], deep[-1]), (crc % 25, crc // 25 % 25))]
    x0, z0, x1, z1 = min(c[0] for c in g), min(c[2] for c in g), max(c[0] for c in g), max(c[2] for c in g)
    # what stands on it
    static = []
    for name, x, h, z, k, yaw in THINGS:
        c, span = MODEL[name]
        y = FLOOR + 1 if h is None else FLOOR + 1 + h if h < 0 else stand(g, x, z) + h
        lit = name.startswith(('torii', 'stones', 'rock_'))
        big = name.startswith(('torii', 'stones', 'road'))
        static.append(item([TAG, TAG + '_v', *([TAG + '_l'] if lit else [])], 'door/' + name, x, y, z, yaw, [v * k for v in c], [span / 3 * k] * 3, 'floats:[0f]' if lit else None, 4 if big else 1.6, 8 if name == 'hokora' else 0))
        if name in LEVEL:                                        # the air round a flame is warm: the glow of the arena's lanterns (tools/field_cards.py)
            r = {'candle_a': .32, 'candle_b': .28, 'candle_c': .22, 'hokora': .20}[name] * k
            static.append(card([TAG, TAG + '_v'], 'rlk:field', 0xe908, x, y + (.75 if name == 'hokora' else .55) * k, z, '#fbffff', (r,) * 3, alpha=byte(190), bill='center', move=(0, 0, .5)))
    static += [card([TAG, TAG + '_v', TAG + '_h'], 'rlk:door', HAZE, x, y, z, MISTY[0], (k,) * 3, yaw, alpha=byte(VEIL)) for x, y, z, yaw, k in MIST]
    v = f'{TAG}_{zlib.crc32(chr(10).join(static).encode()) & 0xffff:04x}'
    static = [s.replace(f'"{TAG}_v"', f'"{v}"') for s in static]
    w, h, y, z = VORTEX
    vortex = [item([TAG, TAG + '_x'], 'op/gate', GX, a, z, 0, size=(w, b, 1), look=TURNS, far=4) for a, b in ((y, h), (MIRROR - y, -h))]
    vortex.append(card([TAG, TAG + '_s'], 'rlk:door', HAZE + 2, GX, y, 101.95, '#fbffff', (1, 1, 1), alpha=byte(SPILL), far=4))
    moon = [card([TAG, TAG + '_m', TAG + '_m' + k], 'rlk:field', code, GX, 201, 114, '#fbd7ff', (.64,) * 3, alpha=a, far=0, extra=',teleport_duration:3').replace(
        'translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f]', hung(*MOON, r)) for k, code, a, r in (('h', 0xe901, -2, 95.6), ('m', 0xe900, -1, 95.0))]
    lit = lambda n: f'execute as @e[tag={TAG}_l] run data modify entity @s item.components."minecraft:custom_model_data".floats set value [{n}f]'
    mist = lambda n: f'execute as @e[tag={TAG}_h] run data modify entity @s text set value {{text:"\\u{HAZE + n:04x}",font:"rlk:door",color:"{MISTY[n]}"}}'
    veil = lambda a: f'execute as @e[tag={TAG}_h] run data modify entity @s text_opacity set value {byte(a)}b'
    hold = f'{{}} 201 101 {{}} 209 101'.format(math.floor(GX) - 5, math.floor(GX) + 5)
    lamps = lambda b: [f'setblock {x} {y + 1} {z} minecraft:{b} strict' for x, y, z in LAMPS]
    probe = f'{math.floor(GX)} 203 101'
    fn('ensure', '문과 그 둘레의 땅이 제 모습인지 본다. rlk:field/sky/tick 이 플레이어가 이 근처에 있을 때 1초에 한 번 부른다(실행자 없음)',
       'execute if score #fieldPhase field matches 1..2 run return 0',
       'execute if score #drS field matches 0.. run return 0',
       'execute if score #drT field matches 0.. run return 0',
       *[f'execute unless loaded {a} 200 {c} run return run scoreboard players set #drLd field 0' for a in (x0, x1) for c in (z0, z1)],
       '# 길의 밤 단장(rlk:field/approach/dress)이 먼저다: 이 땅은 그 위에 지어진다',
       'execute unless block 883 205 142 minecraft:verdant_froglight run return 0',
       '# 상태가 아직 없으면 이야기에서 읽는다: 라이덴과의 싸움이 끝난 세계에서는 열려 있다. 나중에 끝난 것으로 바뀌었는데 5초 동안 아무도 열지 않았으면 조용히 연다',
       'execute unless score #dr field matches 0..1 store success score #dr field if score #flSy fl matches 9',
       'execute unless score #flSy fl matches 9 run scoreboard players set #drL field 0',
       'execute if score #flSy fl matches 9 unless score #drL field matches 5.. run ' + run + 'over',
       *[f'execute unless block {c} {b} run return run {run}build' for c, b in marks],
       f'execute if score #dr field matches 0 unless block {probe} minecraft:barrier run {run}shut',
       f'execute if score #dr field matches 1 unless block {probe} minecraft:air run {run}clear',
       'execute if score #dr field matches 1 unless block {} {} {} minecraft:{} run {}clear'.format(LAMPS[-1][0], LAMPS[-1][1] + 1, LAMPS[-1][2], LIT.split('[')[0], run),
       '# 소용돌이의 낮은 울림',
       'execute if score #dr field matches 0 run scoreboard players add #drH field 1',
       'execute if score #drH field matches 8.. run ' + run + 'hum',
       '# 붉은 꽃잎은 문에서만 떨어진다(눈앞을 가리지 않게)', f'particle {PETAL} {GX} 209.0 103.6 4.0 1.0 1.2 0 1',
       '# 서 있는 것의 수가 맞지 않으면 다시 세운다. 청크의 엔티티는 블록보다 조금 늦게 읽히므로 세 번 이어서 읽혀 있을 때만 센다',
       'scoreboard players add #drLd field 1',
       'execute unless score #drLd field matches 3.. run return 0',
       'scoreboard players set #drLd field 3',
       f'execute store result score #drN field if entity @e[tag={TAG}]',
       f'execute store result score #drV field if entity @e[tag={v}]',
       f'execute if score #dr field matches 0 unless entity @e[tag={TAG}_x] run scoreboard players set #drN field 0',
       f'execute if score #dr field matches 1 if entity @e[tag={TAG}_x] run scoreboard players set #drN field 0',
       f'execute if score #dr field matches 0 unless score #drN field matches {len(static) + len(vortex)} run return run {run}things',
       f'execute if score #dr field matches 1 unless score #drN field matches {len(static) + len(moon)} run return run {run}things',
       f'execute unless score #drV field matches {len(static)} run {run}things')
    fn('over', '이야기가 끝난 지 몇 번째 확인인지 센다. 다섯 번째까지 닫혀 있으면 연 것으로 한다(ensure 가 그 상태로 맞춘다)',
       'scoreboard players add #drL field 1', 'execute if score #drL field matches 5 run scoreboard players set #dr field 1')
    fn('hum', '소용돌이에서 새어 나오는 소리', 'scoreboard players set #drH field 0',
       f'playsound minecraft:block.portal.ambient ambient @a[x=890,y=203,z=102,distance=..40] {GX} 205.0 {GZ} 0.45 0.5')
    # building
    fn('build', f'땅을 {len(lots)}틱에 나누어 새로 짓는다({len(g)}칸). 문 뒤나 바위가 들어설 자리에 서 있으면 먼저 길 가운데로 옮긴다: 플레이어는 아바타의 자리에 타고 있으므로 몸(rlk_body)을 옮긴다',
       'scoreboard players set #drS field 0', 'scoreboard players set #drLd field 0', f'kill @e[tag={TAG}]',
       f'execute if score #dr field matches 0 as @e[tag=rlk_body,x={x0},y=190,z=66,dx={x1 - x0},dy=40,dz=53] run tp @s {GX} 201.1 112.5 180 0',
       f'execute if score #dr field matches 1 as @e[tag=rlk_body,x={x0},y=190,z=82,dx={x1 - x0},dy=40,dz=37] at @s run tp @s {GX} 201.1 ~',
       run + 'b/0')
    for k, p in enumerate(places):
        last = k == len(places) - 1
        fn(f'b/{k}', f'땅 {k + 1}/{len(places)}', f'scoreboard players set #drS field {k + 1}', p,
           *([f'setblock {c} {b} strict' for c, b in marks] + ['scoreboard players reset #drS field', run + 'things'] if last else [f'schedule function rlk:field/door/b/{k + 1} 1t']))
    fn('things', f'문 · 물 위의 돌 · 초 · 꽃 · 바위를 새로 세운다({len(static)}개, 상태에 따라 {len(moon)}~{len(vortex)}개 더)', f'kill @e[tag={TAG}]', *static,
       f'execute if score #dr field matches 0 run {run}shut', f'execute if score #dr field matches 1 run {run}clear')
    # the two states
    fn('shut', '상태 0: 소용돌이가 돈다. 그 뒤는 보이지 않는 벽, 길의 등불은 꺼져 있다', f'fill {hold} minecraft:barrier replace minecraft:air strict', *lamps(DARK), f'kill @e[tag={TAG}_m]', f'kill @e[tag={TAG}_x]', f'kill @e[tag={TAG}_s]', lit(0), mist(0), veil(VEIL), *vortex)
    fn('clear', '상태 1: 소용돌이가 없다. 길이 열려 있고 등불이 켜져 있다', f'fill {hold} minecraft:air replace minecraft:barrier strict', *lamps(LIT), f'kill @e[tag={TAG}_x]', f'kill @e[tag={TAG}_s]', f'kill @e[tag={TAG}_w]',
       f'kill @e[tag={TAG}_m]', *moon, 'scoreboard players set #drM field 0', 'scoreboard players reset #drZ field', lit(FADE), mist(1), veil(VEIL))
    # the opening
    fn('open', '소용돌이가 걷히고 길이 열린다(상태 0 -> 1). 이미 열려 있으면 아무 일도 없다',
       'execute if score #dr field matches 1 run return 0', 'scoreboard players set #dr field 1', 'scoreboard players set #drL field 5', 'scoreboard players set #drT field 0',
       'scoreboard players set #drP field 0', 'schedule function rlk:field/door/show 1t')
    fn('reset', '소용돌이가 다시 돈다(상태 0)', 'scoreboard players set #dr field 0', 'scoreboard players set #drL field 5', 'scoreboard players reset #drT field', 'schedule clear rlk:field/door/show',
       f'kill @e[tag={TAG}_w]', 'execute in minecraft:overworld run ' + run + 'shut')
    at = lambda t, *cmds: [f'execute if score #drT field matches {t} ' + (c[8:] if c.startswith('execute ') else 'run ' + c) for c in cmds]
    snd = lambda name, vol, pitch, p=(GX, 205.0, GZ): f'playsound minecraft:{name} ambient @a[x=890,y=203,z=102,distance=..90] {num(p[0])} {num(p[1])} {num(p[2])} {vol} {pitch}'
    show = ['열리는 동안 한 틱에 한 번(#drT)', 'execute unless score #drT field matches 0.. run return 0', 'schedule function rlk:field/door/show 1t',
            '# 그가 먼 곳에서 막 돌아왔으면 이곳이 읽힐 때까지 기다린다(길어도 10초)', 'scoreboard players add #drP field 1',
            f'execute if score #drP field matches 200.. unless entity @e[tag={TAG}_x] run return run {run}late',
            f'execute if score #drT field matches 0 unless entity @e[tag={TAG}_x] run return 0', 'scoreboard players add #drT field 1',
            '# 소용돌이: 느려지며 가운데로 감겨 들어간다. 달은 그 뒤에서 조금씩 밝아진다']
    show += at(1, snd('block.beacon.deactivate', 1.1, .55), snd('entity.breeze.inhale', .8, .5), *(m.replace('text_opacity:-1b', 'text_opacity:0b').replace('text_opacity:-2b', 'text_opacity:0b') for m in moon),
               'scoreboard players set #drM field 0', 'scoreboard players reset #drZ field')
    rise = {t: byte(254 * T.smooth(16, END - 10, t)) for t in range(18, END - 8, 2)}
    half = next(t for t, a in rise.items() if a < 0)               # an opacity must not be interpolated here: the game would run from 127 to -128 through 0, the moon would go out for a moment
    for t, a in rise.items():
        show += at(t, f'execute as @e[tag={TAG}_m] run data merge entity @s {{interpolation_duration:0,text_opacity:{a}b}}')
    show += at(2, f'execute as @e[tag={TAG}_x] run function rlk:story/surf/gate_go')
    show += at(2 + GONE, f'kill @e[tag={TAG}_x]')
    for t in range(6, 30, 3):                                     # its light in the air goes first: as long as it hangs in the gate, the game does not draw the moon behind it
        show += at(t, f'data modify entity @e[tag={TAG}_s,limit=1] text_opacity set value {byte(SPILL * T.smooth(31, 4, t))}b')
    show += at(30, f'kill @e[tag={TAG}_s]')
    show += ['# 그 앞으로 꽃잎과 안개 가닥이 흩어진다',
             *at('4..44', f'particle {PETAL} {GX} 205.4 103.2 2.3 1.9 0.3 0 1')]
    for k, (x, y, dx, dy, dz, size, t) in enumerate(WISPS):
        c = f'{TAG}_w{k}'
        show += at(t, card([TAG + '_w', c], 'rlk:door', HAZE, x, y, 102.9, '#fbffff', (size * .6,) * 3, alpha=4, extra=',teleport_duration:40'))
        show += at(t + 1, f'tp @e[tag={c},limit=1] {num(x + dx)} {num(y + dy)} {num(102.9 + dz)}')
        for i in range(2, 40, 2):
            u = i / 40
            show += at(t + i, f'data merge entity @e[tag={c},limit=1] {{text_opacity:{byte(200 * T.smooth(0, .35, u) * T.smooth(1, .45, u))}b,transformation:{{scale:{vec((size * (.6 + .9 * u),) * 3)}}}}}')
        show += at(t + 40, f'kill @e[tag={c}]')
    show += ['# 빛이 걷히고 벽이 사라진다. 그 뒤의 등불이 가까운 것부터 켜진다',
             *(c for i in range(1, FADE + 1) for c in at(18 + 4 * i, lit(i))), *at(36, mist(1)), *(c for t in range(20, 57, 4) for c in at(t, veil(VEIL * abs(T.smooth(20, 36, t) - 1 if t < 36 else T.smooth(36, 56, t))))),
             *at(46, f'fill {hold} minecraft:air replace minecraft:barrier strict', snd('item.trident.riptide_1', .35, .6))]
    for t, (x, y, z), c in zip((40, 48, 57, 66, 76, 86), LAMPS, lamps(LIT)):
        show += at(t, c, snd('block.campfire.crackle', 1.0, .9, (x + .5, y + 1.5, z + .5)))
    fn('show', *show, *at(f'{END}..', run + 'shown'))
    fn('shown', '열기의 끝. 땅과 등불은 이미 상태 1의 모습이다', 'scoreboard players reset #drT field', 'schedule clear rlk:field/door/show', f'kill @e[tag={TAG}_w]',
       *[f'data modify entity @e[tag={TAG}_m{k},limit=1] text_opacity set value {a}b' for k, a in (('h', -2), ('m', -1))])
    fn('late', '이곳이 끝내 읽히지 않았으면 보여 주지 않고 상태 1의 모습으로 맞춘다', 'scoreboard players reset #drT field', 'schedule clear rlk:field/door/show', run + 'clear')
    # the hour while it opens, and the moon over the road
    fn('hour', '열리는 동안의 하늘: 보랏빛 어스름에서 달밤으로(시간표 rlk:arena_sky 의 세 번째 달). field/sky/tick 이 부른다',
       f'scoreboard players set #fieldSkyT field {OPENING[0] - 8}', 'scoreboard players operation #fieldSkyT field += #drT field',
       f'execute if score #drT field matches ..8 run scoreboard players set #fieldSkyT field {OPENING[0]}',
       f'execute if score #drT field matches {OPENING[1] - OPENING[0] + 8}.. run scoreboard players set #fieldSkyT field {OPENING[1]}')
    ways = []
    for z in range(HIDE, 104):                                    # on the way north it goes over to where the arena's own moon hangs, behind the hill
        q = T.smooth(104, HIDE + 2, z)
        d = [a - b for a, b in zip(ARENA_MOON, (884.0, 203.0, z))]
        yaw, pitch = 180 + math.degrees(math.atan2(d[0], -d[2])), -math.degrees(math.atan2(d[1], math.hypot(d[0], d[2])))
        ways.append((z, MOON[0] + (yaw - MOON[0]) * q, MOON[1] + (pitch - MOON[1]) * q))
    fn('moon', '문 너머 길 위의 달: 언제나 그에게서 같은 쪽에 떠 있고, 길이 굽는 곳에서 언덕 뒤로 진다(그 북쪽에서는 경기장의 달이다). 상태 1 에서 field/sky/tick 이 부른다',
       f'execute unless score #fz field matches {HIDE}..130 run return run {run}moon_off',
       f'execute at @a[limit=1,sort=arbitrary] run tp @e[tag={TAG}_m] ~ ~ ~',
       f'execute unless score #drM field matches 1 as @e[tag={TAG}_m] run data modify entity @s view_range set value 4f', 'scoreboard players set #drM field 1',
       f'execute if score #drT field matches {half} run return 0', 'execute if score #drZ field = #fz field run return 0', 'scoreboard players operation #drZ field = #fz field',
       *[f'execute if score #fz field matches {z}{".." if z == 104 else ""} run data merge entity @e[tag={TAG}_m{k},limit=1] {{start_interpolation:0,interpolation_duration:6,transformation:{{{hung(y, p, r)}}}}}'
         for z, y, p in ways + [(104, *MOON)] for k, r in (('h', 95.6), ('m', 95.0))])
    fn('moon_off', '달을 숨긴다', 'execute unless score #drM field matches 1 run return 0', 'scoreboard players set #drM field 0',
       f'execute as @e[tag={TAG}_m] run data modify entity @s view_range set value 0f')
    fn('kill', '모두 지운다(rlk:uninstall: rlk:field/cards/kill 이 부른다). 땅과 상태는 남는다', f'kill @e[tag={TAG}]', 'schedule clear rlk:field/door/show',
       *[f'schedule clear rlk:field/door/b/{k}' for k in range(1, len(places))], 'scoreboard players reset #drS field', 'scoreboard players reset #drT field')
