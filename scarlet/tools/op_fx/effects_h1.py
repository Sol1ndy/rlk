"""The effects of the last fight (tools/story/scene_h1.py, 0 .. 250). Lives in ticks, sizes in blocks. An effect is seen from the tick after its call on.

name          place                        direction        lives   what it takes up, how to use it
h1_thrust     the middle of the vortex     to his breast    7       the steel of 라이덴's great sword out of a vortex, its edge aslant: all out (3.4) 3 ticks after the call, back in it 7 after
h1_flat       the same                     the same         7       the same lying flat, for the lens over the ring
h1_hold       the same                     the same         13      one that is held: out for 6 ticks, it presses on by a hand's breadth, then goes back
h1_last       the same                     the same         34      her last thrust: out 3 ticks after the call, driven on 10 after; from 20 on it trembles
h1_mouth      the same                     the same         4       lightning at the edge of a vortex when steel goes through it, 1.5 across, small
h1_out        the middle of the vortex     away from it     6       its edge torn out into rags by somebody who comes through it, 1.4 to 3 across; the call is seen a tick later, with him
h1_in         the same                     into it          6       the same drawn in behind somebody who has gone into it
h1_sweep      her breast                   north            3       the way of the great sword in a wide cut over the water, from her left to her right: a few threads close behind its point, 4.5 from her
h1_back       the same                     the same         3       the same from her right to her left
h1_down       his shoulders                east             3       the way of his blade from over his head down before him: the same threads, 2.1 from him
h1_petal      the point of 홍련's blade     any              13      two handfuls of petals torn off by her cut: they part and sink; one call a tick along the way of the blade

The steel is a model of its own (rlk:op/fx/h1_steel): that of the rig (raiden/p3/blade) carries the handle, which would stand out behind the vortex.
"""
import math

import numpy as np
import skill_fx_paint as SP

from . import mesh, paint
from .card import glyph, item, turn
from .effects import fx
from .effects_c2 import lay, twigs
from .paint import canvas, flesh, many

FIRST = 0xE900                                                # this file's 256 characters
LONG = 3.4


def family(row, stem, n, w, h=None, first=0):
    """n pictures <stem>_0 ... from character `first` of the row of 16 on"""
    paint.block(FIRST + 16 * row + first)
    return many(stem, n, w, h)


# ---------------------------------------------------------------------------------------------------------------- the steel
# its outline as the rig has it (raiden3_pose.mjs, STEEL): how far from the point, back, edge. Towards the vortex it goes on straight
OUTLINE = ((0.0, -0.53, -0.47), (0.22, -0.50, -0.06), (0.47, -0.35, 0.16), (0.72, -0.26, 0.28), (0.97, -0.19, 0.33), (1.22, -0.16, 0.31), (1.72, -0.12, 0.24), (2.22, -0.12, 0.19), (2.80, -0.16, 0.18), (3.40, -0.17, 0.18))
THICK = 0.035


def steel(s, v, kind, _k):
    """the flat of the blade from the back (v 0) to the edge (1): dark steel, a black groove between two threads of gold near the vortex, the edge ground bright; kind 1: the back itself"""
    s, v = np.broadcast_arrays(s, v)
    grain = paint.fbm(9010, s * 3.0, v * 9 + 4, 3)
    base = np.array([0.36, 0.37, 0.45])[None, None] * (0.80 + 0.42 * grain[..., None])
    if kind == 1:
        return base * 0.62, np.ones(s.shape)
    ground = SP.sstep(0.70, 0.78, v + 0.05 * (grain - 0.5))
    rgb = base * (1 - ground[..., None]) + np.array([0.80, 0.82, 0.92])[None, None] * (0.86 + 0.18 * grain[..., None]) * ground[..., None]
    rgb = np.where((v > 0.965)[..., None], np.array([0.97, 0.97, 1.0]), rgb)
    near = SP.sstep(1.05, 1.25, s)
    groove = near * SP.sstep(0.26, 0.29, v) * SP.sstep(0.46, 0.43, v)
    thread = near * (SP.sstep(0.20, 0.23, v) * SP.sstep(0.29, 0.26, v) + SP.sstep(0.43, 0.46, v) * SP.sstep(0.52, 0.49, v))
    rgb = rgb * (1 - groove[..., None]) + np.array([0.09, 0.07, 0.12]) * groove[..., None]
    rgb = rgb * (1 - 0.8 * thread[..., None]) + np.array([0.78, 0.60, 0.30]) * 0.8 * thread[..., None]
    return rgb, np.ones(s.shape)


