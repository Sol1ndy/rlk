"""The effects of the words in the armour (tools/story/scene_f2.py, scene f, 200 .. 1290): small things break off her armour and go under. Nothing here shines. Lives in ticks, sizes in blocks.

name          place                        direction        lives   what it is, how to use it
f2_piece      where the piece breaks off,  its outer face   98      a torn piece of the armour, three laths with a gilded edge and the ends of a red cord: it hangs by a thread for 8 ticks, falls (it is on the water
              PIECE_UP over the water      looks there              at 18), rocks, lies there to 36 and goes under slowly, one corner first; the last of it is gone at about 90
f2_under      on the water, where it lies  the same         100     its dark shape under the water: call it when the piece begins to go under (36); it grows dim and blurred and drifts away
f2_lath       where the lath breaks off    any              30      one lath: it turns over as it falls 2.4 b, strikes the water at 11 and is gone
f2_ring       on the water                 any              26      one thin ring, not closed everywhere, that runs out to 2.2 across: something small has touched the water
"""
import math

import numpy as np

from . import mesh, paint
from .card import FLAT, glyph, item, qmul, turn
from .effects import fx
from .paint import SP, many

FIRST = 0xE800                                                # this file's 256 characters
PIECE_UP = 2.0                                                # f2_piece: so high over the water it breaks off

# ---------------------------------------------------------------------------------------------------------------- the piece, a model
LATH, WIDE, BOW, STEP = 0.205, 0.96, 0.13, 0.185              # a lath: how high, how long, how far its middle stands out; from one to the next
NC = 6                                                        # flat parts of a lath from end to end
DARK, SHELL, LIGHT = np.array((58, 50, 82)), np.array((126, 108, 164)), np.array((178, 160, 214))      # the armour's own colours: inside, lacquer, lit edge
GOLD, GILT, RED, WINE = np.array((186, 138, 60)), np.array((230, 192, 112)), np.array((132, 40, 56)), np.array((84, 26, 44))


def bow(x, y, z=0.0):
    """a place on the piece: it is bent round an upright axis, and each lath leans out a little at its foot"""
    return (x, y, BOW * (1 - (2 * x / WIDE) ** 2) + z)


def laths(n, torn):
    """quads of n laths one below the other; torn: the first is broken off at both ends, the second at one"""
    out = []
    for i in range(n):
        top = (n / 2 - i) * STEP
        a, b = -WIDE / 2, WIDE / 2
        if torn:
            a, b = ((a + 0.27, b - 0.30), (a + 0.13, b), (a, b - 0.05))[i]
        for j in range(NC):
            x0, x1 = a + (b - a) * j / NC, a + (b - a) * (j + 1) / NC
            ragged = lambda x: 0.035 * math.sin(31 * x + i) if torn and i == 0 else 0.0
            up, low = -0.012 + 0.012 * i, 0.020 + 0.012 * i
            out.append((bow(x0, top + ragged(x0), up), bow(x1, top + ragged(x1), up), bow(x1, top - LATH, low), bow(x0, top - LATH, low), x0, x1, ('lath', i, n)))
    return out


def cords():
    """the red cord between the laths: two ends of it hang out"""
    out = []
    for x, y, dx, n, k in ((0.20, 0.30, 0.10, 3, 0), (-0.24, 0.10, -0.15, 3, 1), (0.31, -0.24, 0.05, 2, 2)):
        for i in range(n):
            p, q = (x + dx * i / n + 0.02 * math.sin(5 * i + k), y - 0.12 * i), (x + dx * (i + 1) / n + 0.02 * math.sin(5 * i + 5 + k), y - 0.12 * (i + 1))
            h = 0.013
            out.append((bow(p[0] - h, p[1], 0.05), bow(p[0] + h, p[1], 0.05), bow(q[0] + h, q[1], 0.055 + 0.02 * i), bow(q[0] - h, q[1], 0.055 + 0.02 * i), i, i + 1, ('cord', k, n)))
    return out


