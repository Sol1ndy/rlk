"""The effects of the armour (tools/story/scene_c3.py, 1010 .. 1100): lightning that strikes a place and leaves a piece there, and the water that gives way. The lines are drawn as those of effects_c2.py.
A big bolt is two cards one above the other: the lower 5.4 blocks finely, the rest up to 18 coarsely; a line goes from the one into the other. Lives in ticks, sizes in blocks.
A card is seen a tick after it was called: call what has to strike at tick e at e - 1.

name          place                        direction        lives   what it takes up, how to use it
c3_pillar     on the water under her       any              9       many thin lines out of the sky: into the point of her spear, down her and into the water; 30 high, 4.8 wide; .5 behind her, a few before her
c3_strike     the place that is struck     any              5       one bolt out of the sky that ends exactly there, 18 up; a thin leader first, then the bolt, then what is left of it
c3_near       the same                     any              5       the same in thin lines, for a place 2 or 3 blocks before the lens
c3_great      the fist with the glaive     any              6       the same out of seven lines: thick because they are many; they come down along the raised blade
c3_star       on the water                 any              8       lines that run over the water to all sides, 8 across
c3_foot       on the water                 any              6       the same, 3.6 across
c3_halo       the middle of the ring       the way it looks 3       lines that run round on the ring behind her, 3.4 across
c3_limb       where a limb begins          along the limb   3       lines that wind along an arm, 2.7 long; seen from both sides
c3_bone       the same                     the same         3       the same for one bone of the giant arm, 1.9 long
c3_shaft      where a shaft begins         along it         3       the same for a pole, 3.4 long, close to it
c3_burst      on the water                 to the lens      14      the water bursts away in a ring: a wall in seven pieces, 1.5 high, up to 2.4 blocks away, its foam up to 4; the side of the lens stays free
c3_press      on the water                 to the lens      19      the blade goes into the water: it stands up there, 2.7 high (3 ticks), and a wall of it runs up to 6 blocks (4 ticks); the foam runs on up to 12
c3_wash       on the water, 2 before the   to the lens      5       the part of it that goes over the lens: the picture is full of it at its third tick
              lens
c3_fall       on the water, 1.2 before     to the lens      11      what has gone over the lens comes down before it: strands and drops, thick at first, 5 to 8 wide; after 4 ticks there are only drops
              the lens
c3_run        where c3_press was called    to the lens      8       the wall of c3_press three ticks later, on the far side of the lens
c3_slap       on the water                 to the lens      12      a great hand strikes the water: a wall of it rises behind the hand, 1.4 high
c3_rain       on the water                 any              9       drops that come down again, 3.4 wide, out of a height of 2.6
"""
import math

import numpy as np
import skill_fx_paint as SP

from . import paint
from .card import glyph, qmul, turn
from .effects import fx
from .effects_c2 import lay, rest, twigs
from .paint import WATER, canvas, flesh, many

FIRST = 0xE400                                                # this file's 256 characters


def family(row, stem, n, w, h=None, first=0):
    """n pictures <stem>_0 ... from character `first` of the row of 16 on: their last digit is the number of the look, so one macro line does for all looks (effects.py, Fx.functions)"""
    paint.block(FIRST + 16 * row + first)
    return many(stem, n, w, h)


# ---------------------------------------------------------------------------------------------------------------- out of the sky
LOW, TOP = 5.4, 30.0                                          # the lower card, the end of the upper one: above the upper edge of the picture at the widest field of view, too


