"""The effects of the fight that opens scene c (tools/story/scene_c1.py, 0 .. 200). Lightning is a line: thin, jagged, white with a rim of violet, there for 2 to 6 ticks and another one the next time;
it goes out branch by branch, never into dots. The lines are drawn as those of effects_c2.py. Lives in ticks, sizes in blocks. An effect is seen from the tick of its call on, its first look for two ticks (w/s/pv.py).

Two kinds. The first stand anywhere:
name          place                        direction        lives   what it takes up, how to use it
c1_clash      where two blades meet        any              4       a star of lightning, 1.6 across, sparks flying out of it
c1_spark      the same                     any              4       the same, .8 across: blades that grind on each other, every 2 or 3 ticks
c1_break      the same                     any              4       a finer and larger one, 3.4 across: a parry that breaks
c1_tear       her breast                   any              5       lightning bursts out of her, 4.2 across, drawn behind her: most of it to the left of the picture and up; it goes three blocks to the left
c1_out        on the water                 any              5       a thin bolt out of the sky, 8 high; a ring where it stands
c1_high       15 to 20 from the lens       any              6       a bolt far away, 20 high, 9 wide: it comes in at the upper edge of the picture
c1_strike_<n> on the water                 any              16      a bolt out of the sky, 10 high, 5 wide, and the water it throws up, 2 to 2.5 high. 0 leans in from the left with long branches; 1 forks and stands on two feet
                                                                    (called for the left one); 2 comes from the right, a thin one crosses it
c1_fall       on the water                 any              12      the thick bolt with her in it: two lines that part and cross, 14 high; the water bursts up behind her, 4.4 high
c1_crown      the same                     to the lens      10      the water goes away in a ring, 3 to every side, 1.9 to 2.8 high: five pieces of a wall, none on the side of the lens
c1_veil       on the water                 any              10      the water of the ring comes down again: threads and drops, 6 wide, 3 high at first. For a lens behind him: they fall before him, never close to the lens
c1_through    in the curtain, breast high  to the lens      9       somebody breaks through it: drops fly to both sides, none in the middle
c1_slide      the foot that slides         where it slides  8       spray to both sides, .7 high, a trail of foam; every 2 ticks
c1_foot       a foot that runs             any              9       a small splash, .7 high
c1_point      on the water                 any              8       the point of a blade falls into it: .4 high (for near lenses)
c1_plunge     on the water                 any              13      somebody comes down: 1.5 high, foam 2.4 across
c1_scoop      on the water                 where it flies   10      a blade goes through the water: a fan of it is thrown ahead and up, 1.3 high, for 4 ticks; a ring stays

The others are lines through places of the fight itself, worked out from the two clips (tools/story/poses.json; after a change of the clips: node tools/story/poses.mjs av rd op_c1, then this file again) and
turned to the lens of their shot (EYES). They are called at STAGE, any direction, in the tick of their name:
c1_shaft_<t>  clings to the shaft of her spear and goes with it, another line in every tick (SHAFTS: from when to when). In the locks from where his blade lies on it upwards
c1_way_<t>    behind the point of her spear, as far as it has come in this tick; gone 3 ticks after the blow (BLOWS)
c1_run_<n>    39 .. 42: over the water in four leaps from where she stood to right before him; where it comes down the water splashes
c1_call       110: lightning runs together in the sky where she is seen from 112 on
c1_charge_<t> 112, 114, 116: out of the sky into the point of her raised spear
c1_trail_<n>  124 .. 126: above her while she falls
c1_away_<n>   137 .. 139: out of the ring of water and to the north, out of the picture
c1_off_<n>    140 .. 142: and on, seen from behind him, to where she stands from 143 on
c1_cut        183: a thin line of light where his blade went, 2 ticks
"""
import json
import math
from pathlib import Path

import numpy as np
import skill_fx_paint as SP

from . import paint
from .card import glyph, turn
from .effects import fx
from .effects_c2 import lay, twigs
from .paint import WATER, canvas, fbm, flesh, many, sides, tongues, water

FIRST = 0xE200                                                # this file's 256 characters
STAGE = (280.5, 201.0, 440.5)


def family(row, stem, n, w, h=None, first=0):
    """n pictures <stem>_0 ... from character `first` of the row of 16 on: their last digit is the number of the look, so one macro line does for all looks (effects.py, Fx.functions)"""
    paint.block(FIRST + 16 * row + first)
    return many(stem, n, w, h)


# ---------------------------------------------------------------------------------------------------------------- where the two are
CLIPS = json.loads((Path(__file__).resolve().parents[1] / 'story/poses.json').read_text())
HERS = ((0, 437.4), (40, 443.68), (100, 445.0), (140, 436.0))                                          # her z from each of these ticks on: P1 .. P4 of scene_c1.py

