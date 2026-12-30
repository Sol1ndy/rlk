"""The effects of the fight that opens scene f (tools/story/scene_f1.py, 0 .. 200): the player against the armour. Lightning and water are drawn with the pictures of effects_c1.py; what stands here is larger, as the armour is.
Lives in ticks, sizes in blocks. An effect is seen from the tick after its call on.

name          place                          direction          lives   what it is
f1_hit        on the water                   any                13      the water a lance throws up, 2.2 high, a ring; lightning runs from the foot over the water to three sides
f1_slam       on the water                   any                14      the great blade falls into it: 1.7 high, foam 2.8 across, a ring of 6.4
f1_slap       on the water                   any                12      the flat of the great hand: low and wide to every side
f1_blow       in the middle of her ring      any                10      lightning breaks out of the ring that is cut: a large star, 6.4 across
f1_out_<n>    STAGE                          any                7       and lines of it to all sides, thrown anew every two ticks: 0 at the blow, 1 three ticks later, 2 six ticks later, fewer
f1_way_<t>    STAGE                          any                1 .. 3  lightning behind the point of the glaive that comes down at the start, as far as it has come in this tick (WAYS)

The last two are worked out from the clips (tools/story/poses.json; after a change: node tools/story/poses.mjs rd p2_f1, av op_f1, then this file again) and turned to the lens of their shot (EYES)."""
import json
import math
from pathlib import Path

import skill_fx_paint as SP

from .card import glyph
from .effects import fx
from .effects_c1 import STAGE, add, dot, jagged, line, mid, mul, ring, size, sub, tossed, unit

CLIPS = json.loads((Path(__file__).resolve().parents[1] / 'story/poses.json').read_text())
HERS = ((0, 440.6), (73, 440.6), (74, 440.0), (108, 440.0), (122, 442.0), (160, 442.6), (176, 440.9), (190, 440.5), (200, 440.5))      # her z, even between two of them (the same table: tools/player_motion/cine/op_f1.mjs)
SUNK = 0.4                                                    # five drums burst: so much lower does the armour hang (the two great hands do not)


def hers(t):
    for (a, p), (b, q) in zip(HERS, HERS[1:]):
        if t <= b:
            return p + (q - p) * max(0.0, (t - a) / (b - a))
    return HERS[-1][1]


def at(who, t, name):
    """a joint of the two clips in the world: who 'av' the player (op_f1), 'rd' 라이덴 (p2_f1); t may lie between two ticks"""
    L = CLIPS[who]['op_f1' if who == 'av' else 'p2_f1'][name]
    i = min(len(L) - 2, int(t))
    r, u, f = mid(L[i], L[i + 1], t - i)
    return (STAGE[0] + r, STAGE[1] + u, 449.5 - f) if who == 'av' else (STAGE[0] - r, STAGE[1] + u - SUNK * (not name.startswith('palm')), hers(t) + f)


def glaive(t, s):
    """a point of her glaive, s blocks from the fist towards the point"""
    a, b = at('rd', t, 'fist'), at('rd', t, 'tip')
    return add(a, mul(unit(sub(b, a)), s))


def touch(t):
    """where his blade and her glaive meet at tick t: the middle between their nearest points"""
    a, b, c, d = at('av', t, 'guard'), at('av', t, 'tip'), at('rd', t, 'fist'), at('rd', t, 'tip')
    return min(((size(sub(p, q)), mid(p, q)) for p in (mid(a, b, i / 40) for i in range(41)) for q in (mid(c, d, j / 80) for j in range(81))), key=lambda v: v[0])[1]