def drawn(w, h, seed, wide, y0, y1, lines):
    """the picture of what stands between y0 and y1 (blocks over the foot), `wide` across. lines: (points in blocks, half width in texels at its beginning and end, branches, how long they are (blocks), what of it is
    there); None there = only what is left of it"""
    cv, k = canvas(w, h, seed), h / (y1 - y0)
    rnd = SP.Rng(seed * 7 + 5)
    for pts, w0, w1, n, reach, part in lines:
        q = [(w / 2 + x * w / wide, (y1 - y) * k) for x, y in pts]
        on = [i for i, (_, y) in enumerate(q) if -4 <= y <= h + 4]
        if len(on) < 3:
            continue
        a, b = max(0, on[0] - 1), min(len(q), on[-1] + 2)     # (the ends of the picture are not ends of the line)
        q = [(min(w - 2, max(2, x)), y) for x, y in q[a:b]]
        if part is None:
            rest(cv, rnd, q, w0, n)
            continue
        tw = [(i, [(min(w - 2, max(2, x)), y) for x, y in t], r) for i, t, r in twigs(rnd, q, n, reach * k, 0.04, 0.96)]
        lay(cv, q, w0, w1, *part, tw, glow=1.3 * w0, tip=0.05)
    return flesh(cv, 0.26 if any(l[5] for l in lines) else 0).rgba()


def jag(rnd, *way, rough=0.12, depth=5):
    """a line through the places of `way`"""
    pts = [way[0]]
    for a, b in zip(way, way[1:]):
        pts += SP.jag(a, b, rough, rnd, depth)[1:]
    return pts


SPEAR, HAND = (-0.18, 5.07), (-0.43, 3.04)                    # the point of her spear and her hand at tick 1010, x to the right of the picture (as the lens before her sees them)


def pillar(j):
    """the pillar in its j-th moment: ever fewer lines"""
    rnd, all_ = SP.Rng(460 + 29 * j), (0, 1)
    out = []
    for i in range((5, 5, 3, 2)[j]):                          # into the point of the spear
        g = 1 if i % 2 else -1
        out.append((jag(rnd, (g * rnd(0.2, 1.5), TOP + 0.4), (g * rnd(0.2, 1.5), 18.4), (g * rnd(0.1, 0.55), rnd(9, 12)), (SPEAR[0] + rnd(-0.05, 0.05), SPEAR[1]), rough=0.07, depth=6), 1.5 - 0.15 * i, 1.8 - 0.15 * i, 5, 1.3, all_))
    for i in range((6, 4, 2, 1)[j]):                          # past her, into the water
        g = 1 if i % 2 else -1
        x = g * rnd(0.45, 1.25)
        out.append((jag(rnd, (x + rnd(-0.5, 0.5), TOP + 0.4), (x + rnd(-0.5, 0.5), 18.4), (x * 0.8, rnd(7, 10)), (x, rnd(2.5, 4)), (x * rnd(0.9, 1.5), 0.03), rough=0.10, depth=5), 1.0, 1.2, 6, 0.9, all_))
    for i in range((3, 3, 2, 1)[j]):                          # down the spear
        out.append((jag(rnd, SPEAR, HAND, rough=0.13, depth=4), 1.7, 1.5, 3, 0.7, all_))
    for g, way in ((-1, ((-0.46, 2.45), (-0.36, 1.85), (-0.30, 1.15), (-0.62, 0.03))), (1, ((0.05, 3.2), (0.46, 2.7), (0.36, 1.9), (0.28, 1.1), (0.55, 0.03)))):      # round her
        out.append((jag(rnd, HAND, *((x + g * rnd(0, 0.16), y) for x, y in way), rough=0.2, depth=4), 1.5, 1.3, 8, 1.1, all_) if j < 3 else (jag(rnd, HAND, *way, rough=0.2, depth=4), 0.8, 0.7, 5, 0, None))
    return out


for _j in range(4):
    @family(0, f'c3_pil{"abcd"[_j]}', 1, 228, 256, first=2 * _j)
    def _pil(k, w, h, j=_j):
        # (47.5 texels a block here, 20 in the upper card: what comes from above begins as thick as it ends there)
        return drawn(w, h, 4000 + j, 4.8, 0, LOW, [(p, a * 2.2 if p[0][1] > LOW else a, b, *r) for p, a, b, *r in pillar(j)])

    @family(0, f'c3_pil{"abcd"[_j]}up', 1, 97, 256, first=2 * _j + 1)
    def _pilup(k, w, h, j=_j):
        return drawn(w, h, 4010 + j, 4.8, LOW, TOP, pillar(j))