def painted(s, v, kind, _k):
    what, i, n = kind
    if what == 'cord':
        twist = (np.sin(s * 19 + i) > 0)[..., None]
        return np.where(twist, RED, WINE) / 255, np.ones(s.shape)
    lit = 0.62 + 0.38 * np.cos(2.2 * s + 0.35)                # it is bent: the light comes from its left
    grain = SP.value(771 + i, s * 26, v * 5) - 0.5
    rgb = (SHELL * (lit * (1.02 - 0.30 * v) + 0.10 * grain)[..., None])
    rgb = np.where((v < 0.13)[..., None], LIGHT * lit[..., None], rgb)
    rgb = np.where((v > 0.90)[..., None], DARK, rgb)
    if i == n - 1:                                            # the last lath has the gilded edge
        rgb = np.where(((v > 0.70) & (v < 0.93))[..., None], np.where((v < 0.76)[..., None], GILT, GOLD) * (0.7 + 0.3 * lit)[..., None], rgb)
    cut = SP.value(790 + i, s * 9 + 4, v * 3)                 # old cuts in the lacquer
    rgb = np.where(((cut > 0.80) & (v > 0.16) & (v < 0.68))[..., None], DARK * 1.15, rgb)
    for x in (-0.30, 0.0, 0.30):                              # the cord that ties lath to lath
        rgb = np.where(((np.abs(s - x) < 0.016) & (v > 0.18) & (v < 0.62))[..., None], np.where((np.sin(v * 40) > 0)[..., None], RED, WINE), rgb)
    return np.clip(rgb / 255, 0, 1), np.ones(s.shape)


for _name, _quads in (('f2_piece', laths(3, True) + cords()), ('f2_lath', laths(1, False))):
    _faces, _sheet = mesh.patches(_quads, 40, painted, width=128)
    mesh.SHEETS[_name] = lambda s=_sheet: s(1)
    mesh.model(_name, _name, _faces)


# ---------------------------------------------------------------------------------------------------------------- pictures
paint.block(FIRST)


@many('f2_deep', 1, 48, 48)
def _deep(_k, w, h):
    """the shape of the piece under the water, darker than the water: no edge"""
    y, x = np.mgrid[0:h, 0:w]
    X, Y = (x + 0.5) / w - 0.5, (y + 0.5) / h - 0.5
    X, Y = X + 0.02 * np.sin(9 * Y + 4), Y + 0.02 * np.sin(8 * X + 2)
    d = 0.27 * (((np.abs(X) / 0.33) ** 3 + (np.abs(Y + 0.25 * X * X) / 0.22) ** 3) ** (1 / 3) - 1)
    a = np.clip(0.5 - d / 0.15, 0, 1)
    a = a * a * (3 - 2 * a) * 0.38
    out = np.zeros((h, w, 4), np.uint8)
    out[..., :3] = (22, 52, 92)
    out[..., 3] = np.round(a * 255)
    return out


@many('f2_ring', 2, 64, 64)
def _ring(k, w, h):
    """a thin line of light on a small wave, broken in some places"""
    y, x = np.mgrid[0:h, 0:w]
    X, Y = (x + 0.5) / w * 2 - 1, (y + 0.5) / h * 2 - 1
    r, a = np.hypot(X, Y), np.arctan2(Y, X)
    line = 0.88 + 0.025 * np.sin(3 * a + k) + 0.012 * np.sin(7 * a + 2 * k)
    there = np.clip(0.55 + 0.75 * np.sin(2 * a + 0.8 + 1.7 * k) + 0.4 * np.sin(5 * a + k), 0, 1)
    v = np.clip(1 - np.abs(r - line) / 0.045, 0, 1) * there
    out = np.zeros((h, w, 4), np.uint8)
    out[..., :3] = (206, 236, 246)
    out[..., 3] = np.round(np.where(v > 0.25, 90 + 120 * v, 0))
    return out


# ---------------------------------------------------------------------------------------------------------------- the effects
def hang(deg):                                                # upright, turned over its upper edge
    return qmul(turn('x', deg), turn('z', 0))


