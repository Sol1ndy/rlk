#!/usr/bin/env python3
"""field_door_rp.py: pictures and models of the gate to 라이덴's 일심정토 (tools/field_door.py puts them into the world). The vortex in it is not from here: rlk:op/gate, tools/build_story_surf.py.

    python3 tools/field_door_rp.py --resourcepack <resource pack>

Needs numpy and Pillow. Every picture is painted here from fixed seeds: the same input gives the same files.

  items/door/{torii,torii_m}      the red gate, all of it in one model (scale 5.6), and its image upside down for the water in front of it
  items/door/{stones,rock_a,b,c}  the flat stones that lead through the water, the rocks beside it. What the vortex lights has more than one sheet: floats[0] 0 = it burns ..
                                  D.FADE = it is gone (_1, _2 ..)
  items/door/{candle_a,b,c}       groups of white candles; items/door/{hokora,petals,shrub_a,b}: a small stone house with a light in it, red petals on the ground, dark bushes at the feet of the gate
  items/door/{flowers_a,flowers_b}  pale flowers that stand in the water, with their image below them and the light they give the water (shine_a, shine_b: just under its surface)
  items/door/{road_a,road_b}      the flagstones of the road behind the gate
  blockstates/mangrove_leaves.json  distance=6 = the night-blue leaves round the gate; the others are the game's own
  blockstates/purpur_block.json   the arena's paper lantern with no flame in it
  blockstates/blue_stained_glass.json  the water before the gate: a thin skin with slow ripples, half clear, so that the images below it show
  blockstates/dark_prismarine.json  the walls of the hollow under the water: one plain blue, bright by itself, without shade; blockstates/prismarine_bricks.json the rock of the shore
                                  that goes over into it below the water
  font/door.json                  for text displays: low mist, violet while the vortex burns, silver after it; the light of the vortex in the air round the gate

A picture has 16 px to the block like the blocks beside it. The game lights an item by the axis its face is nearest to (from above 1.0, from the south and the
north 0.74, from the sides 0.5), so what is round here carries its own shade in the picture: SHADE undoes the game's.
"""
import argparse
import io
import json
import math
import sys
from pathlib import Path

import numpy as np
from PIL import Image

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.dont_write_bytecode = True
import field_door as D  # noqa: E402
import field_terrain as T  # noqa: E402
from build_field_rp import MARK, lantern  # noqa: E402

SHADE = {'up': 1.0, 'south': .736, 'north': .736, 'east': .497, 'west': .497, 'down': .4}
WATER = D.WATERLINE - 1                         # the water's surface seen from the floor (blocks)
CARD = [248 / 255, 253 / 255, 252 / 255]       # the tint that tells the item shader: a light of its own (tools/scarlet_item.vsh: green 5, blue 4 in the low bits)


# ------------------------------------------------------------------ paint
def hx(h):
    return np.array([int(h[i:i + 2], 16) for i in (1, 3, 5)], float)


def ramp(stops, v):
    v = np.clip(v, 0, 1)
    ks = [s[0] for s in stops]
    cs = np.array([hx(s[1]) for s in stops])
    return np.stack([np.interp(v, ks, cs[:, k]) for k in range(3)], -1)


def noise(h, w, seed, cells, wrap=True):
    """0..1, cells = (down, across) grid of the lattice"""
    r = np.random.default_rng(seed)
    ny, nx = cells
    g = r.random((ny + 1, nx + 1))
    if wrap:
        g[-1], g[:, -1] = g[0], g[:, 0]
    y, x = np.mgrid[0:h, 0:w]
    y, x = (y + .5) / h * ny, (x + .5) / w * nx
    i, j = np.minimum(y.astype(int), ny - 1), np.minimum(x.astype(int), nx - 1)
    fy, fx = y - i, x - j
    fy, fx = fy * fy * (3 - 2 * fy), fx * fx * (3 - 2 * fx)
    return (g[i, j] * (1 - fx) + g[i, j + 1] * fx) * (1 - fy) + (g[i + 1, j] * (1 - fx) + g[i + 1, j + 1] * fx) * fy


def fbm(h, w, seed, cells, octs=4, fall=.55):
    o, a, s = 0, 1.0, 0
    for k in range(octs):
        o = o + a * noise(h, w, seed + k, (cells[0] << k, cells[1] << k))
        s, a = s + a, a * fall
    return o / s