@family(0, 'c3_pilf', 2, 160, 256, first=8)
def _pilf(k, w, h):
    """before her: over the knees and past the shoulder, never over the face"""
    rnd = SP.Rng(470 + 31 * k)
    ways = (((-0.55, 3.0), (-0.42, 2.2), (0.05, 1.72), (0.30, 1.0), (0.12, 0.02)), ((0.62, 2.9), (0.42, 2.25), (-0.10, 1.9), (-0.32, 1.1), (-0.5, 0.02)))
    return drawn(w, h, 4020 + k, 3.375, 0, LOW, [(jag(rnd, *ways[k], rough=0.2, depth=4), 1.2, 1.0, 5, 0.8, (0, 1))])


STRIKES, NEAR = 6, 2                                          # so many ways of a bolt; the first of them also in thin lines, for a place right before the lens


def struck(k):
    """the way of a bolt out of the sky to (0, 0)"""
    rnd = SP.Rng(480 + 37 * k)
    g = 1 if k % 2 else -1
    return rnd, jag(rnd, (g * rnd(0.5, 2.3), TOP + 0.4), (g * rnd(0.5, 2.3), 18.4), (g * rnd(0.2, 1.3), rnd(8, 11)), (g * rnd(-0.2, 0.7), rnd(2.4, 3.8)), (0, 0), rough=0.12, depth=5)


def foot(k, w, h, j, thick, foot_thick):
    """the lower 5.4 blocks of the bolt k in its j-th moment"""
    rnd, pts = struck(k)
    if j == 1:
        pts = [(x + rnd(-0.03, 0.03) + 0.07 * math.sin(i * 0.4 + k) * min(1, y), y) for i, (x, y) in enumerate(pts)]
    end = [(jag(rnd, (0, 0), (rnd(0.12, 0.45) * (1 if q % 2 else -1), rnd(0.35, 0.75)), rough=0.10, depth=3), 0.5 * foot_thick, 0.4, 1, 0.2, (0, 1)) for q in range(4)] if j == 0 else []     # it splashes where it strikes
    return drawn(w, h, 4100 + 10 * j + k, 3.2, 0, LOW, [(pts, *((thick, foot_thick, 9, 1.5, (0, 1)), (0.9, 0.5 * foot_thick, 4, 0.8, (0, 1)), (0.7, 0.7, 5, 0, None))[j]), *end])


for _j in range(3):
    @family(1 + _j, 'c3_low' + 'abc'[_j], STRIKES, 152, 256)
    def _low(k, w, h, j=_j):
        return foot(k, w, h, j, 1.9, 2.0)

    @family(1 + _j, 'c3_nea' + 'abc'[_j], NEAR, 152, 256, first=STRIKES)
    def _near(k, w, h, j=_j):
        return foot(k, w, h, j, 1.35, 0.9)

    if _j < 2:
        @family(4 + _j, 'c3_up' + 'ab'[_j], STRIKES, 110, 256)
        def _up(k, w, h, j=_j):
            return drawn(w, h, 4130 + 10 * j + k, 5.4, LOW, TOP, [(struck(k)[1], *((1.25, 1.4, 6, 2.6, (0, 1)), (0.7, 0.75, 2, 1.4, (0, 1)))[j])])


BLADE = (-1.6, 7.3)                                           # where the tip of the raised glaive lies over the fist, for the lens of that moment: the last bolt comes down along it and is it