def _quads():
    """x to the left, y up (the back; the edge looks down), z ahead: from the plane of the vortex (0) to the point (LONG)"""
    out = []
    for (a, b0, e0), (c, b1, e1) in zip(OUTLINE, OUTLINE[1:]):
        z0, z1 = LONG - a, LONG - c
        for x in (THICK, -THICK):                             # the two flats lean together at the edge
            out.append(((x, -b0, z0), (x, -b1, z1), (x * 0.1, -e1, z1), (x * 0.1, -e0, z0), a, c, 0))
        out.append(((THICK, -b0, z0), (THICK, -b1, z1), (-THICK, -b1, z1), (-THICK, -b0, z0), a, c, 1))
    return out


_faces, _draw = mesh.patches(_quads(), 96, steel, 320)
mesh.model('h1_steel', 'h1_steel', _faces)
mesh.SHEETS['h1_steel'] = lambda: _draw(1)


def blade(keys, life, roll):
    """keys: (age, how much of it is out)"""
    s = mesh.SCALE['h1_steel']
    return item([(t, dict(**({'p': 'h1_steel', 'q': turn('z', roll)} if not t else {}), s=(s, s, s * max(0.02, k)))) for t, k in keys], life, view=4)


OUT = ((0, 0.03), (2, 1.0), (3, 0.98), (4, 0.94), (7, 0.02))


@fx('h1_thrust', 'the great sword out of a vortex and back')
def h1_thrust():
    return [blade(OUT, 7, 34)]


@fx('h1_flat', 'the same, flat')
def h1_flat():
    return [blade(OUT, 7, 78)]


@fx('h1_hold', 'the same, held on it')
def h1_hold():
    return [blade(((0, 0.03), (2, 1.0), (3, 0.96), (5, 1.0), (7, 0.99), (9, 0.94), (13, 0.02)), 13, 30)]


@fx('h1_last', 'her last thrust')
def h1_last():
    return [blade(((0, 0.03), (2, 1.0), (3, 0.96), (8, 0.95), (10, 1.04), (12, 1.02), (19, 1.02), (20, 1.0), (21, 1.03), (22, 1.0), (23, 1.03), (24, 1.0), (26, 1.02), (34, 0.9)), 34, 8)]


# ---------------------------------------------------------------------------------------------------------------- lightning at the edge of a vortex
for _j in range(2):
    @family(_j, 'h1_rim' + 'ab'[_j], 4, 144)
    def _rim(k, w, h, j=_j):
        """three short arms from the edge of the hole outwards, the middle free"""
        rnd, c = SP.Rng(9100 + 31 * k), w / 2
        cv = canvas(w, h, 9100 + k + 40 * j)
        a0 = rnd(0, 6.283)
        for i in range(4):
            a = a0 + (i + rnd(-0.3, 0.3)) * 6.283 / 4
            r0, r1 = c * rnd(0.20, 0.34), c * rnd(0.60, 0.95)
            b = a + rnd(-0.5, 0.5)
            pts = SP.jag((c + r0 * math.cos(a), c + r0 * math.sin(a)), (c + r1 * math.cos(b), c + r1 * math.sin(b)), 0.2, rnd, 4)
            if j == 0:
                lay(cv, pts, 1.3, 0.5, 0, 1, twigs(rnd, pts, 2, 20, 0.25, 0.8, 0.3), glow=1.3, tip=0.3)
            elif i % 2 == 0:
                lay(cv, pts, 0.8, 0.4, 0.2, 0.9, glow=0.8, tip=0.3)
        return flesh(cv, 0.2 * (j == 0)).rgba()


@fx('h1_mouth', 'lightning at the edge of a vortex')
def h1_mouth():
    return dict(looks=[[glyph([(0, dict(p=f'h1_rima_{i}', s=1.5, at=(0, 0, 0.12))), (2, dict(p=f'h1_rimb_{i}', s=1.7)), (4, dict(a=0.5))], 4, view=3)] for i in range(4)])


# ---------------------------------------------------------------------------------------------------------------- petals of her cut
@fx('h1_petal', 'petals torn off by her cut')
def h1_petal():
    def one(i, x, y, late):                                   # (turned to the lens: x to the right of the picture)
        return glyph([(0, dict(p=f'c2_petal_{i % 6}', s=0.40, a=0.95, at=(0, 0, 0))), (3, dict(s=0.60, at=(x * 0.6, y * 0.6, 0.05))), (7, dict(at=(x, y - 0.12, 0.05), q=turn('z', 70))), (11 + late, dict(s=0.5, a=0.12, at=(1.25 * x, y - 0.50, 0.05), q=turn('z', 120)))],
                     11 + late, bb='center', view=3)
    return dict(looks=[[one(2 * j, 0.42, 0.26, 2), one(2 * j + 1, -0.34, -0.04, 0)] for j in range(3)])