def smooth(a, b, v):
    t = np.clip((v - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def image(rgb, a=None):
    rgb = np.asarray(rgb, float)
    a = np.full(rgb.shape[:2], 255.0) if a is None else np.broadcast_to(np.asarray(a, float), rgb.shape[:2])
    return Image.fromarray(np.concatenate([np.clip(rgb, 0, 255), np.clip(a, 0, 255)[..., None]], -1).round().astype(np.uint8), 'RGBA')


# ------------------------------------------------------------------ the gate: one sheet of 256 x 256 px, one mesh in blocks round (0, 0, 0) = the middle of the threshold
SHEET = 256
RED = [(0, '#3d0d12'), (.35, '#7c1c1b'), (.62, '#b0332a'), (.85, '#cf4a38'), (1, '#e2705a')]
INK = [(0, '#120c14'), (.5, '#2b2029'), (.8, '#463541'), (1, '#6d5661')]
ROCK = [(0, '#2a2a30'), (.4, '#55555b'), (.7, '#7d7c7e'), (1, '#a8a6a2')]
AREAS = {}                                     # name -> (x, y, w, h) on the sheet


def sheet(lit):
    """the sheet of the gate; lit (0 .. 1): the vortex burns between the pillars, violet on everything that looks at it, a breath of it on all the rest"""
    dusk = 1 - lit * np.array([.36, .22, 0])
    im = np.zeros((SHEET, SHEET, 3))
    at = [0, 0, 0]

    def area(name, w, h, rgb, glow=0.0):
        """glow: how much of the vortex's light falls on it (a number or (h, w, 1))"""
        if at[0] + w > SHEET:
            at[0], at[1], at[2] = 0, at[1] + at[2], 0
        assert at[1] + h <= SHEET, name
        AREAS[name] = (at[0], at[1], w, h)
        air = (22, 3, 18) if name in ('foot', 'ring', 'kasagi', 'roof', 'end_ink') else (12, 0, 26) if name in ('pad', 'pad_top') else (4, 0, 36)      # (what is black stays nearly black)
        im[at[1]:at[1] + h, at[0]:at[0] + w] = rgb * dusk * (1 + .18 * glow * lit) + np.array([56, 22, 184]) * (glow * lit) + np.array(air) * lit
        at[0], at[2] = at[0] + w, max(at[2], h)

    def wood(h, w, seed, along='y', v=.60, wear=.10):
        """lacquer over timber: long grain, a few checks, the colour deeper where water runs"""
        a, b = (h, w) if along == 'y' else (w, h)
        g = .55 * noise(a, b, seed, (3, max(2, b // 3))) + .45 * noise(a, b, seed + 1, (max(2, a // 24), max(2, b // 2)))
        o = v + .26 * (g - .5) + .10 * (fbm(a, b, seed + 2, (max(1, a // 40), max(1, b // 24))) - .5)
        o = np.where(noise(a, b, seed + 3, (max(2, a // 18), max(2, b // 2))) > 1 - wear * .55, o - .16, o)
        return o if along == 'y' else o.T
    def inner(w):
        """round things: their side towards the vortex (the picture of the right pillar runs the other way round)"""
        k = (np.arange(w) * SIDES // w + .5) * 360 / SIDES
        return (.10 + .90 * np.clip(np.cos(np.radians(k - 82)), 0, 1) ** 1.8)[None, :, None]
    # the pillars: 16 faces round, 5 px each; the light falls from above and the front; darker under the beam and in the damp at the foot
    h, w = 150, 80
    y = np.arange(h)[:, None] / h
    v = wood(h, w, 11)
    v = v - .16 * smooth(.06, 0, y) - .22 * smooth(.80, 1.0, y) * (.6 + .8 * noise(h, w, 15, (6, 10)))
    area('pillar', w, h, ramp(RED, v) * facets(w), inner(w) * (smooth(.02, .16, y) * (.75 + .25 * smooth(.3, .8, y)))[..., None])
    # stone: the pads under the pillars, round and flat
    v = .52 + .5 * (fbm(18, 128, 21, (2, 12)) - .5) - .25 * (np.arange(18)[:, None] / 18 > .86) + .14 * (np.arange(18)[:, None] < 1)
    area('pad', 128, 18, ramp(ROCK, v) * facets(128), inner(128) * .2)
    v = .60 + .42 * (fbm(40, 40, 25, (4, 4)) - .5)
    q = np.hypot(*(np.mgrid[0:40, 0:40] - 19.5)) / 20
    area('pad_top', 40, 40, ramp(ROCK, v - .30 * smooth(.62, .50, q) - .10 * smooth(.85, 1, q)), .2)
    # the black foot of the pillar and the ring under the beam
    v = .44 + .30 * (noise(16, 96, 31, (2, 30)) - .5)
    v[0], v[-1] = .80, .15
    area('foot', 96, 16, ramp(INK, v) * facets(96), inner(96) * .4)
    v = .50 + .25 * (noise(8, 96, 33, (1, 30)) - .5)
    v[0], v[-2:] = .85, .22
    area('ring', 96, 8, ramp(INK, v) * facets(96), inner(96) * .25)
    # beams: along x
    for name, h, seed, stops, v0 in (('nuki', 11, 41, RED, .60), ('shimaki', 10, 45, RED, .50), ('kasagi', 8, 51, INK, .46)):
        w = 248
        v = wood(h, w, seed, 'x', v0, .16)
        v[0] += .20
        v[-1] -= .20
        x = np.abs(np.arange(w) - w / 2 + .5)[None] / 16                # blocks from the middle
        if name == 'nuki':                                              # the shade of the pillars on it
            v = v - .20 * smooth(1.25, .72, np.abs(x - 4.0))
        if name == 'shimaki':
            v = v - .14 * smooth(1.3, .8, np.abs(x - 4.0)) - .10 * smooth(.9, .4, x)
        area(name, w, h, ramp(stops, v) / SHADE['south'] * .80)
    v = ramp(RED, wood(6, 248, 57, 'x', .34, .2)) * 1.25
    area('under', 248, 6, v)
    x = np.abs(np.arange(248) - 123.5)[None, :, None] / 16
    area('under_n', 248, 6, v, np.broadcast_to(.9 * smooth(3.5, 2.6, x), (6, 248, 1)))         # the second beam, right over the vortex
    area('roof', 248, 10, ramp(INK, wood(10, 248, 61, 'x', .52, .2)) * .95)
    v = wood(14, 12, 65, 'y', .52)
    v[0] -= .2
    area('post', 12, 14, ramp(RED, v) / SHADE['south'] * .78)
    area('end', 16, 14, ramp(RED, wood(14, 16, 67, 'y', .50)) / SHADE['east'] * .60)
    area('end_ink', 20, 12, ramp(INK, wood(12, 20, 69, 'x', .44)) / SHADE['east'] * .60)
    area('wedge', 16, 5, ramp(RED, wood(5, 16, 71, 'x', .66)) / SHADE['south'] * .80)
    return image(im)


SIDES = 16


def facets(w):
    """(1, w, 1): the shade of a round thing over the px of its picture, w px round, over what the game gives the nearest axis"""
    out = np.zeros(w)
    for i in range(w):
        k = int(i * SIDES / w)
        a = math.radians((k + .5) * 360 / SIDES)              # 0 = south, 90 = east
        n = (math.sin(a), math.cos(a))
        near = 'south' if n[1] > .7072 else 'north' if n[1] < -.7072 else 'east' if n[0] > 0 else 'west'
        out[i] = (.50 + .30 * max(0, n[1]) + .10 * abs(n[1]) + .04 * n[0]) / SHADE[near]
    return out[None, :, None]


class Mesh:
    """elements of an item model from boxes in blocks; `size` blocks fill the 48 units a model may have, round `centre`"""
    def __init__(self, tex, centre, size, sheet=(SHEET, SHEET)):
        self.tex, self.c, self.k, self.sheet, self.el, self.flip = tex, centre, 48 / size, sheet, [], False

    def p(self, v):
        return [round(8 + (a - c) * self.k, 4) for a, c in zip(v, self.c)]

    def uv(self, r):
        """px rect (x0, y0, x1, y1) of the sheet -> the units of a model"""
        w, h = self.sheet
        return [round(r[0] * 16 / w, 5), round(r[1] * 16 / h, 5), round(r[2] * 16 / w, 5), round(r[3] * 16 / h, 5)]

    def box(self, lo, hi, faces, turn=None, tint=None, tex='t'):
        """faces: {side: px rect}; turn: (degrees about x, y, z, the point it turns about)"""
        lo, hi = list(lo), list(hi)
        f = {}
        for side, r in faces.items():
            u = self.uv(r)
            if self.flip:
                side = {'up': 'down', 'down': 'up'}.get(side, side)
                u = [u[0], u[3], u[2], u[1]]
            f[side] = {'uv': u, 'texture': '#' + tex, **({} if tint is None else {'tintindex': tint})}
        if self.flip:                                          # the image in the water: y -> -y
            lo[1], hi[1] = -hi[1], -lo[1]
            if turn:
                turn = (-turn[0], turn[1], -turn[2], (turn[3][0], -turn[3][1], turn[3][2]))
        e = {'from': self.p(lo), 'to': self.p(hi), 'faces': f}
        if turn and any(turn[:3]):
            e['rotation'] = {'x': round(turn[0], 4), 'y': round(turn[1], 4), 'z': round(turn[2], 4), 'origin': self.p(turn[3])}
        self.el.append(e)

    def drum(self, x, z, y0, y1, r0, r1, name, lean=0.0, foot=(0, 0, 0), part=(0, 1)):
        """a round shaft from y0 to y1, r0 thick below and r1 above; its picture = the area `name`, of it the rows part[0] .. part[1] (0 = above)"""
        ax, ay, aw, ah = AREAS[name]
        r, tilt = (r0 + r1) / 2, math.degrees(math.atan2(r0 - r1, y1 - y0))
        half = (r0 + r1) / 2 * math.tan(math.pi / SIDES)
        for k in range(SIDES):
            a = (k + .5) * 360 / SIDES
            c, d = (k, k + 1) if x < 0 else (SIDES - k, SIDES - k - 1)
            rect = (ax + aw * c / SIDES, ay + ah * part[0], ax + aw * d / SIDES, ay + ah * part[1])
            # the face is made at the south of the shaft's middle height, tilted there, then turned round the axis
            self.box((x - half, y0, z + r), (x + half, y1, z + r), {'south': rect}, (-tilt if abs(tilt) > .01 else 0, a, lean, (x, (y0 + y1) / 2 if not lean else foot[1], z)))

    def disc(self, x, y, z, r, side, name):
        """a round plate that looks up or down: strips from every face of the drum to the one across, each a hair above the last"""
        ax, ay, aw, ah = AREAS[name]
        half, s = r * math.tan(math.pi / SIDES), 1 if side == 'up' else -1
        for k in range(SIDES // 2):
            h = y - s * .0015 * k
            self.box((x - half, h, z - r), (x + half, h, z + r), {side: (ax + aw / 2 - 2, ay, ax + aw / 2 + 2, ay + ah)}, (0, (k + .5) * 360 / SIDES, 0, (x, h, z)))

    def model(self):
        assert all(-16 <= v <= 32 for e in self.el for v in e['from'] + e['to']), (self.tex, 'reaches out of the 48 units of a model')
        return {'textures': {'t': self.tex, 'particle': self.tex}, 'elements': self.el}


def rect(name, x0=0, y0=0, x1=None, y1=None):
    ax, ay, aw, ah = AREAS[name]
    return (ax + x0, ay + y0, ax + (aw if x1 is None else x1), ay + (ah if y1 is None else y1))


GATE = {'pillar': 4.0, 'nuki': (7.75, 8.44), 'top': 9.55}      # the middles of the pillars, the second beam, the lower side of the double beam in the middle


def rise(x):
    """how much higher the double beam lies x blocks from the middle than in the middle"""
    return .92 * (abs(x) / 7.6) ** 2.6


def gate_mesh(mirror=False):
    m = Mesh('rlk:door/torii', *D.MODEL['torii_m' if mirror else 'torii'])
    m.flip = mirror
    for s in (-1, 1):
        x = s * GATE['pillar']
        m.drum(x, 0, WATER - (0 if mirror else .1), .34, 1.17, 1.10, 'pad', part=(0, .5))
        m.disc(x, .34, 0, 1.10, 'up', 'pad_top')
        m.drum(x, 0, .34, .58, .96, .92, 'pad', part=(.5, .8))
        m.disc(x, .58, 0, .92, 'up', 'pad_top')
        lean = s * 1.0
        m.drum(x, 0, .58, 9.62, .72, .64, 'pillar', lean, (x, 0, 0))
        m.drum(x, 0, .50, 1.42, .79, .775, 'foot', lean, (x, 0, 0))
        # the ring under the double beam, two steps
        top = x - s * math.sin(math.radians(1.0)) * 9.3
        m.drum(top, 0, 8.98, 9.22, .76, .80, 'ring', part=(0, .8))
        m.drum(top, 0, 9.22, 9.60, .96, .98, 'ring')
        m.disc(top, 9.60, 0, .98, 'up', 'roof')
        m.disc(top, 9.22, 0, .96, 'down', 'roof')
        # the wedges that hold the second beam, above it, on both sides of the pillar
        for t in (-1, 1):
            a = x + t * .62
            b = a + t * .62
            y = GATE['nuki'][1]
            m.box((min(a, b), y - .02, -.36), (max(a, b), y + .20, .36), {'south': rect('wedge'), 'north': rect('wedge'), 'up': rect('wedge'), 'east': rect('wedge', 0, 0, 8), 'west': rect('wedge', 0, 0, 8)},
                  (0, 0, -t * 6, (a, y, 0)))
    # the second beam: through the pillars and out of them
    y0, y1 = GATE['nuki']
    L = 5.75
    m.box((-L, y0, -.27), (L, y1, .27), {'south': rect('nuki', 32, 0, 216), 'north': rect('nuki', 32, 0, 216), 'down': rect('under_n', 32, 0, 216), 'up': rect('under', 32, 0, 216),
                                         'east': rect('end', 0, 0, 9, 11), 'west': rect('end', 0, 0, 9, 11)})
    # the short post in the middle
    m.box((-.38, y1, -.20), (.38, GATE['top'] + .05, .20), {'south': rect('post'), 'north': rect('post'), 'east': rect('end', 0, 0, 6), 'west': rect('end', 0, 0, 6)})
    # the double beam: short lengths, each turned a little more
    n, half = 15, 7.35
    for i in range(n):
        a, b = -half + 2 * half * i / n, -half + 2 * half * (i + 1) / n
        mid, ln = (a + b) / 2, (b - a) / 2 + .012
        turn = math.degrees(math.atan2(rise(b) - rise(a), b - a))
        y = GATE['top'] + rise(mid)
        px = lambda q: (q + 7.75) * 16
        o = (mid, y, 0)
        t = (0, 0, turn, o)
        lo_red = {'south': rect('shimaki', px(a), 0, px(b)), 'north': rect('shimaki', px(a), 0, px(b)), 'down': rect('under', px(a), 0, px(b))}
        ink = {'south': rect('kasagi', px(a), 0, px(b)), 'north': rect('kasagi', px(a), 0, px(b)), 'down': rect('roof', px(a), 0, px(b), 4), 'up': rect('roof', px(a), 0, px(b))}
        red_a, red_b = max(a, -7.0), min(b, 7.0)
        if i == 0:
            lo_red['west'] = rect('end', 0, 0, 12, 10)
            ink['west'] = rect('end_ink', 0, 0, 20, 6)
        if i == n - 1:
            lo_red['east'] = rect('end', 0, 0, 12, 10)
            ink['east'] = rect('end_ink', 0, 0, 20, 6)
        m.box((red_a - (.012 if i else 0), y, -.37), (red_b + (.012 if i < n - 1 else 0), y + .62, .37), lo_red, t)
        out = .30 if i in (0, n - 1) else 0
        m.box((mid - ln - (out if i == 0 else 0), y + .62, -.60), (mid + ln + (out if i == n - 1 else 0), y + 1.00, .60), ink, t)
        m.box((mid - ln - (out * .9 if i == 0 else 0), y + 1.00, -.36), (mid + ln + (out * .9 if i == n - 1 else 0), y + 1.20, .36), {k: r for k, r in ink.items() if k != 'down'}, t)
    return m


# ------------------------------------------------------------------ small things: one sheet of 128 x 128 px, 32 px to the block
FINE = 128
HOUSE = [(0, '#2c2a2b'), (.4, '#69635c'), (.7, '#9b9284'), (1, '#c9bda8')]


def small():
    """the candles, their flame, the little shrine, the petals: (sheet, places)"""
    im = np.zeros((FINE, FINE, 4))
    # wax, 8 px round x 32 px high: warm where the flame shines through it, the dusk of the place below
    y = np.arange(32)[:, None] / 31
    v = np.stack([np.interp(y[:, 0], (0, .06, .18, .42, 1), c) for c in ((255, 250, 222, 170, 122), (236, 216, 178, 134, 100), (200, 176, 160, 150, 132))], -1)[:, None]
    run = 1 - .10 * (noise(32, 32, 201, (3, 16)) > .62)[..., None] * (y < .8)[..., None]
    side = np.array([.84, .96, 1.0, .97, .86, .74, .66, .72]).repeat(4)[None, :, None]
    im[0:32, 0:32] = np.concatenate([v * run * side, np.full((32, 32, 1), 255)], -1)
    im[0:8, 32:40] = (255, 226, 168, 255)                       # the top of the candle, lit
    im[3:5, 35:37] = (92, 56, 40, 255)
    # stone of the shrine
    g = fbm(48, 64, 211, (4, 6))
    im[32:80, 0:64] = np.concatenate([ramp(HOUSE, .56 + .60 * (g - .5)), np.full((48, 64, 1), 255)], -1)
    g = fbm(24, 64, 215, (3, 8))
    im[80:104, 0:64] = np.concatenate([ramp(HOUSE, .34 + .50 * (g - .5) - .16 * ((np.arange(24) % 6) == 5)[:, None]), np.full((24, 64, 1), 255)], -1)
    # the paper of its windows with a light behind it (it needs no other light: tint 0), over it the lattice
    q = np.hypot((np.arange(16)[None] - 7.5) / 9, (np.arange(12)[:, None] - 7.5) / 9)
    im[104:116, 0:16] = np.concatenate([ramp([(0, '#7a3c1a'), (.45, '#c9782f'), (1, '#ffd08a')], 1.02 - q + .10 * (noise(12, 16, 217, (3, 4)) - .5)), np.full((12, 16, 1), 255)], -1)
    im[104:116, (0, 5, 10, 15)] = im[(104, 109, 115), 0:16] = (44, 26, 24, 255)
    # petals, 8 x 8 px each
    r = np.random.default_rng(221)
    for k in range(4):
        yy, xx = np.mgrid[0:8, 0:8] - 3.5
        t = .4 + k * 1.1
        u, w = xx * math.cos(t) + yy * math.sin(t), -xx * math.sin(t) + yy * math.cos(t)
        on = (u / (3.7 - .4 * (k % 2))) ** 2 + (w / (2.1 + .3 * (k > 1))) ** 2 + .16 * np.maximum(0, u) < 1
        col = ramp([(0, '#5e0d22'), (.5, '#a81c36'), (1, '#dc5464')], .55 + .10 * u + .10 * w + .12 * r.random((8, 8)))
        im[0:8, 48 + 8 * k:56 + 8 * k] = np.concatenate([col, 255.0 * on[..., None]], -1)
    return image(im[..., :3], im[..., 3])


def flame():
    """four pictures of a small flame over its wick, 8 x 16 px"""
    out = Image.new('RGBA', (8, 64))
    for f in range(4):
        y, x = np.mgrid[0:16, 0:8]
        t = (13.5 - y) / 13                                      # 0 at its foot, 1 at the tip
        mid = 3.5 + (.0, .5, -.1, -.5)[f] * np.clip(t, 0, 1) ** 1.5 * 1.5
        half = 3.2 * np.sin(np.pi * np.clip(t, 0, 1) ** .55) * (1 - .45 * np.clip(t, 0, 1))
        q = np.abs(x - mid) / np.maximum(half, .01)
        on = (q < 1) & (t > 0) & (t < (.97, .90, 1, .94)[f])
        c = ramp([(0, '#fffdf0'), (.5, '#fff0c0'), (.8, '#ffc868'), (1, '#f08a3a')], q * .62 + .42 * np.clip(t, 0, 1))
        wick = (y >= 12) & ((x == 3) | (x == 4))
        out.paste(image(np.where(wick[..., None], np.array([74.0, 44, 38]), c), 255.0 * (on | wick)), (0, 16 * f))
    return out


STALK = [(0, '#2430b4'), (.5, '#3c4ae6'), (1, '#7068ff')]
PETAL = [(0, '#3a2ccc'), (.4, '#5a42e8'), (.7, '#865cf6'), (.9, '#b084ff'), (1, '#d8b6ff')]
# their cups, slender funnels with a slanting mouth: rows from the rim down to the neck, 0 .. 9 = how light, a dot is nothing
CUPS = ('......9.|.9...988|98.98898|.8778877|.6877776|..67766.|..5666..|...565..|...45...|...4....', '.9.....|988..9.|8889.98|7778887|.667776|.56666.|..5565.|..454..|...4...|...3...',
        '...9.|9.98.|8887.|.776.|.565.|..5..|..4..', '9....9|98..98|887887|.77776|.66665|..555.|..45..|..4...')
FLOWERS, DEPTH = 6, 60
WATERY = '#18499a'                             # the walls of the hollow under the water: half of it reaches the eye


def flower_sheet():
    """FLOWERS pale flowers side by side (16 x 48 px each, 32 px to the block), below them their images in the water (DEPTH px): torn into streaks that swing"""
    im = np.zeros((48 + DEPTH, 16 * FLOWERS, 4))
    r = np.random.default_rng(231)
    for k in range(FLOWERS):
        o = np.zeros((48, 16, 4))

        def dot(x, y, stops, v):
            if 0 <= x < 16 and 0 <= y < 48:
                o[y, x] = (*ramp(stops, np.array(v)), 255)
        tall, s = (44, 33, 39, 27, 36, 22)[k], 1 if k % 2 else -1
        rows = CUPS[(0, 1, 3, 2, 1, 2)[k]].split('|')
        bend, lean = s * r.uniform(-2.6, -1.2), s * r.uniform(.8, 2.2)
        way = lambda t: (7.5 - s * .5 + lean * (t - .5) + bend * math.sin(math.pi * t), 47 - (tall - len(rows)) * t)
        for t in np.linspace(0, 1, tall * 3):                     # the stalk swings out and back
            dot(*(int(round(c)) for c in way(t)), STALK, .05 + .95 * t)
        x, y = (int(round(c)) for c in way(1))
        neck = next(i for i, c in enumerate(rows[-1]) if c != '.')
        for dy, row in enumerate(rows):
            for dx, c in enumerate(row):
                if c != '.':
                    dot(x + s * (dx - neck), y - len(rows) + 1 + dy, PETAL, int(c) / 9)
        if k in (0, 2, 4):                                        # a small one lower on the stalk
            x, y = (int(round(c)) for c in way(.50))
            for dx, dy, v in ((-1, -1, .2), (-2, -2, .35), (-2, -3, .55), (-3, -3, .5), (-3, -4, .8), (-2, -4, .65), (-4, -4, .7), (-4, -5, .95), (-2, -5, .85)):
                dot(x + s * dx, y + dy, PETAL, v)
        im[0:48, 16 * k:16 * k + 16] = o
        ph = r.uniform(0, 6)
        for y in range(DEPTH):                                    # the image: its first row lies at the water
            d = y / DEPTH
            if (y * 7 + k * 3) % 13 < 2.6 * d:
                continue
            row = np.roll(o[47 - int(y * 48 / DEPTH)], int(round((.6 + 3.0 * d) * math.sin(y * .42 + ph))), 0).copy()
            # (half of it comes through the water: it has to be paler than the flower to look as light; the deeper, the nearer it comes to the blue of the water)
            row = np.where(row[:, 3:] > 0, row, np.roll(row, 1, 0))
            row[:, :3] = row[:, :3] * .60 + np.array([120, 124, 255]) * .40
            row[:, :3] += (hx(WATERY) - row[:, :3]) * .55 * d
            im[48 + y, 16 * k:16 * k + 16] = row
    return image(im[..., :3], im[..., 3])


def candle_mesh(rows):
    """rows [(x, z, height, half its width)]"""
    m = Mesh('rlk:door/small', *D.MODEL['candle_a'], (FINE, FINE))
    for i, (x, z, h, q) in enumerate(rows):
        f = {s: (8 * (n % 4), 0, 8 * (n % 4) + 6, round(32 * h)) for n, s in enumerate(('west', 'south', 'east', 'north'))}
        m.box((x - q, 0, z - q), (x + q, h, z + q), {**f, 'up': (32, 0, 40, 8)}, (0, 17.0 * (i * 5 % 4) + 8, 0, (x, 0, z)))
        m.box((x - q * 1.7, 0, z - q * 1.7), (x + q * 1.7, .03, z + q * 1.7), {'up': (2, 20, 10, 28), **{s: (2, 26, 10, 27) for s in ('north', 'south', 'east', 'west')}}, (0, 31.0 * i, 0, (x, 0, z)))
        for a in (35, 125):
            m.box((x - .06, h - .01, z), (x + .06, h + .23, z), {s: (0, 0, FINE, FINE) for s in ('south', 'north')}, (0, a + 20 * i, 0, (x, 0, z)), tex='f')
    d = m.model()
    d['textures']['f'] = 'rlk:door/flame'
    for e in d['elements']:
        for f in e['faces'].values():
            f['tintindex'] = 0
    return d


CANDLES = {'candle_a': ((0, 0, .80, .092), (.27, .12, .55, .088), (-.24, .16, .42, .092), (.06, .31, .30, .086)),
           'candle_b': ((0, 0, .62, .092), (-.26, .10, .84, .090), (.22, .20, .36, .088)),
           'candle_c': ((0, 0, .52, .090), (.25, -.06, .34, .092))}


def shrine():
    """a small house of stone on a foot: windows with a light behind them, a roof of two slopes that stands out over it"""
    m = Mesh('rlk:door/small', *D.MODEL['hokora'], (FINE, FINE))
    st = lambda w, h, x=0, y=0: (x, 32 + y, x + 32 * w, 32 + y + 32 * h)
    ro = lambda w, h, y=0: (0, 80 + y, 32 * w, 80 + y + 32 * h)
    four = lambda r, q=None: {'south': r, 'north': r, 'east': q or r, 'west': q or r}
    m.box((-.36, 0, -.32), (.36, .11, .32), {**four(st(.72, .11)), 'up': st(.72, .64, 0, 8)})
    m.box((-.21, .11, -.18), (.21, .36, .18), four(st(.42, .25, 30, 4)))
    m.box((-.37, .36, -.33), (.37, .44, .33), {**four(st(.74, .08, 0, 32)), 'up': st(.74, .66, 0, 8), 'down': st(.74, .66, 0, 20)})
    m.box((-.21, .44, -.18), (.21, .79, .18), four((0, 104, 16, 116)), tint=0)
    for x in (-1, 1):
        for z in (-1, 1):
            m.box((x * .235 - .045, .44, z * .205 - .045), (x * .235 + .045, .80, z * .205 + .045), four(st(.09, .36, 58, 2)))
    m.box((-.34, .79, -.31), (.34, .86, .31), {**four(st(.68, .07, 0, 40)), 'down': ro(.68, .6)})
    m.box((-.20, .86, -.27), (.20, 1.00, .27), {s: st(.4, .14, 10, 24) for s in ('south', 'north')})
    for x in (-1, 1):                                             # the slopes
        lo, hi = sorted((0, x * .60))
        m.box((lo, 1.05, -.46), (hi, 1.12, .46), {'south': ro(.6, .07, 5), 'north': ro(.6, .07, 5), 'up': ro(.6, .72), 'down': ro(.6, .72), 'east' if x > 0 else 'west': ro(.92, .07, 9)}, (0, 0, -x * 25, (0, 1.12, 0)))
    m.box((-.06, 1.06, -.50), (.06, 1.17, .50), {**four(st(.12, .11, 40, 2), st(1, .11, 0, 4)), 'up': st(.12, 1, 50, 8)})
    return m.model()


def shrubs():
    """two low bushes, 48 x 48 px each, 32 px to the block: thin twigs, small dark leaves with a cold light on their upper side"""
    im = np.zeros((48, 96, 4))
    r = np.random.default_rng(243)
    for k in range(2):
        def dot(x, y, v):
            x, y = int(round(x)), int(round(y))
            if 0 <= x < 48 and 0 <= y < 48:
                im[y, 48 * k + x] = (*ramp([(0, '#0a0c1e'), (.35, '#18224a'), (.7, '#2f4588'), (1, '#6f82cc')], np.array(v)), 255)
        for i in range(15):
            x, y, a = 24 + r.normal(0, 2.2), 47.0, math.radians(r.uniform(-58, 58))
            n = r.uniform(20, 42) * math.cos(a * .8)
            for t in range(int(n)):
                x, y, a = x + math.sin(a), y - math.cos(a), a + r.normal(0, .05) + .012 * np.sign(a)
                dot(x, y, .12)
                if t > n * .25 and t % 3 == i % 3:
                    side, v = 1 if (t // 3) % 2 else -1, .25 + .55 * t / n * r.uniform(.5, 1.2)
                    for d in range(1, 5):                          # a leaf: two px thick in its middle
                        px, py = x + side * d * math.cos(a) + .5 * d * math.sin(a), y + side * d * math.sin(a) * .6 - .6 * d
                        dot(px, py, v)
                        if d in (2, 3):
                            dot(px, py + 1, v - .2)
    return image(im[..., :3], im[..., 3])


def shrub(k):
    m = Mesh('rlk:door/shrubs', *D.MODEL['shrub_a'], (96, 48))
    for a in ((8, 67, 128), (31, 95, 152))[k]:
        m.box((-.75, 0, 0), (.75, 1.5, 0), {s: (48 * k, 0, 48 * k + 48, 48) for s in ('south', 'north')}, (0, a, 0, (0, 0, 0)))
    return m.model()


def petals():
    """red petals that lie about, 4 x 3 blocks"""
    m = Mesh('rlk:door/small', *D.MODEL['petals'], (FINE, FINE))
    r = np.random.default_rng(241)
    for k in range(16):
        x, z = r.normal(0, 1.0), r.normal(0, .7)
        q, a = r.uniform(.055, .095), r.uniform(0, 360)
        c = 48 + 8 * (k % 4)
        h = .012 + .002 * k
        m.box((x - q, h, z - q), (x + q, h, z + q), {'up': (c, 0, c + 8, 8)}, (r.uniform(-9, 9), a, 0, (x, h, z)))
    return m.model()


GROUPS = {'flowers_a': (281, 9, (.74, .46)), 'flowers_b': (283, 6, (.50, .62))}      # name -> (seed, how many, how far they stand apart)
SHINE = 3.9                                     # blocks: how wide the light of a group lies in the water


def feet(name):
    """[(which flower, x, z, its turn, how tall)] of a group"""
    seed, n, spread = GROUPS[name]
    r = np.random.default_rng(seed)
    for i in range(n):
        k = int(r.integers(FLOWERS)) if i > 1 else i * 2
        x, z = np.clip([r.normal(0, spread[0]), r.normal(0, spread[1])], -1.6, 1.6)
        yield k, x, z, r.uniform(0, 180), 1.5 * r.uniform(.86, 1.08)


def flowers(name):
    """a group of them in the water: their feet on its surface, their images below"""
    m = Mesh('rlk:door/flowers', *D.MODEL[name], (16 * FLOWERS, 48 + DEPTH))
    for k, x, z, a, h in feet(name):
        for t in (0, 90):
            m.box((x - .25, WATER, z), (x + .25, WATER + h, z), {s: (16 * k, 0, 16 * k + 16, 48) for s in ('south', 'north')}, (0, a + t, 0, (x, 0, z)), 0)
            m.box((x - .25, WATER - h * DEPTH / 48, z), (x + .25, WATER, z), {s: (16 * k, 48, 16 * k + 16, 48 + DEPTH) for s in ('south', 'north')}, (0, a + t, 0, (x, 0, z)), 0)
    return m.model()


def shine(name, n=62):
    """(picture, model): the light of a group in the water round their feet, soft and broken by the ripples"""
    z, x = (np.mgrid[0:n, 0:n] + .5) / n * SHINE - SHINE / 2
    v = 0
    for _k, fx, fz, _a, h in feet(name):
        v = 1 - (1 - v) * (1 - .62 * h / 1.5 * np.exp(-((x - fx) ** 2 + (z - fz) ** 2) / .40 ** 2))
    v = v * (.62 + .76 * fbm(n, n, GROUPS[name][0] + 9, (9, 9), 3)) * smooth(SHINE / 2, SHINE / 2 - .5, np.maximum(np.abs(x), np.abs(z)))
    m = Mesh('rlk:door/' + name.replace('flowers', 'shine'), *D.MODEL[name], (n, n))
    m.box((-SHINE / 2, WATER - .07, -SHINE / 2), (SHINE / 2, WATER - .07, SHINE / 2), {'up': (0, 0, n, n)}, tint=0)
    return image(ramp([(0, '#5550ea'), (.6, '#8c80ff'), (1, '#c4b6ff')], v), v * 150), m.model()


RIPPLES = 6                                    # pictures of the water's skin: the game picks one for every block


def water(which, n=32, frames=16):
    """the skin of the water, its frames below each other: ripples that go on from the last to the first. At its edges every one of the RIPPLES is the same, so that each fits to each"""
    t, y, x = np.meshgrid(np.arange(frames) / frames, (np.arange(n) + .5) / n, (np.arange(n) + .5) / n, indexing='ij')

    def waves(seed):
        r, h = np.random.default_rng(seed), 0
        for i in range(18):
            k, m = r.integers(-2, 3), r.choice((-5, -4, -3, -2, 2, 3, 4, 5)) if i % 6 else r.choice((-1, 1))
            h = h + np.sin(2 * np.pi * (k * x + m * y + r.choice((-1, 1)) * t + r.random())) / math.hypot(k, m) ** .5
        return h / h.std()
    own = smooth(0, .22, np.minimum(np.minimum(x, 1 - x), np.minimum(y, 1 - y)))
    h, g = ((waves(s) * (1 - own) + waves(s + 10 + which) * own) / np.sqrt(own ** 2 + (1 - own) ** 2) for s in (263, 283))
    v = .60 * smooth(-.3, 2.0, h) + .40 * smooth(.60, 1, 1 - np.abs(g)) * smooth(-.6, .8, h)
    v = (np.minimum(v, .5 + .3 * (v - .5)) * (.55 + .45 * own)).reshape(frames * n, n)
    return image(ramp([(0, '#1a2338'), (.5, '#33446a'), (1, '#8498d2')], v), 118 + 60 * v)


def leaves(n=32):
    """leaves in the last of the dusk: blue, nearly black inside, a few of them pale where the light comes through"""
    r = np.random.default_rng(251)
    v, a = np.zeros((n, n)), np.zeros((n, n), bool)
    for y in range(n):
        for x in range(n):
            a[y, x] = r.random() < .34
            v[y, x] = .02 + .16 * r.random()
    count = 92
    for k in range(count):
        cx, cy, t = r.uniform(0, n), r.uniform(0, n), k / count
        turn, ln = r.uniform(-.9, .9) + math.pi / 2, r.uniform(2.6, 4.0)
        for y in range(-5, 6):
            for x in range(-5, 6):
                u, w = x * math.cos(turn) + y * math.sin(turn), -x * math.sin(turn) + y * math.cos(turn)
                if (u / ln) ** 2 + (w / (ln * .46)) ** 2 < 1:
                    i, j = int(cx + x) % n, int(cy + y) % n
                    a[j, i] = True
                    v[j, i] = .14 + .56 * t ** 1.4 + .16 * (w > 0) - .07 * (abs(w) < .5) + .06 * r.random()
    rgb = ramp([(0, '#0b1124'), (.3, '#1c2b52'), (.6, '#37508c'), (.85, '#6478bc'), (1, '#9b9ade')], v).round()
    rgb[..., 2] += (rgb.astype(int) @ MARK[:3]) % MARK[3] == MARK[4]          # no texel may look like one of the reeds (tools/build_field_rp.py)
    return image(rgb, a * 255.0)


def haze(night, w=256, h=96):
    """low mist: thick at its foot, torn above, nothing at its ends; it has its own light"""
    n = fbm(h, w, 261, (3, 5), 5)
    y, x = np.linspace(0, 1, h)[:, None], np.linspace(0, 1, w)[None]
    a = np.clip((n - .30 - .34 * (1 - y)) * 2.3, 0, 1) * smooth(0, .30, y) * smooth(1, .86, y) * smooth(0, .22, x) * smooth(1, .78, x)
    return image(ramp([(0, '#33507e'), (1, '#9db6dc')] if night else [(0, '#6446c8'), (1, '#ae94ff')], a), a * (190 if night else 235))


def spill(n=192, blocks=20.0):
    """the light of the vortex in the air behind the gate: a haze that is thickest beside the pillars, torn, gone 9 blocks from its middle"""
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * blocks - blocks / 2
    r = np.hypot(x * .92, np.where(y > 0, y * 1.15, y))
    v = fbm(n, n, 271, (4, 4), 5)
    a = smooth(9.2, 3.2, r) ** 1.5 * np.clip(.30 + 1.5 * (v - .28), 0, 1)
    return image(ramp([(0, '#4a2c9c'), (.5, '#7850e0'), (1, '#a68cff')], a * 1.2), a * 215)


# the flat stones that lead through the water: (x, z, half its width, half its depth), seen from the gate's threshold. The two of the talk stand on the largest
STONES = ((.45, 9.65, 2.35, 1.20), (-1.55, 12.75, 1.20, .72), (-3.45, 14.35, 1.30, .80), (-1.05, 6.95, 1.20, .78), (1.35, 6.05, .95, .66), (-.15, 4.15, 1.35, .78), (1.25, 2.35, .95, .62),
          (-.75, .95, 1.60, .66), (4.3, 8.2, .72, .50), (-4.0, 11.2, .80, .56), (-3.5, 5.1, .60, .45), (4.6, 12.3, .75, .55), (6.6, 5.9, .90, .55), (-5.9, 7.7, .55, .42), (2.6, 12.0, .50, .36))
SPAN = 16                                       # blocks: the sheet of the stones, x -8 .. 8, z 0 .. 16


def stones(lit):
    """(sheet, model): all of them in one; the tops are cut out of the sheet, their rims follow it px by px"""
    n = 16 * SPAN
    z, x = (np.mgrid[0:n, 0:n] + .5) / 16
    x = x - SPAN / 2
    best, top = np.full((n, n), 9.0), np.zeros((n, n), int) - 1
    for i, (cx, cz, a, b) in enumerate(STONES):
        r = np.random.default_rng(301 + i)
        th = np.arctan2((z - cz) / b, (x - cx) / a)
        k = [r.uniform(-1, 1) for _ in range(8)]
        edge = 1 + .10 * (k[0] * np.sin(2 * th + 3 * k[1]) + k[2] * np.sin(3 * th + 3 * k[3])) + .055 * (k[4] * np.sin(5 * th + 3 * k[5]) + k[6] * np.sin(9 * th + 3 * k[7]))
        q = (np.abs((x - cx) / a) ** 2.6 + np.abs((z - cz) / b) ** 2.6) ** (1 / 2.6) / edge
        top = np.where((q < 1) & (q < best), i, top)
        best = np.minimum(best, q)
    on = top >= 0
    v = .50 + .42 * (fbm(n, n, 331, (20, 20), 5) - .5) + .10 * (np.random.default_rng(333).random((n, n)) - .5) + .10 * (np.sin(top * 7.0) * .5)
    crack = np.abs(fbm(n, n, 341, (14, 14), 4) - .5)
    v = v - .16 * smooth(.012, .002, crack)
    lift = on & ~np.roll(on, 1, 0)                              # the rim towards the gate takes its light, the near one lies in its own shade
    low = on & ~np.roll(on, -1, 0)
    near = np.minimum.reduce([np.roll(on, k, a_) for k in (2, -2) for a_ in (0, 1)]) == 0
    v = v + .12 * lift - .16 * low - .13 * (near & on)
    rgb = ramp([(0, '#1f1d27'), (.35, '#3b3945'), (.65, '#5e5b68'), (1, '#8c8995')], v)
    if lit:                                                       # the light of the vortex on what is wet, less with every step away from it
        g = lit * np.exp(-z / 5.5) * smooth(9, 2, np.abs(x)) * (.55 + .9 * v)
        rgb = rgb * (1 + .25 * g[..., None]) + np.array([92, 66, 190]) * (.85 * g)[..., None]
    im = image(rgb, on * 255.0)
    m = Mesh('rlk:door/stones', *D.MODEL['stones'], (n, n))
    hi, lo = .012, WATER - .10
    m.box((-SPAN / 2, hi, 0), (SPAN / 2, hi, SPAN), {'up': (0, 0, n, n)})
    for d, side, ax in ((1, 'south', 0), (-1, 'north', 0), (1, 'east', 1), (-1, 'west', 1)):
        e = on & ~np.roll(on, -d, ax)
        e = e if ax == 0 else e.T
        for j in range(n):
            row, i = e[j], 0
            while i < n:
                if not row[i]:
                    i += 1
                    continue
                i0 = i
                while i < n and row[i]:
                    i += 1
                at = (j + (d > 0)) / 16
                px = (i0, j, i, j + 1) if ax == 0 else (j, i0, j + 1, i)
                if ax == 0:
                    m.box((i0 / 16 - SPAN / 2, lo, at), (i / 16 - SPAN / 2, hi, at), {side: px})
                else:
                    m.box((at - SPAN / 2, lo, i0 / 16), (at - SPAN / 2, hi, i / 16), {side: px})
    return im, m.model()


def paving(name):
    """flagstones of the road behind the gate, 16 x 16 blocks round their place: broken plates that nearly touch, a few gone, the earth shows between them"""
    _n, px, _h, pz, _k, _y = next(q for q in D.THINGS if q[0] == name)
    n = 16 * SPAN
    z, x = (np.mgrid[0:n, 0:n] + .5) / 16 + np.array([pz - 8, px - 8])[:, None, None]
    # how far from the middle of the road, over the width of its flagged part
    g = np.full((19, 19), 9.0)
    for i in range(19):
        for j in range(19):
            pl = T.path_lat(math.floor(px - 9 + j), math.floor(pz - 9 + i))
            if pl:
                g[i, j] = abs(pl[0]) - D.paved(pz - 9 + i + .5, pl[1])
    u, w = x - (px - 9) - .5, z - (pz - 9) - .5
    i, j = np.clip(w.astype(int), 0, 17), np.clip(u.astype(int), 0, 17)
    fu, fw = u - j, w - i
    side = (g[i, j] * (1 - fu) + g[i, j + 1] * fu) * (1 - fw) + (g[i + 1, j] * (1 - fu) + g[i + 1, j + 1] * fu) * fw
    # the plates: cells round scattered points of the whole map (both sheets meet without a seam)
    q = 1.15
    ci, cj = np.floor(z / q).astype(int), np.floor(x / q).astype(int)
    wz, wx = z + .10 * np.sin(x * 5.1 + z * 2.3), x + .10 * np.sin(z * 4.7 - x * 1.9)
    d1, d2, own = np.full((n, n), 99.0), np.full((n, n), 99.0), np.zeros((n, n, 2), int)
    h = np.vectorize(lambda *v: T.mix(*map(int, v)))
    for a in (-1, 0, 1):
        for b in (-1, 0, 1):
            ii, jj = ci + a, cj + b
            cz, cx = (ii + .16 + .68 * h(ii, jj, 311)) * q, (jj + .16 + .68 * h(ii, jj, 313)) * q
            d = np.hypot(wz - cz, wx - cx)
            closer = d < d1
            d2 = np.where(closer, d1, np.minimum(d2, d))
            own = np.where(closer[..., None], np.stack([ii, jj], -1), own)
            d1 = np.where(closer, d, d1)
    k = h(own[..., 0], own[..., 1], 317)
    mid = np.zeros((n, n))
    for c in {tuple(c) for c in own.reshape(-1, 2)}:              # a plate lies whole or not at all: by where its middle is
        m = (own == c).all(-1)
        mid[m] = side[m].mean()
    on = (d2 - d1 > .085 + .05 * k) & (mid < .10 + .5 * (k - .5)) & (k > .07)
    v = .50 + .22 * (k - .5) + .40 * (fbm(n, n, 371, (20, 20), 5) - .5) + .10 * (np.random.default_rng(373).random((n, n)) - .5) - .22 * smooth(.17, .09, d2 - d1)
    lift = on & ~np.roll(on, 1, 0)
    return image(ramp([(0, '#25252b'), (.35, '#47474e'), (.65, '#72727a'), (1, '#a5a5ac')], v + .10 * lift), on * 255.0)


def lantern_off(im):
    """the paper lantern of the arena with no flame in it"""
    a = np.asarray(im.convert('RGB')).astype(float)
    y = a @ np.array([.30, .59, .11]) / 255
    return image(ramp([(0, '#131216'), (.45, '#3a3634'), (1, '#8d857a')], y * .95))


def boulder_sheet(lit):
    """64 x 64 px of dark stone, 16 px to the block: beds that flake, worn edges"""
    n = 64
    v = .40 + .60 * (fbm(n, n, 351, (10, 3), 4) - .5) + .34 * (fbm(n, n, 355, (4, 4), 4) - .5) + .07 * (np.random.default_rng(357).random((n, n)) - .5)
    rgb = ramp([(0, '#17161d'), (.35, '#2e2d37'), (.7, '#4c4a57'), (1, '#777482')], v)
    return image(rgb + np.array([15, 9, 34]) * lit * (.3 + v)[..., None])


def boulder(name):
    """a rock: blocks of stone grown into each other, each turned its own way, so that its edges run slanting"""
    seed, size, n = D.BOULDERS[name]
    m = Mesh('rlk:door/boulder', *D.MODEL[name], (64, 64))
    r = np.random.default_rng(seed)
    for k in range(n):
        q = .34 * k / n
        c = (size[0] * r.uniform(-q, q) * 1.6, size[1] * (.30 + r.uniform(-.12, .10)) - .12 * k / n, size[2] * r.uniform(-q, q) * 1.6)
        h = [size[0] * r.uniform(.52, .82), size[1] * r.uniform(.42, .60), size[2] * r.uniform(.52, .82)]
        turn = (r.uniform(-24, 24), r.uniform(0, 180), r.uniform(-24, 24), c)

        def px(w, hh):
            w, hh = min(60, 32 * w), min(60, 32 * hh)
            u, v = r.uniform(0, 64 - w), r.uniform(0, 64 - hh)
            return (u, v, u + w, v + hh)
        m.box([p - e for p, e in zip(c, h)], [p + e for p, e in zip(c, h)], {'south': px(h[0], h[1]), 'north': px(h[0], h[1]), 'east': px(h[2], h[1]), 'west': px(h[2], h[1]), 'up': px(h[0], h[2])}, turn)
    return m.model()


GLYPHS = {'haze': (D.HAZE, 4.0, lambda: haze(False)), 'haze_n': (D.HAZE + 1, 4.0, lambda: haze(True)), 'spill': (D.HAZE + 2, 20.0, spill)}     # name -> (code point, height in blocks at scale 1, its picture)


# ------------------------------------------------------------------ files
def files():
    out = {}

    def js(path, d):
        out[path] = json.dumps(d, separators=(',', ':')) + '\n'

    def item(name, model, tints=None):
        js(f'rlk/items/{name}.json', {'model': {'type': 'minecraft:model', 'model': f'rlk:item/{model}', **({'tints': tints} if tints else {})}})
    card = [{'type': 'minecraft:constant', 'value': CARD}]

    # what the vortex lights: custom_model_data floats[0] = 0 (it burns) .. D.FADE (it is gone) picks one of the sheets <tex>, <tex>_1 .. <tex>_<steps> (stones and rocks lose far less than the gate)
    for tex, paint, steps in (('torii', sheet, D.FADE), ('stones', lambda k: stones(k)[0], 3), ('boulder', boulder_sheet, 3)):
        for i in range(steps + 1):
            out[f'rlk/textures/door/{tex}{f"_{i}" * (i > 0)}.png'] = paint(1 - i / steps)

    def lit(name, d, tex, steps):
        js(f'rlk/models/item/door/{name}.json', d)
        for i in range(1, steps + 1):
            js(f'rlk/models/item/door/{name}_{i}.json', {'parent': f'rlk:item/door/{name}', 'textures': {'t': f'rlk:door/{tex}_{i}', 'particle': f'rlk:door/{tex}_{i}'}})
        one = lambda n: {'type': 'minecraft:model', 'model': f'rlk:item/door/{n}'}
        js(f'rlk/items/door/{name}.json', {'model': {'type': 'minecraft:range_dispatch', 'property': 'minecraft:custom_model_data', 'index': 0,
                                                     'entries': [{'threshold': round(D.FADE * i / steps, 2), 'model': one(f'{name}_{i}')} for i in range(1, steps + 1)], 'fallback': one(name)}})
    lit('torii', gate_mesh().model(), 'torii', D.FADE)
    lit('torii_m', gate_mesh(True).model(), 'torii', D.FADE)
    lit('stones', stones(0)[1], 'stones', 3)
    for name in D.BOULDERS:
        lit(name, boulder(name), 'boulder', 3)
    for name in ('road_a', 'road_b'):
        out[f'rlk/textures/door/{name}.png'] = paving(name)
        js(f'rlk/models/item/door/{name}.json', {'textures': {'t': f'rlk:door/{name}', 'particle': f'rlk:door/{name}'}, 'elements': [
            {'from': [-16, 8.09, -16], 'to': [32, 8.09, 32], 'faces': {'up': {'uv': [0, 0, 16, 16], 'texture': '#t'}}}]})
        item(f'door/{name}', f'door/{name}')
    out['rlk/textures/door/small.png'] = small()
    out['rlk/textures/door/flowers.png'] = flower_sheet()
    out['rlk/textures/door/flame.png'] = flame()
    js('rlk/textures/door/flame.png.mcmeta', {'animation': {'width': 8, 'height': 16, 'frametime': 4, 'frames': [0, 1, 2, 1, 3, 2, 0, 3], 'interpolate': True}})
    for name, rows in CANDLES.items():
        js(f'rlk/models/item/door/{name}.json', candle_mesh(rows))
        item(f'door/{name}', f'door/{name}', card)
    out['rlk/textures/door/shrubs.png'] = shrubs()
    for name, d in (('hokora', shrine()), ('petals', petals()), ('shrub_a', shrub(0)), ('shrub_b', shrub(1))):
        js(f'rlk/models/item/door/{name}.json', d)
        item(f'door/{name}', f'door/{name}', card if name == 'hokora' else None)
    for name in GROUPS:                                           # (two models in one item: what is cut out is drawn first, the soft light over it)
        light = name.replace('flowers', 'shine')
        js(f'rlk/models/item/door/{name}.json', flowers(name))
        out[f'rlk/textures/door/{light}.png'], d = shine(name)
        js(f'rlk/models/item/door/{light}.json', d)
        js(f'rlk/items/door/{name}.json', {'model': {'type': 'minecraft:composite', 'models': [{'type': 'minecraft:model', 'model': f'rlk:item/door/{q}', 'tints': card} for q in (name, light)]}})
    out['rlk/textures/block/leaves_night.png'] = leaves()
    js('rlk/textures/block/leaves_night.png.mcmeta', {'texture': {'mipmap_strategy': 'dark_cutout'}})
    js('rlk/models/block/door/leaves.json', {'parent': 'minecraft:block/cube_all', 'textures': {'all': 'rlk:block/leaves_night'}})
    js('minecraft/blockstates/mangrove_leaves.json', {'variants': {f'distance={i}': {'model': 'rlk:block/door/leaves' if i == 6 else 'minecraft:block/mangrove_leaves'} for i in range(1, 8)}})
    # a lantern that does not burn yet: the purpur block (none stands on this map)
    out['rlk/textures/block/field_lantern_off.png'] = lantern_off(lantern())
    js('rlk/models/block/door/lantern_off.json', {'parent': 'minecraft:block/cube_all', 'textures': {'all': 'rlk:block/field_lantern_off'}})
    js('minecraft/blockstates/purpur_block.json', {'variants': {'': {'model': 'rlk:block/door/lantern_off'}}})
    # the water, the hollow under it
    top = 16 * D.WATERLINE
    for k in range(RIPPLES):
        out[f'rlk/textures/block/door_water_{k}.png'] = water(k)
        js(f'rlk/textures/block/door_water_{k}.png.mcmeta', {'animation': {'frametime': 5, 'interpolate': True}})
        js(f'rlk/models/block/door/water_{k}.json', {'ambientocclusion': False, 'textures': {'t': {'sprite': f'rlk:block/door_water_{k}', 'force_translucent': True}, 'particle': f'rlk:block/door_water_{k}'},
                                                     'elements': [{'from': [0, top, 0], 'to': [16, top, 16], 'faces': {'up': {'texture': '#t'}}}]})
    js('minecraft/blockstates/blue_stained_glass.json', {'variants': {'': [{'model': f'rlk:block/door/water_{k}'} for k in range(RIPPLES)]}})
    out['rlk/textures/block/door_deep.png'] = Image.new('RGB', (16, 16), WATERY)
    js('rlk/models/block/door/deep.json', {'ambientocclusion': False, 'textures': {'all': 'rlk:block/door_deep', 'particle': 'rlk:block/door_deep'}, 'elements': [
        {'from': [0, 0, 0], 'to': [16, 16, 16], 'shade_direction_override': 'up', 'light_emission': 15, 'faces': {f: {'texture': '#all', 'cullface': f} for f in ('down', 'up', 'north', 'south', 'west', 'east')}}]})
    js('minecraft/blockstates/dark_prismarine.json', {'variants': {'': {'model': 'rlk:block/door/deep'}}})
    y = np.broadcast_to(np.arange(16)[:, None], (16, 16)) / 15
    out['rlk/textures/block/door_shore.png'] = image(ramp([(.15, '#241c40'), (.4, '#25275a'), (1, WATERY)], y)).convert('RGB')
    four = ('north', 'south', 'west', 'east')
    js('rlk/models/block/door/shore.json', {'ambientocclusion': False, 'textures': {'top': 'minecraft:block/deepslate_top', 'side': 'minecraft:block/deepslate', 'in': 'rlk:block/door_shore', 'particle': 'minecraft:block/deepslate'}, 'elements': [
        {'from': [0, top, 0], 'to': [16, 16, 16], 'faces': {'up': {'texture': '#top', 'cullface': 'up'}, **{f: {'texture': '#side', 'uv': [0, 0, 16, 16 - top], 'cullface': f} for f in four}}},
        {'from': [0, 0, 0], 'to': [16, top, 16], 'shade_direction_override': 'up', 'light_emission': 15, 'faces': {'down': {'texture': '#in', 'cullface': 'down'}, **{f: {'texture': '#in', 'uv': [0, 16 - top, 16, 16], 'cullface': f} for f in four}}}]})
    js('minecraft/blockstates/prismarine_bricks.json', {'variants': {'': {'model': 'rlk:block/door/shore'}}})
    fonts = []
    for name, (code, blocks, draw) in GLYPHS.items():
        im = draw()
        im.putpixel((im.width - 1, 0), (255, 255, 255, 1))           # the glyph is as wide as its picture: it stays in the middle
        out[f'rlk/textures/font/door/{name}.png'] = im
        h = round(blocks / .025)
        fonts.append({'type': 'bitmap', 'file': f'rlk:font/door/{name}.png', 'ascent': h // 2 - 2, 'height': h, 'chars': [chr(code)]})
    js('rlk/font/door.json', {'providers': fonts})
    return out


def write(root, new):
    """writes what differs; returns how many files changed"""
    changed = 0
    for path, d in new.items():
        if isinstance(d, Image.Image):
            buf = io.BytesIO()
            d.save(buf, 'PNG', optimize=True)
            b = buf.getvalue()
        else:
            b = d.encode('utf-8')
        p = root / path
        if not p.is_file() or p.read_bytes() != b:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(b)
            changed += 1
    return changed


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--resourcepack', type=Path, required=True)
    root = ap.parse_args().resourcepack / 'assets'
    assert root.is_dir(), root
    new = files()
    changed = write(root, new)
    # (files of an older build of this list; the pictures of the items go on the item atlas)
    for d in ('rlk/items/door', 'rlk/models/item/door', 'rlk/textures/door', 'rlk/models/block/door', 'rlk/textures/font/door'):
        for p in sorted((root / d).glob('*')):
            if p.is_file() and p.relative_to(root).as_posix() not in new:
                p.unlink()
    atlas = root / 'minecraft/atlases/items.json'
    j = json.loads(atlas.read_text(encoding='utf-8'))
    mine = [{'type': 'minecraft:single', 'resource': 'rlk:' + p[len('rlk/textures/'):-4]} for p in new if p.startswith('rlk/textures/door/') and p.endswith('.png')]
    rest = [q for q in j['sources'] if not str(q.get('resource', '')).startswith('rlk:door/')]
    if j['sources'] != rest + mine:
        j['sources'] = rest + mine
        atlas.write_text(json.dumps(j, indent=2), encoding='utf-8')
        changed += 1
    print(f'field_door_rp: {len(new)} files ({changed} changed)')


if __name__ == '__main__':
    main()