add = lambda a, b: tuple(x + y for x, y in zip(a, b))
sub = lambda a, b: tuple(x - y for x, y in zip(a, b))
mul = lambda a, k: tuple(x * k for x in a)
dot = lambda a, b: sum(x * y for x, y in zip(a, b))
mid = lambda a, b, u=0.5: tuple(x + (y - x) * u for x, y in zip(a, b))
size = lambda a: math.sqrt(dot(a, a))
unit = lambda a: mul(a, 1 / (size(a) or 1))
cross = lambda a, b: (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def push(t):
    """at the beginning he drives her back over the water: how far south of P1 she still stands at tick t"""
    return 0.7 * (1 - min(1, max(0, t) / 8)) ** 1.7


def at(who, t, name):
    """a joint of the clip op_c1 in the world: who 'av' the player, 'rd' 라이덴; t a whole tick"""
    r, u, f = CLIPS[who]['op_c1'][name][t]
    return (STAGE[0] + r, STAGE[1] + u, 449.5 - f) if who == 'av' else (STAGE[0] - r, STAGE[1] + u, next(z for a, z in reversed(HERS) if a <= t) + push(t) + f)


def spear(t, s):
    """a point of her spear, s of the way from the cap to the point; t may lie between two ticks: the shaft turns evenly about her right hand"""
    def one(i):
        a, b = at('rd', i, 'butt'), at('rd', i, 'tip')
        d = unit(sub(b, a))
        k = dot(sub(at('rd', i, 'hand_r'), a), d)
        return add(a, mul(d, k)), d, k, size(sub(b, a))
    i = min(199, int(t))
    (p, d, k, ln), (q, e, m, _) = one(i), one(i + 1)
    u, a = t - i, math.acos(max(-1, min(1, dot(d, e))))
    w = unit(add(mul(d, math.sin((1 - u) * a)), mul(e, math.sin(u * a)))) if a > 1e-3 else d
    return add(mid(p, q, u), mul(w, s * ln - (k + (m - k) * u)))


def blade(t, s):
    """a point of his blade, s of the way from the guard to the point"""
    return mid(at('av', t, 'guard'), at('av', t, 'tip'), s)


def touch(t):
    """where his blade and her spear meet at tick t: the middle between their nearest points"""
    a, b, c, d = at('av', t, 'guard'), at('av', t, 'tip'), at('rd', t, 'butt'), at('rd', t, 'tip')
    best = min(((size(sub(p, q)), mid(p, q)) for p in (mid(a, b, i / 40) for i in range(41)) for q in (mid(c, d, j / 80) for j in range(81))), key=lambda v: v[0])
    return best[1]


# ---------------------------------------------------------------------------------------------------------------- pictures: lightning
def anew(rnd, pts, k):
    """the same way, thrown anew; its two ends stay"""
    return [pts[0], *((x + rnd(-k, k), y + rnd(-k, k)) for x, y in pts[1:-1]), pts[-1]]


STARS = 6
for _j in range(3):
    @family(_j, 'c1_star' + 'abc'[_j], STARS, 160)
    def _star(k, w, h, j=_j):
        """lightning that breaks out of one point: 0 all of it, 1 the long arms, thrown anew, 2 two of them, shorter; the sparks fly on from picture to picture"""
        rnd, c = SP.Rng(2100 + 29 * k), w / 2
        cv = canvas(w, h, 2100 + k + 40 * j)
        n, a0 = 6 + k % 2, rnd(0, 6.283)
        arms = [(a0 + (i + rnd(-0.3, 0.3)) * 6.283 / n, c * (rnd(0.66, 0.96) if i % 2 == 0 else rnd(0.26, 0.5))) for i in range(n)]
        for i, (a, r) in enumerate(arms):
            pts = SP.jag((c, c), (c + r * math.cos(a), c + 0.86 * r * math.sin(a)), 0.18, rnd, 4)
            tw = twigs(rnd, pts, 2 if i % 2 == 0 else 1, r * 0.46, 0.22, 0.8, 0.3)
            new = anew(rnd, pts, 2.2)
            if j == 0:
                lay(cv, pts, *((1.9, 0.6) if i % 2 == 0 else (1.3, 0.5)), 0, 1, tw, glow=1.6, tip=0.3)
            elif j == 1 and i % 2 == 0:
                lay(cv, new, 1.25, 0.5, 0, 0.92, [(u, anew(rnd, q, 1), v) for u, q, v in tw[:1]], glow=1.1, tip=0.3)
            elif j == 2 and i in (0, 2 + 2 * (k % 2)):
                lay(cv, new, 0.9, 0.55, 0, 0.58, glow=0.7, tip=0.3)
        for i in range(12):                                   # sparks
            a, r, ln = rnd(0, 6.283), c * rnd(0.22, 0.5) * (1, 1.5, 1.85)[j], rnd(5, 13) * (1, 0.9, 0.6)[j]
            if r + ln < c - 2:
                p = lambda q: (c + q * math.cos(a), c + q * math.sin(a) + 0.012 * q * q * j)
                cv.stroke([p(r), p(r + ln)], [0.3, 0.95 - 0.15 * j], 1, 0.95)
        if j < 2:
            cv.dot(c, c, 8 - 4 * j, 6 - 3 * j, a0, 1, 1)
        return flesh(cv, 0.3 * (j == 0)).rgba()


for _j in range(3):
    @family(_j, 'c1_nova' + 'abc'[_j], 3, 248, first=8)
    def _nova(k, w, h, j=_j):
        """the same, large and fine: many arms, each with branches of its own"""
        rnd, c = SP.Rng(2150 + 29 * k), w / 2
        cv = canvas(w, h, 2150 + k + 40 * j)
        a0 = rnd(0, 6.283)
        for i in range(9):
            a, long = a0 + (i + rnd(-0.32, 0.32)) * 6.283 / 9, i % 3 != 2
            r = c * (rnd(0.62, 0.97) if long else rnd(0.24, 0.42))
            pts = SP.jag((c, c), (c + r * math.cos(a), c + 0.86 * r * math.sin(a)), 0.16, rnd, 5)
            tw, new = twigs(rnd, pts, 3 if long else 1, r * 0.44, 0.18, 0.85, 0.5), anew(rnd, pts, 2.2)
            if j == 0:
                lay(cv, pts, *((1.8, 0.5) if long else (1.3, 0.5)), 0, 1, tw, glow=1.7, tip=0.3)
            elif j == 1 and long:
                lay(cv, new, 1.2, 0.5, 0, 0.94, [(u, anew(rnd, q, 1), v) for u, q, v in tw[:2]], glow=1.1, tip=0.3)
            elif j == 2 and i in (0, 3, 7):
                lay(cv, new, 0.9, 0.55, 0, 0.55, [(u, q, v) for u, q, v in tw[:1]], glow=0.7, tip=0.3)
        for i in range(16):
            a, r, ln = rnd(0, 6.283), c * rnd(0.24, 0.5) * (1, 1.45, 1.8)[j], rnd(5, 14) * (1, 0.9, 0.6)[j]
            if r + ln < c - 2:
                p = lambda q: (c + q * math.cos(a), c + q * math.sin(a) + 0.008 * q * q * j)
                cv.stroke([p(r), p(r + ln)], [0.3, 0.9 - 0.12 * j], 1, 0.95)
        if j < 2:
            cv.dot(c, c, 9 - 4 * j, 7 - 3 * j, a0, 1, 1)
        return flesh(cv, 0.3 * (j == 0)).rgba()


SEGS = 8
for _j in range(2):
    @family(3 + _j, 'c1_seg' + 'ab'[_j], SEGS, 88, 48)
    def _seg(k, w, h, j=_j):
        """a stretch of a line, from the middle of the left edge to the middle of the right one: the next one goes on there"""
        rnd = SP.Rng(2200 + 31 * k + 400 * j)
        cv = canvas(w, h, 2200 + k + 40 * j)
        pts = [(x, min(h - 6, max(6, y))) for x, y in SP.jag((0, h / 2), (w, h / 2), 0.15, rnd, 4)]
        pts = [(-9, h / 2), *pts, (w + 9, h / 2)]
        lay(cv, pts, *((1.45, 1.45) if j == 0 else (1.0, 1.0)), 0, 1, twigs(rnd, pts, 2 - j, 19, 0.2, 0.8, 0), glow=1.4 - 0.5 * j, tip=0.01)
        return flesh(cv, 0.26 * (j == 0)).rgba()


RODS = 8
for _j in range(2):
    @family(3 + _j, 'c1_rod' + 'ab'[_j], RODS, 248, 72, first=8)
    def _rod(k, w, h, j=_j):
        """a whole line with its branches in one picture, from the middle of the left edge to the middle of the right one: one card where stretches would take five. 0 .. 3 keep to the way, 4 .. 7 are thrown far off it"""
        rnd = SP.Rng(2240 + 31 * k + 400 * j)
        cv = canvas(w, h, 2240 + k + 40 * j)
        pts = [(x, min(h - 9, max(9, y))) for x, y in SP.jag((0, h / 2), (w, h / 2), 0.05 if k < 4 else 0.105, rnd, 6)]
        tw = [(u, [(x, min(h - 3, max(3, y))) for x, y in q], v) for u, q, v in twigs(rnd, pts, 7 - 3 * j, 40, 0.06, 0.9, 0.5)]
        lay(cv, [(-9, h / 2), *pts, (w + 9, h / 2)], *((1.5, 1.4) if j == 0 else (1.0, 0.9)), 0, 1, tw, glow=1.5 - 0.5 * j, tip=0.03)
        return flesh(cv, 0.26 * (j == 0)).rgba()


TWIGS = 6
for _j in range(2):
    @family(5, 'c1_twig' + 'ab'[_j], TWIGS, 80, 64, first=8 * _j)
    def _twig(k, w, h, j=_j):
        """a branch: from the middle of the left edge out to the right"""
        rnd = SP.Rng(2300 + 37 * k)
        cv = canvas(w, h, 2300 + k + 40 * j)
        pts = SP.jag((-2, h / 2), (w * rnd(0.82, 0.97), h * rnd(0.2, 0.8)), 0.17, rnd, 4)
        tw = twigs(rnd, pts, 2, 26, 0.25, 0.7, 0)
        if j == 0:
            lay(cv, pts, 1.2, 0.5, 0, 1, tw, glow=1.2, tip=0.4)
        else:
            lay(cv, anew(rnd, pts, 1.4), 0.85, 0.5, 0, 0.62, glow=0.7, tip=0.4)
        return flesh(cv).rgba()


def sky(k, w, h, j, seed, half, n, reach, lean=0.0, twist=0):
    """a bolt out of the sky, its foot in the middle of the lower edge. j 0: all of it, 1: thrown anew, thinner, 2: the lower half of it; twist: that many thin lines wind round it"""
    rnd = SP.Rng(seed + 41 * k)
    cv = canvas(w, h, seed + k + 40 * j)
    pts = [(min(w - 6, max(6, x)), y) for x, y in SP.jag((w * (0.5 + lean + rnd(-0.22, 0.22)), -2), (w / 2, h - 2), 0.075, rnd, 6)]
    tw = twigs(rnd, pts, n, reach, 0.12, 0.92, 0.6)
    tw = [(u, [(min(w - 3, max(3, x)), min(h - 2, y)) for x, y in q], v) for u, q, v in tw]
    new = anew(rnd, pts, 2.0)
    for i in range(twist if j < 2 else 0):
        a, b = rnd(0, 6.283), rnd(0.10, 0.16)
        q = [(x + (3.4 + 2.4 * i) * math.sin(a + b * m) + rnd(-1.6, 1.6), y) for m, (x, y) in enumerate(pts) if m % 2 == i % 2]
        lay(cv, q, 0.75, 0.6, rnd(0, 0.2), rnd(0.8, 1.0), glow=0.8, tip=0.1)
    if j == 0:
        lay(cv, pts, half, half * 0.85, 0, 1, tw, glow=1.4 + half * 0.5, tip=0.02)
    elif j == 1:
        lay(cv, new, half * 0.62, half * 0.55, 0, 1, [(u, anew(rnd, q, 1.2), v) for u, q, v in tw[::2]], glow=1.2, tip=0.02)
    else:
        lay(cv, new, half * 0.4, half * 0.45, 0.46, 1, [(u, q, v) for u, q, v in tw[-2:]], glow=0.7, tip=0.12)
    return flesh(cv, 0.3 * (j == 0)).rgba()


for _j in range(3):
    @family(6 + _j, 'c1_thin' + 'abc'[_j], 5, 64, 256)
    def _thin(k, w, h, j=_j):
        return sky(k, w, h, j, 2400, 1.0, 5, 25)

    @family(6 + _j, 'c1_bolt' + 'abc'[_j], 3, 128, 256, first=8)
    def _hit(k, w, h, j=_j):
        """three that differ: 0 leans in from the left with long branches on its open side, 1 forks and stands on two feet, 2 comes from the right, a thin one crosses it"""
        rnd = SP.Rng(2500 + 41 * k)
        cv = canvas(w, h, 2500 + k + 40 * j)
        inside = lambda q: [(min(w - 4, max(4, x)), min(h - 2, y)) for x, y in q]
        a = inside(SP.jag((w * (0.12, 0.62, 0.86)[k], -2), (w * (0.5, 0.36, 0.5)[k], h - 2), 0.10, rnd, 6))
        b = [None, a[int(len(a) * 0.42)], (w * 0.30, -2)][k]
        b = b and inside(SP.jag(b, (w * (0.78, 0.5)[k - 1], h - 2 - 40 * (k - 1)), 0.13, rnd, 5))
        tw = [(u, inside(q), v) for u, q, v in twigs(rnd, a, (8, 6, 6)[k], (58, 40, 46)[k], 0.08, 0.9, (1.0, 0.7, 0.8)[k])]
        tb = [(u, inside(q), v) for u, q, v in twigs(rnd, b, 4, 34, 0.1, 0.9, 0.8)] if b else []
        if j == 0:
            lay(cv, a, 1.7, 1.4, 0, 1, tw, glow=2.0, tip=0.02)
            b and lay(cv, b, (1.3, 0.8)[k - 1], (1.1, 0.5)[k - 1], 0, 1, tb, glow=1.4, tip=0.05)
        elif j == 1:
            lay(cv, anew(rnd, a, 2.0), 1.1, 0.9, 0, 1, [(u, anew(rnd, q, 1.2), v) for u, q, v in tw[::2]], glow=1.2, tip=0.02)
            b and lay(cv, anew(rnd, b, 2.0), 0.8, 0.6, 0.1, 1, tb[1::2], glow=0.9, tip=0.1)
        else:
            lay(cv, anew(rnd, a, 2.0), 0.7, 0.7, 0.5, 1, tw[-2:], glow=0.7, tip=0.12)
        flesh(cv, 0.3 * (j == 0))
        cv.a = cv.a * np.where(cv.n < SP.sstep(-4, 40, cv.y), 1, 0)          # (the upper end may stand inside a wide picture: it runs out thin)
        return cv.rgba()

    @family(6 + _j, 'c1_great' + 'abc'[_j], 1, 160, 256, first=12)
    def _great(k, w, h, j=_j):
        """the great one: two lines that part, cross and meet again, and long forked branches; never one straight beam"""
        rnd = SP.Rng(2631)
        cv = canvas(w, h, 2630 + 40 * j)
        inside = lambda q: [(min(w - 4, max(4, x)), min(h - 2, y)) for x, y in q]
        a = inside(SP.jag((w * 0.40, -2), (w / 2, h - 2), 0.12, rnd, 6))
        b = inside(SP.jag((w * 0.56, -2), (w / 2, h - 2), 0.15, rnd, 6))
        ta, tb = (([(u, inside(q), v) for u, q, v in twigs(rnd, p, n, 74, 0.08, 0.9, 0.9)]) for p, n in ((a, 7), (b, 6)))
        if j == 0:
            lay(cv, a, 2.1, 1.7, 0, 1, ta, glow=2.2, tip=0.02)
            lay(cv, b, 1.5, 1.2, 0, 1, tb, glow=1.8, tip=0.02)
        elif j == 1:
            lay(cv, anew(rnd, a, 2.4), 1.5, 1.1, 0, 1, [(u, anew(rnd, q, 1.4), v) for u, q, v in ta[::2]], glow=1.5, tip=0.02)
            lay(cv, anew(rnd, b, 2.4), 0.9, 0.8, 0.2, 1, tb[1::3], glow=1.1, tip=0.05)
        else:
            lay(cv, anew(rnd, a, 2.4), 0.9, 0.9, 0.5, 1, [(u, q, v) for u, q, v in ta[-2:]], glow=0.8, tip=0.12)
        return flesh(cv, 0.3 * (j == 0)).rgba()


@family(9, 'c1_cut', 1, 200, 56, first=8)
def _cut(k, w, h):
    """where a blade has gone: a thin bow of light"""
    cv = canvas(w, h, 2690, WATER)
    us = [i / 24 for i in range(25)]
    cv.stroke([(4 + (w - 8) * u, h * 0.80 - (h * 0.62) * math.sin(math.pi * (0.10 + 0.62 * u))) for u in us], [2.6 * max(0, math.sin(math.pi * u)) ** 0.7 + 0.15 for u in us], 1, 1)
    return cv.rgba()


TEAR = ((2.72, 1.0, 2.4, 4), (3.55, 0.84, 1.9, 3), (2.02, 0.92, 2.0, 3), (4.30, 0.60, 1.3, 2), (1.28, 0.62, 1.3, 2), (3.15, 0.55, 1.1, 1), (0.25, 0.42, 1.0, 1), (5.45, 0.40, 0.9, 0))      # angle, how far, half its width, branches


@family(9, 'c1_tear', 4, 232)
def _tear(k, w, h):
    """lightning that bursts out of somebody who is struck from the right"""
    rnd, c = SP.Rng(2701), w / 2
    cv = canvas(w, h, 2700 + k)
    for i, (a, r, half, n) in enumerate(TEAR):
        a += (0, 0.09, 0.09, 0.09)[k] * (-1) ** i
        pts = SP.jag((c, c), (c + r * c * 0.97 * math.cos(a), c - r * c * 0.97 * math.sin(a)), 0.16, rnd, 5)
        tw, new = twigs(rnd, pts, n, r * 46, 0.2, 0.85, 0.6), anew(rnd, pts, 2.4)
        if k == 0:
            lay(cv, pts, half, half * 0.4, 0, 1, tw, glow=2.0, tip=0.25)
        elif k == 1:
            lay(cv, new, half * 0.8, half * 0.35, 0, 1, [(u, anew(rnd, q, 1.5), v) for u, q, v in tw], glow=1.4, tip=0.25)
        elif k == 2 and i < 5:
            lay(cv, new, half * 0.55, half * 0.32, 0, 0.86, [(u, q, v) for u, q, v in tw[:1]], glow=0.8, tip=0.25)
        elif k == 3 and i in (0, 2, 3):
            lay(cv, new, half * 0.42, half * 0.3, 0, 0.55, glow=0.6, tip=0.25)
    if k < 2:
        cv.dot(c, c, 12 - 5 * k, 9 - 4 * k, 0.4, 1, 1)
    return flesh(cv, 0.34 * (k == 0)).rgba()


# ---------------------------------------------------------------------------------------------------------------- pictures: water
GROW, TORN, FALL = (0.55, 0.92, 1.0, 0.86), (0.05, 0.34, 0.62, 0.86), (0.0, 0.2, 0.55, 1.0)


def thrown(w, h, seed, jets, k, torn=TORN):
    """picture k of water thrown up (paint.water); its foot is eaten away unevenly, or it would stand on the floor with a straight edge"""
    im = water(w, h, seed, jets, GROW[k], torn[k], FALL[k]).copy()
    x, up = np.meshgrid(np.arange(w), h - 1 - np.arange(h))
    im[..., 3] = np.where(up < 9 * fbm(seed + 60, x * 0.10, 0 * x + 3, 3) - 1.5 + 5 * np.clip(1 - np.minimum(x, w - 1 - x) / 14, 0, 1), 0, im[..., 3])
    return im


paint.block(FIRST + 16 * 10)


@sides('c1_spray', 4, 136, 80)
def _spray(k, w, h):
    """the water a foot pushes before it and to one side: it leans back (r: to the right)"""
    j = [(x, -0.55 + 0.16 * math.sin(3.1 * i), hj * (0.30 + 0.70 * x / w), hw) for i, (x, _l, hj, hw) in enumerate(tongues(2751, 15, 20, w - 8, 76, 0, 4.4))]
    return thrown(w, h, 2750, j, k)


@sides('c1_drops', 4, 112, 96)
def _drops(k, w, h):
    """a small splash: a few thin tongues that come apart"""
    return thrown(w, h, 2760, tongues(2761, 9, w * 0.36, w * 0.64, 84, 0.62, 3.6), k)


@sides('c1_wall', 4, 176, 128)
def _wall(k, w, h):
    """a piece of the ring of water that goes away from where she came down"""
    j = [(x, l, hj * math.sin(math.pi * min(0.9, max(0.10, x / w))) ** 0.4, hw) for x, l, hj, hw in tongues(2771, 15, 12, w - 12, 116, 0.16, 7.0)]
    return thrown(w, h, 2770, j, k)


@sides('c1_fan', 4, 144, 144)
def _fan(k, w, h):
    """a blade has gone through the water: it is thrown up and far to one side (r: to the right), thin tongues, one over the other"""
    j = [(w * 0.10 + 1.6 * i, 0.10 + 0.085 * i, 128 * (0.98 - 0.045 * i) * (0.86 + 0.14 * math.sin(2.3 * i)), 4.4 - 0.15 * i) for i in range(12)]
    return thrown(w, h, 2780, j, k, (0.10, 0.42, 0.68, 0.9))


@many('c1_veil', 4, 256, 160)
def _veil(k, w, h):
    """water that falls: short broken threads and drops, thick and thin beside each other, open places between them"""
    rnd = SP.Rng(2801 + 7 * k)
    cv = canvas(w, h, 2800 + k, WATER)
    x = 3.0
    while x < w - 4:
        much = fbm(2810, np.array([[x * 0.045]]), np.array([[3.0]]), 3)[0, 0]                          # where it falls thick and where hardly at all: the same in all pictures
        edge = min(1.0, min(x, w - x) / 40)
        y = rnd(-50, 40)
        while y < h and much * edge > rnd(0.22, 0.66):
            ln, half = rnd(3, 20) * (0.5 + much), rnd(0.25, 0.75)
            if y + ln > 4:
                cv.stroke([(x, y), (x + rnd(-1.4, 1.4), y + ln)], [0.15, half], rnd(0.5, 0.9), rnd(0.35, 0.95))
                if half > 0.5 and y + ln < h - 3:
                    cv.dot(x, y + ln, 0.6 * half + 0.6, 0.7 * half + 0.8, 0, 0.9, 0.95)
            y += ln + rnd(3, 34)
        x += rnd(1.0, 4.6)
    return cv.rgba()


@many('c1_bead', 3, 24)
def _bead(k, w, h):
    """a drop that flies"""
    cv = canvas(w, h, 2850 + k, WATER)
    cv.dot(12, 12, (11, 13, 9)[k], (9, 7, 9)[k], (0.4, 1.1, 0.0)[k], 0.92, 0.45)
    cv.dot(10, 9.5, 4, 3, 0.4, 1, 1)
    return cv.rgba()


# ---------------------------------------------------------------------------------------------------------------- lines through the world
def facing(x, m, eye):
    """the turn of a picture in the place m whose right side runs along x and which looks to the lens at eye"""
    n = sub(eye, m)
    n = unit(sub(n, mul(x, dot(n, x))))
    y = cross(n, x)
    t = x[0] + y[1] + n[2]
    if t > 0:
        s = math.sqrt(t + 1) * 2
        return ((y[2] - n[1]) / s, (n[0] - x[2]) / s, (x[1] - y[0]) / s, s / 4)
    if x[0] > y[1] and x[0] > n[2]:
        s = math.sqrt(1 + x[0] - y[1] - n[2]) * 2
        return (s / 4, (y[0] + x[1]) / s, (n[0] + x[2]) / s, (y[2] - n[1]) / s)
    if y[1] > n[2]:
        s = math.sqrt(1 + y[1] - x[0] - n[2]) * 2
        return ((y[0] + x[1]) / s, s / 4, (n[1] + y[2]) / s, (n[0] - x[2]) / s)
    s = math.sqrt(1 + n[2] - x[0] - y[1]) * 2
    return ((n[0] + x[2]) / s, (n[1] + y[2]) / s, s / 4, (x[1] - y[0]) / s)


def line(pts, eye, stay, high=0.46, seed=0, arms=(), arm=0.62, whole=0):
    """lightning through the points pts of the world, turned to the lens at eye: one card for each stretch. stay: how many ticks it is there, another shape every tick or two;
    high: how high its picture is, so how thick the line (.46: .04 b). arms: (point, direction) of branches; arm: how long. stay, high: one for all or one for each. whole: long stretches, each of them a line
    with branches of its own (c1_rod), 1 that keeps to the way, 2 a wild one: so few cards do for a long way"""
    n = len(pts) - 1
    stay, high = (v if isinstance(v, (list, tuple)) else [v] * n for v in (stay, high))
    out = []

    def one(m, x, wide, tall, a, b, k):
        rows = {0: a, 1: b, 3: a, 4: b} if k > 3 else {0: a, 1: b} if k > 1 else {0: a}
        keys = [(u, dict(p=p)) for u, p in rows.items() if u < k]
        out.append(glyph([(0, dict(keys[0][1], s=(wide, tall), at=sub(m, STAGE), q=facing(x, m, eye))), *keys[1:]], k, view=4))
    for i, (a, b) in enumerate(zip(pts, pts[1:])):
        d = sub(b, a)
        if whole:
            one(mid(a, b), unit(d), size(d) * 1.03, high[i] * 72 / 48, *(f'c1_rod{j}_{4 * whole - 4 + (seed + i + g) % 4}' for g, j in ((0, 'a'), (2, 'b'))), stay[i])
        else:
            one(mid(a, b), unit(d), size(d) * 1.03, high[i], f'c1_sega_{(seed + 3 * i) % SEGS}', f'c1_segb_{(seed + 5 * i + 2) % SEGS}', stay[i])
    for i, (k, d) in enumerate(arms):
        x, j = unit(d), min(k, n - 1)
        one(add(pts[k], mul(x, arm / 2)), x, arm, arm * 0.8 * high[j] / 0.46, f'c1_twiga_{(seed + i) % TWIGS}', f'c1_twigb_{(seed + i) % TWIGS}', max(1, stay[j] - 1))
    return out


def jagged(pts, seed, k):
    """the points of a way, thrown a little off it (its ends stay)"""
    rnd = SP.Rng(seed)
    return [pts[0], *(add(p, (rnd(-k, k), rnd(-k, k), rnd(-k, k))) for p in pts[1:-1]), pts[-1]]


EYES = dict(lock=(278.35, 202.05, 438.8), water=(275.9, 201.4, 441.6), near=(277.85, 201.5, 445.9), under=(278.4, 201.3, 447.5), sky=(278.85, 207.9, 446.75), down=(277.5, 201.3, 446.8), last=(277.8, 201.35, 437.5), behind=(278.7, 201.35, 451.0), before=(278.2, 201.5, 441.5))      # about where the lens stands in the shots


def along(a, b, s0, s1, eye, high):
    """along her shaft, from s0 to s1 of its length, in the ticks a .. b: one card that goes with it, a little on the lens's side of it, another line in every tick (the first one stands for two: in a it is
    already where the shaft comes to)"""
    def place(t):
        p, q = spear(t, s0), spear(t, s1)
        m, d = mid(p, q), sub(q, p)
        m = add(m, mul(unit(sub(eye, m)), 0.09))
        return dict(s=(size(d) * 1.03, high * 72 / 48), at=sub(m, STAGE), q=facing(unit(d), m, eye))
    return [glyph([(t - a - 1, dict(p=f'c1_rod{"ab"[(t - a) % 3 == 2]}_{(t * 3 + t // 4) % 4}', **place(t))) for t in range(a + 1, b + 1)], b - a, view=4)]


SHAFTS = ((0, 17, 0.42, 0.97, 'lock', 0.40), (20, 25, 0.50, 0.97, 'lock', 0.40), (29, 38, 0.40, 0.98, 'water', 0.70), (43, 52, 0.52, 0.97, 'near', 0.40), (54, 57, 0.46, 0.97, 'near', 0.40), (60, 66, 0.46, 0.97, 'near', 0.40), (67, 70, 0.50, 0.97, 'under', 0.40),
          (76, 80, 0.50, 0.97, 'under', 0.40), (116, 119, 0.45, 0.98, 'sky', 0.46), (122, 127, 0.45, 0.98, 'down', 0.40), (144, 151, 0.40, 0.98, 'behind', 1.10), (168, 175, 0.56, 0.97, 'last', 0.36))      # from, to, from where to where on the shaft, the lens, how thick
for _a, _b, _s0, _s1, _e, _h in SHAFTS:
    fx(f'c1_shaft_{_a}', 'lightning that clings to her shaft')(lambda a=_a, b=_b, s0=_s0, s1=_s1, e=_e, h=_h: along(a, b, s0, s1, EYES[e], h))


BLOWS = ((17.0, 20, 6, 'lock'), (45.2, 47, 6, 'near'), (51.6, 53, 4, 'near'), (55.4, 57, 4, 'near'), (70.0, 72, 3, 'under'), (77.6, 80, 6, 'under'))   # from, to, in how many stretches
WAYS = []
for _a, _b, _n, _e in BLOWS:
    _ts = [_a + (_b - _a) * _i / _n for _i in range(_n + 1)]
    _way = [spear(_u, 0.80 if _b == 47 else 0.93) for _u in _ts]                              # (over their heads the point leaves the picture: there the line runs with the middle of the blade)
    _pts = jagged(_way, 3000 + int(_a), 0.09)
    for _t in sorted({math.ceil(_u - 0.05) for _u in _ts[1:]}):

        def behind(t=_t, ts=_ts, way=_way, pts=_pts, eye=EYES[_e], end=int(_b)):
            rnd, on = SP.Rng(3050 + t), [i for i in range(len(ts) - 1) if math.ceil(ts[i + 1] - 0.05) == t]
            arms = []
            for k in on[-1:]:                                 # a branch springs off outwards, the way it flies
                o = unit(sub(way[k + 1], spear(ts[k + 1], 0.6)))
                arms.append((k + 1 - on[0], add(mul(unit(sub(way[k + 1], way[k])), rnd(0.3, 0.9)), mul(o, rnd(0.4, 1.0) * (1 if k % 3 else -1)))))
            return line(pts[on[0]:on[-1] + 2], eye, [max(1, end - t + 3 - (on[-1] - i) // 2) for i in on], 0.46, t + on[0], arms, 0.66)
        fx(f'c1_way_{_t}', 'lightning behind the point of her spear')(behind)
        WAYS.append(_t)


def leaps(name, what, a, b, n, eye, seed, high, tops, wet=9):
    """lightning that runs over the water from a to b in n leaps: the effects <name>_0 ..., one a tick; where one comes down the water is thrown up. tops: how high they go; wet: ticks after the
    first one the water is gone at the latest (a cut)"""
    rnd = SP.Rng(seed)
    side = unit(cross((0, 1, 0), sub(b, a)))
    on = [a, *(add(add(mid(a, b, i / n), mul(side, (-1) ** i * rnd(0.2, 0.5))), (0, 201.05 - mid(a, b, i / n)[1], 0)) for i in range(1, n)), b]
    for i, (p, q) in enumerate(zip(on, on[1:])):
        top = mid(p, q, rnd(0.34, 0.52))
        out = line([p, (top[0], 201 + tops[i], top[2]), q], eye, 2, high, seed + 3 * i, whole=2)
        if i < n - 1:
            life = min(7, wet - i)
            out.append(glyph([(u, dict(p=f'c1_drops{"rl"[i % 2]}_{j}', s=(1.2, 1.1), at=(0, 0.52, 0))) for j, u in ((0, 0), (1, 2), (3, 5)) if u < life], life, pos=sub((q[0], 201, q[2]), STAGE), bb='vertical', view=4))
        fx(f'{name}_{i}', what)(lambda out=out: out)


leaps('c1_run', 'lightning runs over the water at him: from where she stood to right before him', (STAGE[0], 202.1, HERS[0][1] + 0.1), (STAGE[0], 202.0, HERS[1][1] - 0.1), 4, EYES['water'], 3121, 1.15, (1.9, 2.4, 1.7, 2.0))
leaps('c1_away', 'she is gone out of the ring of water: the same to the north, out of the picture', (STAGE[0], 202.0, HERS[2][1]), (STAGE[0], 201.05, 440.6), 3, EYES['down'], 3131, 0.95, (2.1, 1.8, 2.0), wet=2)
leaps('c1_off', 'and on over the water to where she stands then, seen from behind him', (STAGE[0] + 0.4, 201.05, 442.6), (STAGE[0], 202.4, HERS[3][1]), 3, EYES['behind'], 3134, 1.9, (2.6, 2.2, 3.0))


CHARGE = (112, 114, 116)
for _t in CHARGE:

    @fx(f'c1_charge_{_t}', 'the lightning out of the sky into the point of her raised spear')
    def _charge(t=_t):
        p, side = at('rd', t, 'tip'), 1 if t % 4 else -1
        return line([add(p, (side * x, y, z)) for x, y, z in ((1.5, 5.6, -1.2), (1.05, 2.3, -0.5), (0, 0, 0))], EYES['sky'], 3 if t < 116 else 1, [1.05, 0.95], t // 2, whole=2)


@fx('c1_call', 'lightning runs together in the sky where she will be')
def c1_call():
    p, out = at('rd', 112, 'chest'), []
    for i, far in enumerate(((-4.4, 2.3, -2.4), (2.0, 3.6, 0.4), (-2.6, -1.7, -1.8), (2.7, 0.2, 1.4), (-0.9, 4.4, -1.6))):
        knee = add(mid(p, add(p, far), 0.5), mul(unit((-far[1], far[0], 0)), 0.45 * (-1) ** i))
        out += line([add(p, far), knee, p], EYES['sky'], 2, [0.62, 0.78], 3 * i, whole=2)
    return out


TRAIL = (214.0, 208.2, 205.3, 203.85)                         # above her while she falls, a stretch a tick: its points, from the sky down
for _i, (_p, _q, _h) in enumerate(zip(TRAIL, TRAIL[1:], (1.0, 0.85, 0.80))):
    fx(f'c1_trail_{_i}', 'the lightning she falls with: from the sky down to her')(lambda i=_i, p=_p, q=_q, h=_h: line([(STAGE[0] + 0.25 * (-1) ** i * (i > 0), p, HERS[2][1]), (STAGE[0] - 0.25 * (-1) ** i, q, HERS[2][1])], EYES['down'], 2 - (i > 1), h, 5 + i, whole=2))


# ---------------------------------------------------------------------------------------------------------------- the others
def star(stem, looks, s, life):
    return dict(looks=[[glyph([(0, dict(p=f'{stem}a_{i}', s=s, at=(0, 0, 0.22))), (1, dict(p=f'{stem}b_{i}', s=s * 1.04)), (life - 1, dict(p=f'{stem}c_{i}'))], life, bb='center', view=4)] for i in range(looks)])


fx('c1_clash', 'two blades meet: a star of lightning and sparks')(lambda: star('c1_star', STARS, 1.6, 3))
fx('c1_spark', 'blades that grind on each other')(lambda: star('c1_star', STARS, 0.8, 3))
fx('c1_break', 'a parry that breaks')(lambda: star('c1_nova', 3, 3.4, 3))


@fx('c1_tear', 'lightning bursts out of her')
def c1_tear():
    """behind her; it is drawn after her while she is driven away to the left"""
    return dict(looks=[[glyph([(0, dict(p='c1_tear_0', s=4.2, at=(0, 0, 0))), (1, dict(p='c1_tear_1', at=(-1.5, 0, 0))), (2, dict(p='c1_tear_2', at=(-2.3, 0, 0))), (3, dict(p='c1_tear_3', at=(-2.9, 0, 0)))], 4, bb='center', view=4)]])


@fx('c1_cut', 'his blade goes through her: a thin line of light where it went')
def c1_cut():
    a, b = add(blade(182, 1), (-0.12, -0.1, -0.1)), at('av', 184, 'tip')
    d, m = sub(b, a), mid(a, b)
    return [glyph([(0, dict(p='c1_cut_0', s=(size(d) * 1.25, 1.0), at=sub(m, STAGE), q=facing(unit(d), m, EYES['last'])))], 1, view=4)]        # (gone before the lens leaves the place: she is driven off, the line is not)


def ring(s, life, a=0.9, small=False):
    """a ring that runs out over the water; small: a step less"""
    rows = [(0, dict(p='ring_0', s=s * 0.2, a=a)), (max(1, life // 4), dict(p='ring_1', s=s * 0.5)), (life // 2, dict(p='ring_2', s=s * 0.76, a=a * 0.8)), (life, dict(s=s, a=0.1))]
    if small:
        rows = [rows[0], (max(1, life // 3), dict(p='ring_1', s=s * 0.6, a=a)), rows[3]]
    return glyph(rows, life, floor=0.04, view=3)


def tossed(stem, side, wide, high, life, pos=(0, 0, 0), up=0.0, z=0.0, bb='vertical', small=False, **kw):
    """water thrown up: the four pictures of <stem><side> one after the other, its foot on the ground; small: three of them"""
    ages = {0: 0, 1: max(1, life // 5), 2: max(2, life // 2), 3: max(3, life * 3 // 4)}
    k = lambda i: dict(p=f'{stem}{side}_{i}', s=(wide * (0.86 + 0.06 * i), high * (0.9, 1, 1, 0.94)[i]), at=(0, high * (0.9, 1, 1, 0.94)[i] / 2 - 0.04 + up, z))
    return glyph([(t, k(i)) for i, t in ages.items() if not (small and i == 2)], life, pos=pos, bb=bb, view=3, **kw)


@fx('c1_out', 'a thin bolt marks where she comes out')
def c1_out():
    look = lambda i: [glyph([(0, dict(p=f'c1_thina_{i}', s=(2.0, 8.0), at=(0, 3.98, 0))), (1, dict(p=f'c1_thinb_{i}')), (2, dict(p=f'c1_thinc_{i}'))], 4, bb='vertical', view=4)]
    return dict(looks=[look(i) + [ring(2.4, 14)] for i in range(5)])


@fx('c1_high', 'a bolt far away')
def c1_high():
    look = lambda i: [glyph([(0, dict(p=f'c1_bolta_{i}', s=(9.0, 20.0), at=(0, 9.9, 0))), (1, dict(p=f'c1_boltb_{i}')), (2, dict(p=None)), (3, dict(p=f'c1_boltc_{i}'))], 5, bb='vertical', view=6)]
    return dict(looks=[look(i) for i in range(3)])


for _i in range(3):

    @fx(f'c1_strike_{_i}', 'a bolt strikes the water beside him')
    def _strike(i=_i):
        foot = (0, -0.7, 0)[i]                                # (the second one stands on two feet, this one is called for the left of them)
        out = [glyph([(0, dict(p=f'c1_bolta_{i}', s=(5.0, 10.0), at=(-foot, 4.96, 0))), (2, dict(p=f'c1_boltb_{i}')), (4, dict(p=f'c1_boltc_{i}'))], 6, bb='vertical', view=4),
               tossed('c1_wall', 'rl'[i % 2], (2.4, 1.7, 2.0)[i], (2.0, 1.6, 2.5)[i], 13, z=-0.10), tossed('c1_drops', 'lr'[i % 2], (1.6, 1.4, 2.0)[i], 1.5, 12, z=0.12), ring(4.2, 16)]
        return out


@fx('c1_fall', 'she comes down with the thick bolt')
def c1_fall():
    out = [glyph([(0, dict(p='c1_greata_0', s=(8.8, 14.0), at=(0, 6.96, -0.25))), (2, dict(p='c1_greatb_0')), (4, dict(p='c1_greatc_0'))], 6, bb='vertical', view=6),
           glyph([(0, dict(p='c1_stara_1', s=3.0, at=(0, 0, 0.4))), (1, dict(p='c1_starb_1')), (3, dict(p='c1_starc_1'))], 5, pos=(0, 0.35, 0), bb='center', view=4),
           tossed('c1_wall', 'r', 4.4, 4.4, 11, z=-0.7), tossed('c1_wall', 'l', 3.4, 3.2, 11, z=-0.5),
           glyph([(0, dict(p='foam_0', s=1.6, a=0.95)), (2, dict(p='foam_1', s=3.6, a=0.9)), (6, dict(s=5.4, a=0.7)), (12, dict(s=6.4, a=0.3))], 12, floor=0.045, view=3),
           glyph([(0, dict(p='ring_0', s=1.8)), (1, dict(p='ring_1', s=3.6)), (3, dict(s=5.0)), (5, dict(s=5.8, a=0.3))], 5, floor=0.04, view=3)]
    return dict(looks=[out])


@fx('c1_crown', 'the water goes away from her in a ring')
def c1_crown():
    """pieces of a wall that runs outwards, stands and falls apart; none on the side of the lens"""
    out = []
    for i in range(5):
        a = math.radians(-100 - 40 * i)                       # 0 = towards the lens
        x, z = math.sin(a), math.cos(a)
        high, pic = 1.9 + 0.5 * (i % 2) + 0.4 * (i == 2), f'c1_wall{"rl"[i % 2]}'
        go = lambda r, k, w: dict(s=(3.3 * w, high * k), at=(x * r, high * k / 2 - 0.05, z * r))
        out.append(glyph([(0, dict(p=f'{pic}_0', **go(1.0, 0.5, 0.5))), (1, dict(p=f'{pic}_1', **go(1.6, 0.9, 0.8))), (3, dict(p=f'{pic}_2', **go(2.2, 1.0, 0.9))), (6, dict(p=f'{pic}_3', **go(2.7, 0.94, 1.0))), (9, dict(**go(3.0, 0.74, 1.05)))], 9, view=3))
    return out


@fx('c1_veil', 'the water of the ring falls: a curtain')
def c1_veil():
    out = []
    for n, (x, z, w, h, k) in enumerate(((0.0, 0.0, 5.6, 2.9, 0), (0.5, -0.5, 6.4, 3.3, 1))):
        rows = [(0, dict(p=f'c1_veil_{k}', s=(w, h), at=(0, h / 2 - 0.05, 0)))]
        for i, t in enumerate((2, 4, 6, 8)):                  # another set of threads every two ticks, lower and lower
            top = h * (1 - (t / 11) ** 1.7)
            rows.append((t, dict(p=f'c1_veil_{(k + i + 1) % 4}', s=(w, top), at=(0, top / 2 - 0.05, 0))))
        out.append(glyph([*rows, (10, dict(s=(w, 0.5), at=(0, 0.2, 0), a=0.4))], 10, pos=(x, 0, z), view=3))
    return out


@fx('c1_through', 'he breaks through the curtain')
def c1_through():
    rnd, out = SP.Rng(3301), []
    for i in range(6):
        g = 1 if i % 2 else -1
        x, y = g * rnd(0.25, 0.55), rnd(-0.5, 0.75)
        s = rnd(0.05, 0.10)
        far = (g * rnd(1.0, 2.2), y + rnd(0.1, 0.7), rnd(0.9, 2.1))
        out.append(glyph([(0, dict(p=f'c1_bead_{i % 3}', s=s, at=(x, y, 0.1))), (9, dict(at=add(far, (0, -0.5, 0)), a=0.8))], 9, view=3))
    return dict(looks=[out + [tossed('c1_drops', 'r', 1.9, 1.9, 9, z=0.1, up=-1.0, bb=None), tossed('c1_drops', 'l', 2.2, 1.7, 9, z=0.16, up=-1.0, bb=None)]])


@fx('c1_slide', 'spray at a foot that slides through the water')
def c1_slide():
    out = []
    for g, side in ((1, 'l'), (-1, 'r')):                     # to its left and to its right; they lean back
        q = turn('y', 62 * g)
        foot = lambda w, h, o: dict(s=(w, h), at=add((0.10 * g + o * g, -0.03, 0.10 - 0.5 * w * 0.5), (0, h / 2, 0)), q=q)
        out.append(glyph([(0, dict(p=f'c1_spray{side}_0', **foot(0.9, 0.50, 0.12))), (2, dict(p=f'c1_spray{side}_1', **foot(1.15, 0.72, 0.22))), (5, dict(p=f'c1_spray{side}_3', **foot(1.4, 0.6, 0.40)))], 7, view=3))
    out.append(glyph([(0, dict(p='trail', s=(0.9, 1.3), a=0.9, at=(0, 0.045, -0.5))), (13, dict(s=(1.5, 1.4), a=0.1))], 13, flat=True, view=3))
    return out


@fx('c1_foot', 'a foot that runs through the water')
def c1_foot():
    return dict(looks=[[tossed('c1_drops', s, 0.85, 0.75, 7, small=True), ring(1.3, 12, small=True)] for s in 'rl'])


@fx('c1_point', 'the point of a blade falls into the water')
def c1_point():
    return [tossed('c1_drops', 'r', 0.55, 0.40, 7, small=True), ring(1.1, 11, small=True)]


@fx('c1_plunge', 'somebody comes down on the water')
def c1_plunge():
    return dict(looks=[[tossed('c1_wall', s, 1.7, 1.25, 8, z=-0.12), tossed('c1_drops', o, 1.8, 1.6, 9, z=0.1), glyph([(0, dict(p='foam_0', s=0.8, a=0.9)), (3, dict(p='foam_1', s=1.7, a=0.85)), (12, dict(s=2.5, a=0.1))], 12, floor=0.045, view=3), ring(3.4, 16)] for s, o in ('rl', 'lr')])


@fx('c1_scoop', 'a blade goes through the water and throws it up ahead')
def c1_scoop():
    q = turn('y', -90)                                        # the right side of the picture is ahead
    k = lambda w, h, o: dict(s=(w, h), at=(0, h / 2 - 0.05, o + w * 0.40), q=q)
    return dict(looks=[[glyph([(0, dict(p='c1_fanr_0', **k(0.9, 0.8, 0))), (1, dict(p='c1_fanr_1', **k(1.3, 1.2, 0.1))), (3, dict(p='c1_fanr_2', **k(1.5, 1.3, 0.25)))], 4, view=3), ring(1.6, 10)]])