@fx('f2_piece', 'a torn piece of the armour comes loose, lies on the water and goes under')
def f2_piece():
    k = mesh.SCALE['f2_piece']
    lie = lambda tip, side, yaw=0: qmul(qmul(turn('y', yaw), turn('x', -90 + tip)), turn('y', side))      # on its back, `tip` its upper edge raised, `side` rolled
    keys = [(0, dict(p='f2_piece', s=k, at=(0, 0, 0), q=turn('z', 4)))]
    for t, z, x in ((2, 13, -4), (4, 21, -9), (6, 17, -6), (8, 24, -12)):            # by one thread
        keys.append((t, dict(q=qmul(turn('z', z), turn('x', x)), at=(0.012 * t, -0.012 * t, 0.01 * t))))
    for t, u in ((10, 0.1), (12, 0.2), (14, 0.42), (16, 0.72), (18, 1.0)):           # it falls and turns over on its back
        keys.append((t, dict(at=(0.10 + 0.10 * u, -0.10 - (PIECE_UP - 0.17) * u * (0.55 + 0.45 * u), 0.08 + 0.36 * u), q=qmul(turn('y', 34 * u), qmul(turn('z', 24 * (1 - u) + 6 * u), turn('x', -12 - 72 * u))))))
    on = 0.04 - PIECE_UP                                      # it lies on the water: rocks, turns a little
    for t, y, tip, side, yaw in ((20, -0.05, 9, -9, 35), (23, 0.02, -7, 7, 37), (27, -0.015, 5, -5, 40), (31, 0.01, -3, 3, 43), (36, 0.0, 1, -1, 46)):
        keys.append((t, dict(at=(0.20 + 0.002 * t, on + y, 0.46 + 0.003 * t), q=lie(tip, side, yaw))))
    for t in range(42, 91, 6):                               # and goes under, the corner with the gilded edge last
        u = (t - 36) / 54
        keys.append((t, dict(at=(0.28 + 0.08 * u, on - 0.46 * u ** 1.5, 0.58 + 0.10 * u), q=lie(1 - 30 * u, -1 + 22 * u, 46 + 24 * u))))
    return dict(looks=[[item(keys, 98, view=4)]])


@fx('f2_under', 'the piece under the water: a dark shape that grows dim')
def f2_under():
    lay = lambda y, s, x, z: dict(s=s, at=(x, y, z))
    return dict(looks=[[glyph([(0, dict(p='f2_deep_0', a=0.10, **lay(0.012, 1.0, 0, 0))), (16, dict(a=0.50, **lay(0.012, 1.06, 0.02, 0.03))), (40, dict(a=0.80, **lay(0.012, 1.10, 0.05, 0.07))), (66, dict(a=0.62, **lay(0.012, 1.04, 0.10, 0.14))),
                               (100, dict(a=0.12, **lay(0.012, 0.82, 0.16, 0.24)))], 100, flat=True, view=3)]])


@fx('f2_lath', 'a lath breaks off, turns over as it falls and is gone in the water')
def f2_lath():
    k = mesh.SCALE['f2_lath']
    keys = [(0, dict(p='f2_lath', s=0.9 * k, at=(0, 0, 0)))]
    for t in (2, 4, 6, 8, 10, 12):
        u = t / 11
        keys.append((t, dict(at=(0.30 * u, 0.18 * u - 2.58 * u * u, 0.28 * u), q=qmul(turn('z', -70 * u), turn('x', 200 * u)))))
    keys += [(14, dict(at=(0.33, -2.52, 0.30), q=qmul(turn('z', -88), turn('x', 236))), ), (24, dict(at=(0.35, -2.95, 0.33)))]
    return dict(looks=[[item(keys, 24, view=4)]])


@fx('f2_ring', 'something small has touched the water: one thin ring')
def f2_ring():
    at = dict(at=(0, 0.02, 0))
    return dict(looks=[[glyph([(0, dict(p=f'f2_ring_{i}', s=0.3, a=0.85, **at)), (9, dict(s=1.2, a=0.7)), (26, dict(s=2.2, a=0.12))], 26, flat=True, roll=70 * i, view=3)] for i in (0, 1)])