# ---------------------------------------------------------------------------------------------------------------- water
def foam(s, life, a=0.9):
    return glyph([(0, dict(p='foam_0', s=s * 0.35, a=a)), (2, dict(p='foam_1', s=s * 0.7, a=a)), (life // 2, dict(s=s * 0.9, a=a * 0.7)), (life, dict(s=s, a=0.1))], life, floor=0.045, view=3)


def over_water(seed, n, far, life):
    """lightning that runs from a foot over the water: short branches that lie on it, the way they go drawn by lot"""
    rnd, out = SP.Rng(seed), []
    for i in range(n):
        a = 360 * (i + rnd(-0.3, 0.3)) / n
        s = far * rnd(0.7, 1.1)
        out.append(glyph([(0, dict(p=f'c1_twiga_{(seed + i) % 6}', s=(s, s * 0.8), at=(0, 0, 0))), (2, dict(p=f'c1_twigb_{(seed + i) % 6}')), (4, dict(p=None)), (5, dict(p=f'c1_twigb_{(seed + i + 2) % 6}'))][:4 if life > 5 else 2], life, pos=(s / 2 * math.cos(math.radians(a)), 0, s / 2 * math.sin(math.radians(a))),
                         floor=0.07, roll=-a, view=4))
    return out


@fx('f1_hit', 'a lance goes into the water')
def f1_hit():
    look = lambda s, o, k: [tossed('c1_wall', s, 2.3, 1.7, 11, z=-0.15), tossed('c1_drops', o, 1.7, 2.2, 12, z=0.12), foam(2.2, 12), ring(4.4, 16), *over_water(410 + k, 3, 1.5, 7)]
    return dict(looks=[look('r', 'l', 0), look('l', 'r', 5)])


@fx('f1_slam', 'the great blade falls into the water')
def f1_slam():
    return [tossed('c1_wall', 'r', 2.4, 1.25, 10, z=-0.3), tossed('c1_wall', 'l', 1.9, 0.95, 10, z=0.2), tossed('c1_drops', 'r', 1.5, 1.7, 11, z=0.1), foam(2.8, 13), ring(4.4, 12)]


@fx('f1_slap', 'the flat of the great hand comes down on the water')
def f1_slap():
    out = [foam(3.2, 12), ring(4.6, 14), ring(6.4, 20, 0.6)]
    for i, (x, z) in enumerate(((-1.0, 0.2), (0.9, -0.1), (0.1, -0.9), (0.2, 0.8))):
        out.append(tossed('c1_wall', 'rl'[i % 2], 1.9, (1.25, 1.0, 0.95, 0.7)[i], 10 + i % 3, pos=(x, 0, z)))
    return out


# ---------------------------------------------------------------------------------------------------------------- lightning
EYES = dict(low=(277.9, 201.4, 445.2), ring=(278.7, 203.8, 444.5))          # about where the lens stands in the shots
BLOW = 160                                                    # his blade goes into the ring


@fx('f1_blow', 'the ring is cut: lightning breaks out of it')
def f1_blow():
    return dict(looks=[[glyph([(0, dict(p=f'c1_novaa_{i}', s=6.4, at=(0, 0, 0.5))), (2, dict(p=f'c1_novab_{(i + 1) % 3}', s=6.8)), (4, dict(p=f'c1_novab_{(i + 2) % 3}', s=5.6)), (6, dict(p=f'c1_novac_{i}', s=6.6))], 8, bb='center', view=6),
                        glyph([(0, dict(p='c1_stara_2', s=3.0, at=(0, 0, 0.9))), (2, dict(p='c1_starb_4', s=3.4)), (4, dict(p='c1_stara_5', s=2.4)), (6, dict(p='c1_starc_1'))], 8, bb='center', view=6)] for i in range(3)])


OUT = (((-3.6, 2.5, 0.8), (3.1, 2.9, -0.6), (-2.6, -3.4, 1.6), (2.7, -3.3, 1.9), (0.5, 4.3, -0.2), (-4.6, -0.3, 0.4)), ((-2.6, 3.3, 0.4), (3.4, 0.9, 0.7), (-3.3, -3.2, 1.0), (1.2, -3.3, 2.2)), ((-2.9, 1.5, 0.6), (2.0, -3.1, 1.0)))
for _i, _ways in enumerate(OUT):

    @fx(f'f1_out_{_i}', 'lightning out of the cut ring to all sides')
    def _out(i=_i, ways=_ways):
        p, rnd, out = at('rd', BLOW + 1 + 3 * i, 'halo'), SP.Rng(500 + i), []
        for k, d in enumerate(ways):
            q = add(p, d)
            q = (q[0], max(201.05, q[1]), q[2])
            knee = add(mid(p, q, rnd(0.4, 0.6)), mul(unit((-d[1], d[0], rnd(-0.6, 0.6))), 0.16 * size(d) * (-1) ** k))
            out += line([p, knee, q], EYES['ring'], [3 + k % 2, 2 + k % 3], [1.25 - 0.2 * i, 0.95 - 0.15 * i], 3 * k + 5 * i, whole=2)
        return out


BLOWS = ((0.0, 2, 4, 'low'),)          # from, to, in how many stretches
WAYS = []
for _a, _b, _n, _e in BLOWS:
    _ts = [_a + (_b - _a) * _i / _n for _i in range(_n + 1)]
    _way = [glaive(_u, 4.6) for _u in _ts]
    _pts = jagged(_way, 3100 + int(_a), 0.10)
    for _t in sorted({math.ceil(_u - 0.05) for _u in _ts[1:]}):

        def behind(t=_t, ts=_ts, way=_way, pts=_pts, eye=EYES[_e]):
            rnd, on = SP.Rng(3150 + t), [i for i in range(len(ts) - 1) if math.ceil(ts[i + 1] - 0.05) == t]
            k = on[-1]
            o = unit(sub(way[k + 1], glaive(ts[k + 1], 3.0)))
            arms = [(k + 1 - on[0], add(mul(unit(sub(way[k + 1], way[k])), rnd(0.3, 0.9)), mul(o, rnd(0.4, 1.0) * (1 if k % 3 else -1))))]
            return line(pts[on[0]:on[-1] + 2], eye, 2, 0.6, t + on[0], arms, 0.7)
        fx(f'f1_way_{_t}', 'lightning behind the point of the glaive')(behind)
        WAYS.append(_t)