# ---------------------------------------------------------------------------------------------------------------- somebody goes through a vortex
DEEP = ((0.0, (0x1A, 0x10, 0x34)), (0.35, (0x44, 0x2C, 0x8E)), (0.7, (0x84, 0x64, 0xE0)), (1.0, (0xCE, 0xBA, 0xFF)))      # the colours of the vortices of the fight


@family(2, 'h1_rag', 4, 144)
def _rag(k, w, h):
    """rags of it: bent tongues from a free middle outwards, dark at the root"""
    rnd, c = SP.Rng(9300 + 17 * k), w / 2
    cv = canvas(w, h, 9300 + k, DEEP)
    for i in range(34):
        a, r0, r1 = i * 6.283 / 34 + rnd(-0.12, 0.12), c * rnd(0.40, 0.58), c * rnd(0.62, 0.98)
        pts = [(c + r * math.cos(a + 0.55 * u), c + r * math.sin(a + 0.55 * u)) for u, r in ((u, r0 + (r1 - r0) * u) for u in (0, 0.25, 0.5, 0.75, 1.0))]
        cv.stroke(pts, [rnd(2.4, 5.5), rnd(3.0, 6.5), rnd(2.4, 4.6), 1.6, 0.25], 0.94, rnd(0.05, 0.45) if i % 3 else rnd(0.6, 0.95))
    return cv.rgba()


def rags(i, sizes, zs):
    return glyph([(0, dict(p=f'h1_rag_{i}', s=sizes[0], a=0.95, at=(0, 0, zs[0]))), (2, dict(s=sizes[1], at=(0, 0, zs[1]), q=turn('z', 40))), (4, dict(s=sizes[2], a=0.7, at=(0, 0, zs[2]), q=turn('z', 65))), (6, dict(s=sizes[2] * 1.06, a=0.1, at=(0, 0, zs[2] * 1.1), q=turn('z', 80)))], 6, view=3)


@fx('h1_out', 'rags of a vortex torn out by somebody who comes through')
def h1_out():
    return dict(looks=[[rags(i, (1.3, 2.4, 2.9), (0.05, 0.30, 0.45)), rags(i + 1, (0.8, 1.6, 2.0), (0.15, 0.75, 1.10))] for i in (0, 2)])


@fx('h1_in', 'rags of a vortex drawn in behind somebody')
def h1_in():
    return dict(looks=[[rags(i, (2.4, 1.7, 0.9), (-0.35, -0.12, 0.02)), rags(i + 1, (1.9, 1.2, 0.6), (-0.70, -0.25, -0.02))] for i in (0, 2)])


# ---------------------------------------------------------------------------------------------------------------- the ways of the blades
def arc(k, w, h, left):
    """a piece of a ring close behind a point: a few threads near each other, thin at their beginning, broad and torn at the head on the right (left: on the left). 0 1: whole, 2 3: what is left of it a moment later"""
    rnd, late = SP.Rng(9400 + 11 * k), k > 1
    cv = canvas(w, h, 9400 + k)
    for j in range(4 if late else 6):
        r = w / 2 * (0.985 - 0.045 * rnd(0, 1) ** 1.4)
        a0, a1 = math.pi * (1 - rnd(0.45, 0.70) - 0.06 * late), math.pi * (1 - rnd(0.78, 0.94))
        n = 18
        pts = [(w / 2 + r * math.cos(a0 + (a1 - a0) * i / n), h - 1 - r * math.sin(a0 + (a1 - a0) * i / n)) for i in range(n + 1)]
        top = rnd(0.5, 1.7) * (0.55 if late else 1)
        cv.stroke(pts if not left else [(w - 1 - x, y) for x, y in pts], [0.2 + top * (i / n) ** 0.8 * min(1, (n - i) / 2 + 0.1) for i in range(n + 1)], 0.85 if not late else 0.55, rnd(0.6, 1.0))
    return cv.rgba()


for _i, _s in enumerate('rl'):
    @family(3 + _i, 'h1_arc' + _s, 4, 256, 128)
    def _arc(k, w, h, left=_s == 'l'):
        return arc(k, w, h, left)


def way(r, stem, **kw):
    return [glyph([(0, dict(p=stem + '_0', s=(2 * r, r), a=0.8, **kw)), (1, dict(p=stem + '_2', a=0.55)), (3, dict(a=0.1))], 3, flat='q' not in kw, view=3)]


@fx('h1_sweep', 'the way of the great sword, from her left to her right')
def h1_sweep():
    return way(4.5, 'h1_arcr', at=(0, 0, 2.25))


@fx('h1_back', 'the same back')
def h1_back():
    return way(4.5, 'h1_arcl', at=(0, 0, 2.25))


@fx('h1_down', 'the way of his blade from over his head')
def h1_down():
    a = math.radians(72)
    return way(2.1, 'h1_arcr', at=(1.05 * math.sin(a), 1.05 * math.cos(a), 0), q=turn('z', -72))