def great(j):
    """many lines into one place, ever fewer"""
    rnd = SP.Rng(520 + 41 * j)
    out, lean = [], lambda y: BLADE[0] * min(1.0, y / BLADE[1])
    for i in range((7, 6, 4, 2)[j]):
        g = 1 if i % 2 else -1
        x = g * rnd(0.05, 0.5)
        a, b, c = rnd(9, 12), rnd(4, 6), rnd(1.2, 2.0)
        out.append((jag(rnd, (BLADE[0] + x + g * rnd(0, 0.9), TOP + 0.4), (BLADE[0] + x + g * rnd(0, 0.9), 18.4), (BLADE[0] + x * 1.2 + rnd(-0.2, 0.3), a), (lean(b) + x, b), (lean(c) + x * 0.55, c), (0, 0), rough=0.10, depth=5), *(((2.6, 2.8) if i == 0 else (1.7, 1.8) if i < 3 else (1.1, 1.2))), (6, 5, 4)[min(i, 2)], 1.5, (0, 1)))
    if j == 0:
        out += [(jag(rnd, (0, 0), (rnd(0.5, 1.3) * (1 if q % 2 else -1), rnd(-0.1, 1.0)), rough=0.25, depth=4), 1.2, 0.4, 2, 0.3, (0, 1)) for q in range(6)]
    return out


for _j in range(4):
    @family(6, f'c3_gr{"abcd"[_j]}', 1, 180, 256, first=2 * _j)
    def _gr(k, w, h, j=_j):
        return drawn(w, h, 4200 + j, 3.8, 0, LOW, great(j))

    @family(6, f'c3_gr{"abcd"[_j]}up', 1, 90, 256, first=2 * _j + 1)
    def _grup(k, w, h, j=_j):
        return drawn(w, h, 4210 + j, 4.4, LOW, TOP, great(j))


def bolt(low, up, times, life, wide, wide_up, z=0.0, y=0.0):
    """the two cards of a bolt; low, up: their pictures, one for each of the ages in `times`"""
    lower = [(t, dict(p=p)) for t, p in zip(times, low)]
    upper = [(t, dict(p=p)) for t, p in zip(times, up)]
    lower[0][1].update(s=(wide, LOW), at=(0, y + LOW / 2, z))
    upper[0][1].update(s=(wide_up, TOP - LOW), at=(0, y + (TOP + LOW) / 2, z))
    return [glyph(lower, life, bb='vertical', view=6), glyph(upper, life, bb='vertical', view=6)]


@fx('c3_pillar', 'the pillar of lightning that strikes her through the spear')
def c3_pillar():
    pics = [f'c3_pil{q}' for q in 'abcd']
    front = glyph([(0, dict(p='c3_pilf_0', s=(3.375, LOW), at=(0, LOW / 2, 0.45))), (2, dict(p='c3_pilf_1')), (4, dict(p='c3_pilf_0')), (6, dict(p=None))], 7, bb='vertical', view=6)
    return [*bolt([f'{p}_0' for p in pics], [f'{p}up_0' for p in pics], (0, 2, 4, 6), 8, 4.8, 4.8, -0.5), front]


def strike(low, n):
    return dict(looks=[bolt([f'c3_{low}{q}_{i}' for q in 'babc'], [*(f'c3_up{q}_{i}' for q in 'bab'), None], (0, 1, 3, 4), 5, 3.2, 5.4) for i in range(n)])


@fx('c3_strike', 'a bolt out of the sky into the place')
def c3_strike():
    return strike('low', STRIKES)


@fx('c3_near', 'the same right before the lens')
def c3_near():
    return strike('nea', NEAR)


@fx('c3_great', 'many lines out of the sky into one place')
def c3_great():
    pics = [f'c3_gr{q}' for q in 'abcd']
    return bolt([f'{p}_0' for p in pics], [f'{p}up_0' for p in pics], (0, 2, 3, 4), 5, 3.8, 4.4)


# ---------------------------------------------------------------------------------------------------------------- over the water
for _j, _part in enumerate(((0.0, 0.42), (0.10, 0.85), (0.45, 1.0), None)):
    @family(7, f'c3_star{"abcd"[_j]}', 1, 256, first=_j)
    def _star(k, w, h, part=_part, j=_j):
        """seen from above: lines from the middle to all sides"""
        rnd, cv = SP.Rng(560), canvas(w, h, 4300 + j)
        for i in range(11):
            a, r = 2 * math.pi * (i + rnd(-0.32, 0.32)) / 11, w / 2 * rnd(0.55, 0.97)
            pts = SP.jag((w / 2 + 3 * math.cos(a), h / 2 + 3 * math.sin(a)), (w / 2 + r * math.cos(a + rnd(-0.2, 0.2)), h / 2 + r * math.sin(a)), 0.15, rnd, 5)
            tw = twigs(rnd, pts, 4, r * 0.40, 0.1, 0.9)
            if part:
                lay(cv, pts, 1.7, 0.8, *part, tw, glow=1.6)
            else:
                rest(cv, rnd, pts[len(pts) // 2:], 0.7, 2)
        return flesh(cv, 0.28 if part else 0).rgba()


def star(size):
    return [glyph([(0, dict(p='c3_stara_0', s=size)), (1, dict(p='c3_starb_0')), (3, dict(p='c3_starc_0')), (5, dict(p='c3_stard_0', a=0.85))], 7, floor=0.05, view=4)]


@fx('c3_star', 'lightning that runs over the water to all sides')
def c3_star():
    return star(8.0)


@fx('c3_foot', 'the same, small')
def c3_foot():
    return star(3.6)


# ---------------------------------------------------------------------------------------------------------------- on a piece
RINGS, LIMBS = 4, 6

for _j in range(2):
    @family(8 + _j, 'c3_halo' + 'ab'[_j], RINGS, 170)
    def _halo(k, w, h, j=_j):
        """lines that run round on a ring, thrown out from it here and there; 50 texels a block, the ring .95 to 1.2 from the middle"""
        rnd, cv = SP.Rng(600 + 43 * k), canvas(w, h, 4400 + 10 * j + k)
        a = rnd(0, 6.283)
        for i in range(2 + k % 2):                            # (short pieces with wide gaps: never a closed circle)
            n = 3 + int(rnd(0, 1.99))
            way = [(w / 2 + 50 * r * math.cos(b), h / 2 + 50 * r * math.sin(b)) for b, r in ((a + 0.40 * q, rnd(0.82, 1.34)) for q in range(n))]
            pts = jag(rnd, *way, rough=0.24, depth=3)
            a += 0.40 * n + rnd(0.7, 1.5)
            if j:
                rest(cv, rnd, pts, 0.7, 3)
            else:
                lay(cv, pts, 1.5 - 0.25 * i, 1.1 - 0.2 * i, 0, 1, twigs(rnd, pts, 5, 24), glow=1.5, tip=0.12)
        return flesh(cv, 0.2 * (not j)).rgba()

    @family(10 + _j, 'c3_limb' + 'ab'[_j], LIMBS, 162, 60)
    def _limb(k, w, h, j=_j):
        """lines that wind along a limb from the left to the right"""
        rnd, cv = SP.Rng(640 + 47 * k), canvas(w, h, 4450 + 10 * j + k)
        for i in range(2):
            ph, amp = rnd(0, 6.283), rnd(0.18, 0.32) * h
            n = 5 + int(rnd(0, 2.99))
            way = [(4 + (w - 8) * q / n, h / 2 + amp * math.sin(ph + (1.1 + 0.35 * i) * q)) for q in range(n + 1)]
            pts = [(x, min(h - 3, max(3, y))) for x, y in jag(rnd, *way, rough=0.24, depth=3)]
            if j or i and k % 3 == 0:
                rest(cv, rnd, pts, 0.7, 4)
            else:
                lay(cv, pts, 1.5 - 0.5 * i, 1.1 - 0.3 * i, 0, 1, [(u, [(x, min(h - 2, max(2, y))) for x, y in t], r) for u, t, r in twigs(rnd, pts, 4, 20)], glow=1.4, tip=0.10)
        return flesh(cv, 0.2 * (not j)).rgba()


ALONG = turn('y', -90)                                        # the picture's right side runs ahead, its face looks to one side of the way; turned round the way by 180 to the other


@fx('c3_halo', 'lightning that runs round on the ring')
def c3_halo():
    return dict(looks=[[glyph([(0, dict(p=f'c3_haloa_{i}', s=3.4)), (2, dict(p=f'c3_halob_{i}'))], 3, view=4)] for i in range(RINGS)])


def limb(long, high):
    side = lambda i, q: glyph([(0, dict(p=f'c3_limba_{i}', s=(long, high), at=(0, 0, long / 2), q=qmul(turn('z', q), ALONG))), (2, dict(p=f'c3_limbb_{i}'))], 3, view=4)
    return dict(looks=[[side(i, 0), side(i, 180)] for i in range(LIMBS)])


@fx('c3_limb', 'lightning that winds along an arm')
def c3_limb():
    return limb(2.7, 1.0)


@fx('c3_bone', 'lightning that winds along a bone of the giant arm')
def c3_bone():
    return limb(1.9, 1.3)


@fx('c3_shaft', 'lightning along a pole')
def c3_shaft():
    return limb(3.4, 0.7)


# ---------------------------------------------------------------------------------------------------------------- water
@family(12, 'c3_rim', 2, 256)
def _rim(k, w, h):
    """seen from above: a quarter of a ring wave, its middle in the lower left corner: a sharp broken crest, torn threads of foam that it draws after it; k = 1: later, the threads alone. Four of them join"""
    x, y = (np.arange(w)[None, :] + 0.5) / w + np.zeros((h, 1)), (h - np.arange(h)[:, None] - 0.5) / h + np.zeros((1, w))
    d, th = np.hypot(x, y), np.arctan2(y, x)
    u, v = np.cos(4 * th), np.sin(4 * th)                     # (what goes round once in a quarter: so its ends fit)
    back = 0.945 + 0.050 * (SP.value(5200, u * 1.1 + 10, v * 1.1 + 10) - 0.5) + 0.022 * (SP.value(5202, u * 4 + 10, v * 4 + 10) - 0.5) - d
    grain = paint.lace(5204 + 9 * k, th * 1.5 * (0.75 + 0.25 * d), d * 0.40, (17, 15)[k])
    thread = SP.sstep(0.40, 0.72, paint.fbm(5210 + k, th * 21, d * 2.6, 3))
    far = np.maximum(back, 0)
    much = np.where(back < 0, 0, (0.95, 0.55)[k] * np.exp(-(far / (0.030, 0.045)[k]) ** 1.3) + (0.62, 0.66)[k] * thread * np.exp(-far / (0.16, 0.22)[k]))
    much = much * (0.45 + 0.55 * SP.sstep(0.28, 0.55, SP.value(5206 + k, u * 2.2 + 30, v * 2.2 + 30)))
    a = SP.sstep(1.0 - much, 1.18 - much, grain) * SP.sstep(0, 0.006, back)
    return paint.rgba(paint.mix((0.66, 0.87, 0.95), (1, 1, 1), SP.sstep(0.2, 0.8, a * much + 0.2 * grain)), 0.92 * a, 5200 + k, 0.4)


@family(12, 'c3_wash', 3, 256, 144, first=2)
def _wash(k, w, h):
    """the water that comes at the lens: it rises as wide as the picture, stands over it, white with foam, and breaks into threads and drops"""
    im = paint.water(w, h, 5300, paint.tongues(5301, 23, 8, w - 8, (118, 160, 360)[k], 0.30, 9.5), (0.55, 0.95, 1.0)[k], (0.0, 0.34, 0.70)[k], (0.0, 0.10, 0.25)[k]).astype(float)
    x, y = paint.grid(w, h, w / h, 1)
    x = x + 0.12 * (paint.fbm(5320, x * 1.6, y * 1.1, 3) - 0.5)
    white = SP.sstep(0.50, 0.70, paint.fbm(5324 + k, x * 9, y * (1.5, 1.1, 0.8)[k], 4)) * (0.5, 0.75, 0.9)[k]     # the foam in it is drawn up with the water
    white = np.maximum(white, (0.9, 0.6, 0.3)[k] * SP.sstep(-0.80, -0.98, y + 0.10 * paint.fbm(5330, x * 7, 0 * y + 4, 3)))[..., None]                # and lies white at its foot
    im[..., :3] += (np.array((250, 254, 255)) - im[..., :3]) * white
    foot = SP.sstep(0, 5, (h - np.arange(h))[:, None] - 9 * paint.fbm(5334, x * 6, 0 * y + 9, 3))                  # (the edge at which it stands on the water is not a line)
    im[..., 3] *= foot
    return np.clip(im, 0, 255).astype(np.uint8)


@family(13, 'c3_fall', 4, 256, 160)
def _fall(k, w, h):
    """water that comes down: drops, each with the thread behind it that it draws out, in loose swarms; k = 0: many (right before the lens: a long thread there is a white stick across the picture), 3: a few"""
    rnd = SP.Rng(5400 + 11 * k)
    cv = canvas(w, h, 5400 + k, WATER)
    swarms = [(w * (i + rnd(0.1, 0.9)) / 7, h * rnd(0.2, 0.8), rnd(0.4, 1.0)) for i in range(7)]
    for i in range((150, 64, 24, 14)[k]):
        x0, y0, much = swarms[(i * i) % 7]
        x, y, r = x0 + 20 * rnd(-1, 1) * rnd(0.1, 1.0), y0 + 0.5 * h * rnd(-1, 1) * rnd(0.2, 1.0), (2.0, 1.8, 1.7, 1.6)[k] * rnd(0.35, 1.0) ** 1.4
        ln = min(y - 1, (22, 19, 18, 12)[k] * much * rnd(0.2, 1.0))
        if not 3 < x < w - 3 or not ln > 2 or y > h - 3:
            continue
        bend = rnd(-1.6, 1.6)
        cv.stroke([(x + bend, y - ln), (x + 0.4 * bend, y - 0.45 * ln), (x, y)], [0.2, 0.55 * r, r], 0.95, rnd(0.55, 1.0))
    return cv.rgba()


def ring(n, r0, r1, high, wide, life, gap=0, frm=0.0, to=1.0):
    """n pieces of a wall of water that run from the middle to all sides, r0 to r1, and fall; they all show their face to the lens (the direction the effect is called with). gap: so many degrees to either side of
    the way to the lens stay free; frm: they are already so far on their way; to: they are taken away when they are so far (nobody sees them any more: every step of a piece costs two commands)"""
    out, stages = [], ((0.0, 0, 0.0, 0.45, 0.95), (0.14, 1, 0.30, 1.0, 0.95), (0.34, 2, 0.62, 0.92, 0.95), (0.62, 3, 0.88, 0.70, 0.85), (1.0, 3, 1.0, 0.06, 0.55))     # how far in its life, picture, how far out, how high, opacity (never under a half: card.py, _split)
    last = max(q[0] for q in stages if q[0] <= to)
    for i in range(n):
        a = math.radians(gap + (360 - 2 * gap) * (i + 0.5) / n + 6 * (-1) ** i)
        side = 'r' if math.sin(a) < 0 else 'l'                # (the fingers of the wall lean outwards)
        k = 0.84 + 0.32 * ((i * 5) % n) / n
        keys = []
        for u, pic, out_, up, alpha in stages:
            if u > to or u < frm and u != max(q[0] for q in stages if q[0] <= frm):
                continue
            t, r, tall = max(0, round(life * (max(u, frm) - frm) / (1 - frm))), r0 + (r1 - r0) * out_, high * up * k
            if keys and t <= keys[-1][0]:
                t = keys[-1][0] + 1
            pic = keys[-1][1]['p'] if keys and u == last < 1 else f'wall{side}_{pic}'      # (no new picture in the tick in which it is taken away)
            keys.append((t, dict(p=pic, a=alpha, s=(wide * k * (0.7 + 0.5 * out_), tall), at=(r * math.sin(a), tall / 2 - 0.06, r * math.cos(a)))))
        out.append(glyph(keys, life if to == 1 else keys[-1][0], view=5))
    return out


def crest(r0, r1, life):
    """the same seen from above: a thin ring and four quarters of foam that run out over the water"""
    t1, t2 = round(life * 0.4), round(life * 0.7)
    ages = ((0, r0, 0, 0.95), (t1, r0 + 0.62 * (r1 - r0), 0, 0.75), (t2, r0 + 0.86 * (r1 - r0), 1, 0.6), (life, r1, 1, 0.1))
    quarter = lambda roll: glyph([(t, dict(p=f'c3_rim_{k}', s=r / 0.945, a=al, at=(-r / 0.945 * math.cos(math.radians(45 + roll)) * 0.7071, 0.045, r / 0.945 * math.sin(math.radians(45 + roll)) * 0.7071))) for t, r, k, al in ages], life, flat=True, roll=roll, view=5)
    return [quarter(q) for q in (0, 90, 180, 270)]


@fx('c3_burst', 'the water bursts away from under her')
def c3_burst():
    return dict(looks=[ring(7, 0.5, 2.4, 1.5, 2.9, 12, gap=52, frm=0.08) + crest(0.7, 4.4, 13)])


@fx('c3_press', 'the pressure of the blow: the water bursts outwards on all sides')
def c3_press():
    up = lambda w, h: dict(s=(w, h), at=(0, h / 2 - 0.05, 0))
    column = glyph([(0, dict(p='splashr_0', **up(1.7, 1.9))), (1, dict(p='splashr_1', **up(2.4, 2.7)))], 3, bb='vertical', view=5)
    return dict(looks=[[column] + ring(6, 0.5, 9.0, 1.5, 3.5, 12, gap=34, to=0.34) + crest(1.0, 12.0, 18)])


@fx('c3_wash', 'the part of it that goes over the lens')
def c3_wash():
    size = lambda w, h, z: dict(s=(w, h), at=(0, h / 2 - 0.02, z))
    return dict(looks=[[glyph([(0, dict(p='c3_wash_0', a=0.95, **size(5.6, 1.5, 0))), (1, dict(p='c3_wash_1', **size(5.2, 2.3, 0.7))), (2, dict(p='c3_wash_2', **size(4.4, 2.6, 1.3)))], 4, view=5)]])


@fx('c3_fall', 'the water that has gone over the lens comes down before it')
def c3_fall():
    def down(k, wide, z, ways):                               # it falls faster and faster
        return glyph([(t, dict(p=f'c3_fall_{k}', a=a, s=(wide, 0.625 * wide), at=(0, y, z))) for t, y, a in ways], ways[-1][0], view=5)
    return dict(looks=[[down(0, 4.8, 0.0, ((0, 1.45, 0.95), (2, 0.55, 0.95), (4, -1.15, 0.9))), down(1, 6.4, -0.9, ((0, 2.0, 0.95), (3, 1.15, 0.95), (6, -0.75, 0.9), (7, -1.7, 0.8))), down(2, 8.2, -2.0, ((0, 2.9, 0.9), (4, 2.0, 0.9), (8, -0.1, 0.9), (11, -2.3, 0.7)))]])


@fx('c3_run', 'the wall runs on, on the far side')
def c3_run():
    return dict(looks=[ring(5, 1.5, 9.8, 1.5, 3.9, 7, gap=100, frm=0.30)])


@fx('c3_slap', 'a great hand strikes the water')
def c3_slap():
    return dict(looks=[ring(3, 0.35, 1.1, 1.45, 2.7, 12, gap=108, frm=0.08)])


@fx('c3_rain', 'the drops come down again')
def c3_rain():
    return dict(looks=[[glyph([(0, dict(p=f'c3_fall_{i}', s=(3.4, 2.1), a=0.9, at=(0, 2.6, 0))), (3, dict(at=(0, 2.0, 0))), (6, dict(at=(0, 0.7, 0))), (9, dict(at=(0, -1.2, 0), a=0.7))], 9, bb='vertical', view=4)] for i in (2, 3)])
