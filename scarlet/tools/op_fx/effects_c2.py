"""The effects of the stand-off, of the change, of 라이덴's words and of the way into play (tools/story/scene_c2.py, scene_c5.py, scene_c4.py). Lightning here is a line: thin, jagged, forked, white with a rim of violet, there for
3 to 7 ticks and another one the next time. No picture is light without a line. Lives in ticks, sizes in blocks (see the head of tools/build_story_fx.py).

name          place                        direction        lives   what it takes up, how to use it
c2_run        on the water, where it       where it runs    7       a line that runs 3 ahead over the water, .7 to either side, forks and dies from its beginning on; it lies on the water, and small
              begins                                                hops of it stand over it, so that it is seen from low too
c2_hop        on the water                 any              4       low arcs that jump over the water, 2.6 wide, .6 high
c2_lash       the middle of a body         any              3       two or three long lines thrown round a body that floats, 4.8 x 4.8, .7 behind it; the middle (.45 to either side) stays free
c2_lick       the middle of a body         any              3       the same .5 before the body: one line, thinner
c2_bolt       on the water                 any              6       a bolt out of the sky, 11 high, forked, its foot on the water; a ring there
c2_call       the point of the spear       any              3       thin lines out of the sky into the point: 7 up, 3.5 to either side
c2_wave       on the water                 any              15      a low ring wave, .5 -> 4.4 across
c2_rise       on the water                 any              16      a dozen drops that leave the water and rise, 1.2 across, up to 1.5 high
c2_drip       between two feet             any              9       drops that fall 1.1
c2_gather     her feet                     where she looks  9       petals from all round, 1.9 away, into the place where her body will be; every 2 or 3 ticks
c2_part       her feet                     any              14      the other way round: petals out of the place where she stood, up and away to the right of the picture; five times, 1 or 2 ticks
                                                                    apart (and twice when she has come: what flies on past her)
c2_leaves     her feet                     any              32      the last of them: a dozen petals that drift on to the right of the picture and sink to the water; the sound of petals
c2_spray      before the lens              any              7       drops that the wind carries away from the lens, over 5
c2_front      on the water, the middle     where it runs    13      a line of foam, 6 to 7 wide, that runs 7 ahead
              of the line
c2_shin       on the water, at a leg       any              12      water that breaks at a leg: .6 high
"""
import math

import numpy as np
import skill_fx_paint as SP

from . import paint
from .card import glyph, turn
from .effects import burst, fx
from .paint import WATER, canvas, flesh, many

FIRST = 0xE300                                                # this file's 256 characters
PINK = ((0.0, (0xB8, 0x48, 0x7E)), (0.4, (0xEE, 0x84, 0xB2)), (0.8, (0xFF, 0xC2, 0xDA)), (1.0, (0xFF, 0xF2, 0xF8)))


def family(row, stem, n, w, h=None, first=0):
    """n pictures <stem>_0 ... in one row of 16 characters. From the first place on, a picture's last digit is the number of its look: one macro line for all looks (effects.py, Fx.functions)"""
    paint.block(FIRST + 16 * row + first)
    return many(stem, n, w, h)


# ---------------------------------------------------------------------------------------------------------------- how a line is drawn
def twigs(rnd, pts, n, reach, lo=0.10, hi=0.90, again=0.5):
    """n side branches of the line pts: (where on it, its points, how thick at the root); a long one has one of its own"""
    out, m = [], len(pts) - 1
    for k in range(n):
        i = int((lo + (hi - lo) * (k + rnd(0.1, 0.9)) / n) * m)
        j = min(m, i + 3)
        ang = math.atan2(pts[j][1] - pts[i][1], pts[j][0] - pts[i][0]) + rnd(0.35, 1.0) * (1 if rnd() < 0.5 else -1)
        ln = reach * rnd(0.35, 1.0)
        q = SP.jag(pts[i], (pts[i][0] + math.cos(ang) * ln, pts[i][1] + math.sin(ang) * ln), 0.20, rnd, 4)
        out.append((i / m, q, 0.62))
        if ln > reach * 0.6 and rnd() < again:
            a, b = q[len(q) // 2], ang + rnd(0.5, 0.9) * (1 if rnd() < 0.5 else -1)
            out.append((i / m, SP.jag(a, (a[0] + math.cos(b) * ln * 0.45, a[1] + math.sin(b) * ln * 0.45), 0.2, rnd, 3), 0.42))
    return out


def lay(cv, pts, w0, w1, lo=0.0, hi=1.0, tw=(), al=1.0, wh=1.0, glow=1.5, glow_a=0.24, tip=0.10):
    """the stretch lo .. hi of a line (shares of its length) with the branches that sit on it; its ends run out into points"""
    m = len(pts) - 1
    a, b = int(round(lo * m)), int(round(hi * m))
    if b - a < 2:
        return
    ends = lambda i: min(1.0, 0.15 + min((i - a) / m / tip if lo > 0 else 1, (b - i) / m / tip))
    half = [max(0.22, (w0 + (w1 - w0) * i / m) * ends(i)) for i in range(a, b + 1)]
    for at, q, k in tw:
        if lo <= at <= hi - 0.04:
            n = len(q) - 1
            r = (w0 + (w1 - w0) * at) * k
            cv.stroke(q, [max(0.2, r * (1 - i / n)) for i in range(n + 1)], al * 0.92, wh * 0.9, glow * 0.7, glow_a * 0.7)
    cv.stroke(pts[a:b + 1], half, al, wh, glow, glow_a, [min(1.0, 0.35 + ends(i)) for i in range(a, b + 1)])


def rest(cv, rnd, pts, w, n, al=0.9):
    """what is left of a line: n short stretches of it"""
    for k in range(n):
        a = (k + rnd(0.0, 0.5)) / n
        lay(cv, pts, w, w, a, min(1.0, a + rnd(0.10, 0.26)), al=al, wh=0.86, glow=0, tip=0.05)


# ---------------------------------------------------------------------------------------------------------------- over the water
RUNS = 8


def run(seed, w, h):
    """a line that runs from the lower edge upwards, now to one side, now to the other (seen from low it would be straight else), and its branches: the same for all pictures of one run"""
    rnd = SP.Rng(seed)
    g = 1 if rnd() < 0.5 else -1
    way = [(w * 0.5, h - 3)] + [(w * (0.5 + g * (-1) ** i * rnd(0.10, 0.31)), h * (1 - (i + rnd(-0.22, 0.22)) / 4.4)) for i in range(1, 5)] + [(w * 0.5, 5)]
    pts = [way[0]]
    for p, q in zip(way, way[1:]):
        pts += SP.jag(p, q, 0.20, rnd, 4)[1:]
    pts = [(min(w - 12, max(12, x)), min(h - 2, max(2, y))) for x, y in pts]
    return rnd, pts, twigs(rnd, pts, 6, w * 0.42, 0.08, 0.9)


RUN = ((0.0, 0.42), (0.12, 0.80), (0.42, 1.0))                # what of it is there in each picture
for _j, _part in enumerate(RUN + (None,)):
    @family(_j, 'c2_run' + 'abcd'[_j], RUNS, 112, 224)
    def _run(k, w, h, part=_part):
        rnd, pts, tw = run(1300 + 17 * k, w, h)
        cv = canvas(w, h, 1300 + k)
        if part:
            lay(cv, pts, 1.35, 0.85, *part, tw)
        else:
            rest(cv, rnd, pts[len(pts) // 2:], 0.7, 3)
        return flesh(cv, 0.30 if part else 0).rgba()


for _j in range(2):
    @family(4 + _j, 'c2_hop' + 'ab'[_j], RUNS, 208, 56)
    def _hop(k, w, h, j=_j):
        """seen from the side: a line that jumps along over the water: two to four low arcs, their feet on the lower edge"""
        rnd = SP.Rng(1400 + 19 * k)
        cv = canvas(w, h, 1400 + k + 40 * j)
        n = 2 + int(rnd(0, 2.99))
        cut = sorted(rnd(0.12, 0.88) for _ in range(n - 1))
        xs = [6 + (w - 12) * c for c in (0.0, *cut, 1.0)]
        for i, (a, b) in enumerate(zip(xs, xs[1:])):
            if b - a < 12:
                continue
            up = min(h - 14, (b - a) * rnd(0.16, 0.52))
            arch = [(a + (b - a) * u, h - 3 - up * math.sin(math.pi * u) ** 0.8 * rnd(0.6, 1.1)) for u in (0, 0.18, 0.4, 0.62, 0.84, 1)]
            pts = [arch[0]]
            for p, q in zip(arch, arch[1:]):
                pts += SP.jag(p, q, 0.30, rnd, 3)[1:]
            pts = [(x, min(h - 2, max(3, y))) for x, y in pts]
            if j and i % 2:
                rest(cv, rnd, pts, 0.7, 2)
            else:
                lay(cv, pts, *((1.15, 0.9) if not j else (0.8, 0.7)), 0, 1, twigs(rnd, pts, 2, 20) if not j else (), glow=1.2)
        return flesh(cv, 0.2 * (not j)).rgba()


@fx('c2_run', 'lightning that runs over the water, forks and dies')
def c2_run():
    size = (1.5, 3.0)
    lies = lambda i: glyph([(0, dict(p=f'c2_runa_{i}', s=size, at=(0, 0.045, 1.5))), (1, dict(p=f'c2_runb_{i}')), (3, dict(p=f'c2_runc_{i}')), (5, dict(p=f'c2_rund_{i}', a=0.85))], 7, flat=True, view=3)
    hops = lambda i: glyph([(0, dict(p=f'c2_hopa_{i}', s=(1.7, 0.46), at=(0, 0.20, 0))), (2, dict(p=f'c2_hopb_{i}'))], 4, pos=(0, 0, 1.3), bb='vertical', view=3)
    return dict(looks=[[lies(i), hops(i)] for i in range(RUNS)])


@fx('c2_hop', 'low arcs that jump over the water')
def c2_hop():
    return dict(looks=[[glyph([(0, dict(p=f'c2_hopa_{i}', s=(2.6, 0.70), at=(0, 0.33, 0))), (2, dict(p=f'c2_hopb_{i}'))], 4, bb='vertical', view=3)] for i in range(RUNS)])


# ---------------------------------------------------------------------------------------------------------------- round a body that floats
LASH = 8


def thrown(rnd, w, h, g, k):
    """a line thrown round the middle: from the water or from the air at the side, out, over or under the body and away; g: the side"""
    c, a0 = w / 2, rnd(0.55, 1.25) * w / 2
    kind = k % 4
    if kind == 0:                                             # out of the water, up along the side, over the head
        way = [(0.20, 0.97), (0.52, 0.74), (0.62, 0.46), (0.40, 0.20), (-0.10, rnd(0.03, 0.10))]
    elif kind == 1:                                           # from above at the side, down past the hip into the water
        way = [(rnd(0.5, 0.8), 0.02), (0.44, 0.30), (0.70, 0.56), (0.46, 0.80), (0.62, 0.98)]
    elif kind == 2:                                           # a whip: from the shoulder's height far out and back under the feet
        way = [(0.30, 0.34), (0.66, 0.24), (0.92, 0.48), (0.60, 0.76), (0.05, 0.90)]
    else:                                                     # far out to the side
        way = [(0.27, 0.58), (0.48, 0.47), (0.74, 0.60), (0.97, rnd(0.30, 0.66))]
    pts = [(c + g * way[0][0] * c, way[0][1] * h)]
    for (x0, y0), (x1, y1) in zip(way, way[1:]):
        j = lambda: rnd(-0.05, 0.05)
        q = (min(w - 3, max(3, c + g * (x1 + j()) * c)), min(h - 3, max(3, (y1 + j()) * h)))
        pts += SP.jag(pts[-1], q, 0.17, rnd, 4)[1:]
    return [(min(w - 2, max(2, x)), min(h - 2, max(2, y))) for x, y in pts]


for _j in range(3):
    @family(6 + _j, 'c2_lash' + 'abc'[_j], LASH, 256)
    def _lash(k, w, h, j=_j):
        rnd = SP.Rng(1500 + 23 * k)
        g = 1 if k % 2 else -1
        cv = canvas(w, h, 1500 + k + 40 * j)
        for i, kind in enumerate(((k, k + 2), (k + 1, k, k + 3))[k % 3 == 0]):
            side = g if i != 1 else -g
            pts = thrown(rnd, w, h, side, kind)
            if j == 1:                                        # the same way, thrown anew
                pts = [(x + rnd(-3, 3) + 5 * math.sin(q * 0.35 + i), y + rnd(-3, 3)) for q, (x, y) in enumerate(pts)]
            tw = twigs(rnd, pts, 5 if i == 0 else 3, 52 if i == 0 else 34, 0.08, 0.92)
            w0 = (1.7, 1.1, 0.9)[i]
            if j == 2:
                rest(cv, rnd, pts, w0 * 0.55, 3 + (i == 0))
            else:
                lay(cv, pts, w0 * (1, 0.8)[j], w0 * 0.55, 0, 1, tw, glow=(2.2, 1.4)[j], tip=0.06)
        return flesh(cv, 0.34 * (j == 0)).rgba()


def lick_way(rnd, w, h, g, k):
    """before the body: across it low, over the knees, or past the shoulder; never over the face (it is at .30 of the height)"""
    ways = ([(-0.9, 0.66), (-0.4, 0.74), (0.1, 0.70), (0.7, 0.86)], [(-0.5, 0.97), (-0.32, 0.72), (0.12, 0.62), (0.55, 0.50), (0.9, 0.56)], [(0.24, 0.98), (0.34, 0.66), (0.30, 0.44), (0.62, 0.22), (0.8, 0.04)])[k % 3]
    c = w / 2
    pts = [(c + g * ways[0][0] * c, ways[0][1] * h)]
    for x1, y1 in ways[1:]:
        pts += SP.jag(pts[-1], (c + g * (x1 + rnd(-0.05, 0.05)) * c, (y1 + rnd(-0.03, 0.03)) * h), 0.17, rnd, 4)[1:]
    return [(min(w - 2, max(2, x)), min(h - 2, max(2, y))) for x, y in pts]


for _j in range(2):
    @family(9 + _j, 'c2_lick' + 'ab'[_j], 6, 224)
    def _lick(k, w, h, j=_j):
        rnd = SP.Rng(1600 + 29 * k)
        cv = canvas(w, h, 1600 + k + 40 * j)
        pts = lick_way(rnd, w, h, 1 if k % 2 else -1, k)
        tw = twigs(rnd, pts, 4, 30, 0.1, 0.9)
        if j:
            rest(cv, rnd, pts, 0.7, 4)
        else:
            lay(cv, pts, 1.1, 0.7, 0, 1, tw, glow=1.4, tip=0.12)
        return flesh(cv).rgba()


@fx('c2_lash', 'long lines thrown round a body that floats, behind it')
def c2_lash():
    return dict(looks=[[glyph([(0, dict(p=f'c2_lasha_{i}', s=4.8, at=(0, 0, -0.7))), (1, dict(p=f'c2_lashb_{i}')), (2, dict(p=f'c2_lashc_{i}'))], 3, bb='center', view=4)] for i in range(LASH)])


@fx('c2_lick', 'one thin line before the body')
def c2_lick():
    return dict(looks=[[glyph([(0, dict(p=f'c2_licka_{i}', s=3.4, at=(0, 0, 0.5))), (2, dict(p=f'c2_lickb_{i}'))], 3, bb='center', view=4)] for i in range(6)])


# ---------------------------------------------------------------------------------------------------------------- out of the sky
BOLTS = 6


def fall(seed, w, h):
    rnd = SP.Rng(seed)
    x1 = w * 0.5
    pts = SP.jag((w * rnd(0.22, 0.78), 1), (x1, h - 3), 0.15, rnd, 6)
    pts = [(min(w - 6, max(6, x)), min(h - 2, max(1, y))) for x, y in pts]
    tw = []
    for i, q, r in twigs(rnd, pts, 7, h * 0.30, 0.10, 0.80):  # the forks of a bolt go down
        x0, y0 = q[0]
        tw.append((i, [(x, y0 + abs(y - y0)) for x, y in q], r))
    return rnd, pts, tw


for _j in range(3):
    @family(11 + _j, 'c2_bolt' + 'abc'[_j], BOLTS, 112, 256)
    def _bolt(k, w, h, j=_j):
        rnd, pts, tw = fall(1700 + 31 * k, w, h)
        cv = canvas(w, h, 1700 + k + 40 * j)
        if j == 2:
            rest(cv, rnd, pts, 0.7, 5)
        else:
            lay(cv, pts, *((1.8, 1.5) if j == 0 else (0.95, 0.8)), 0, 1, tw if j == 0 else [t for t in tw if int(t[0] * 97) % 2], glow=2.2 if j == 0 else 1.2)   # (a fork and its own twig have the same place on the line)
        flesh(cv, 0.3 * (j == 0))
        cv.a = cv.a * np.where(cv.n < SP.sstep(-4, 40, cv.y), 1, 0)
        return cv.rgba()


for _j in range(2):
    @family(14 + _j, 'c2_call' + 'ab'[_j], BOLTS, 256)
    def _call(k, w, h, j=_j):
        """a line out of the sky into the point in the middle of the lower edge; one or two thinner ones run into it on its way"""
        rnd = SP.Rng(1800 + 37 * k)
        cv = canvas(w, h, 1800 + k + 40 * j)
        g = 1 if k % 2 else -1
        hold = lambda pts: [(min(w - 2, max(2, x)), min(h - 2, max(2, y))) for x, y in pts]
        trunk = hold(SP.jag((w / 2 + g * rnd(0.05, 0.42) * w / 2, 1), (w / 2, h - 2), 0.15, rnd, 6))
        more = []
        for i in range(1 + k % 2):
            m = trunk[int(rnd(0.38, 0.72) * len(trunk))]
            side = -g if i == 0 else g
            more.append((m, hold(SP.jag((w / 2 + side * rnd(0.5, 0.95) * w / 2, rnd(0.04, 0.4) * m[1]), m, 0.18, rnd, 5))))
        if j:
            lay(cv, trunk, 0.6, 0.95, 0.35, 1, (), glow=1.0)
            rest(cv, rnd, more[0][1], 0.6, 2)
        else:
            lay(cv, trunk, 0.9, 1.45, 0, 1, twigs(rnd, trunk, 5, 44, 0.05, 0.8), glow=1.8)
            for _m, q in more:
                lay(cv, q, 0.5, 0.8, 0, 1, twigs(rnd, q, 3, 30, 0.05, 0.7), glow=1.2)
        return flesh(cv).rgba()


@fx('c2_bolt', 'a bolt out of the sky into the water')
def c2_bolt():
    look = lambda i: [glyph([(0, dict(p=f'c2_boltb_{i}', s=(4.8, 11.0))), (1, dict(p=f'c2_bolta_{i}')), (3, dict(p=f'c2_boltb_{i}')), (4, dict(p=f'c2_boltc_{i}'))], 6, pos=(0, 5.47, 0), bb='vertical', view=5),
                      glyph([(0, dict(p='ring_0', s=0.4, a=0.95)), (3, dict(p='ring_1', s=1.6, a=0.9)), (6, dict(s=2.5, a=0.5))], 6, floor=0.05, view=3)]
    return dict(looks=[look(i) for i in range(BOLTS)])


@fx('c2_call', 'thin lines out of the sky into the point of the spear')
def c2_call():
    return dict(looks=[[glyph([(0, dict(p=f'c2_callb_{i}', s=7.0, at=(0, 3.46, -0.05))), (1, dict(p=f'c2_calla_{i}')), (2, dict(p=f'c2_callb_{i}'))], 3, bb='center', view=5)] for i in range(BOLTS)])


# ---------------------------------------------------------------------------------------------------------------- water
@family(4, 'c2_ring', 2, 256, first=8)
def _ring(k, w, h):
    """a ring wave: a narrow crest that catches the light here and there, a dark trough inside it, a second lower crest behind"""
    x, y = paint.grid(w, h)
    d, th = np.hypot(x, y), np.arctan2(y, x)
    u, v = np.cos(th), np.sin(th)
    rad = 0.90 + 0.035 * (SP.value(1120 + k, u * 2 + 10, v * 2 + 10) - 0.5) + 0.014 * (SP.value(1122, u * 7 + 10, v * 7 + 10) - 0.5)
    lit = SP.sstep(0.30 + 0.14 * k, 0.62 + 0.14 * k, SP.value(1124 + k, u * 3.4 + 30, v * 3.4 + 30))
    thick = (0.013, 0.010)[k] * (0.6 + 0.8 * SP.value(1126, u * 3 + 20, v * 3 + 20))
    one = lambda r, t: np.clip(1.5 - np.abs(d - r) / t, 0, 1)
    crest = np.maximum(one(rad, thick) * lit, 0.6 * one(rad - 0.085, 0.8 * thick) * SP.sstep(0.45, 0.75, SP.value(1128, u * 3 + 40, v * 3 + 40)))
    trough = one(rad - 2.6 * thick, 1.4 * thick) * (0.3 + 0.7 * lit)
    a = np.maximum((0.92, 0.8)[k] * crest, (0.42, 0.34)[k] * trough)
    return paint.rgba(np.where((crest > 0.25)[..., None], (0.93, 0.985, 1.0), (0.10, 0.30, 0.42)), a, 1120 + k, 0.3)


@fx('c2_wave', 'a low ring wave')
def c2_wave():
    return [glyph([(0, dict(p='c2_ring_0', s=0.5, a=0.95, at=(0, 0.04, 0))), (4, dict(s=1.8, a=0.9)), (9, dict(p='c2_ring_1', s=3.2, a=0.75)), (15, dict(s=4.4, a=0.1))], 15, flat=True, view=3)]


@family(0, 'c2_rise', 6, 128, 152, first=8)
def _rise(k, w, h):
    """drops that have left the water: round ones and a few drawn out, the smaller the higher"""
    rnd = SP.Rng(1900 + 7 * k)
    cv = canvas(w, h, 1900 + k, WATER)
    for i in range(14):
        v = (i + rnd()) / 14
        r = 1.0 + 1.9 * v * rnd(0.4, 1.0)
        x, y, ln = w / 2 + (w / 2 - 7) * rnd(-1, 1), 6 + v * (h - 12), r * rnd(0.2, 1.6)
        cv.stroke([(x, y - ln / 2), (x, y + ln / 2)], [r, r * 0.9], 0.95, 0.42)
        cv.stroke([(x - 0.25 * r, y - ln / 2 - 0.2 * r), (x - 0.25 * r, y)], [r * 0.45, r * 0.3], 1, 1)
    return cv.rgba()


@family(1, 'c2_drip', 4, 48, 72, first=8)
def _drip(k, w, h):
    """drops that fall, each with a short thread behind it"""
    rnd = SP.Rng(1950 + 7 * k)
    cv = canvas(w, h, 1950 + k, WATER)
    for i in range(8):
        x, y, r = w / 2 + (w / 2 - 4) * rnd(-1, 1), 10 + (h - 14) * (i + rnd()) / 8, rnd(1.3, 2.4)
        cv.stroke([(x, y - r * rnd(2, 4)), (x, y)], [0.2, r * 0.45], 0.8, 0.5)
        cv.dot(x, y, r * 1.2, r * 1.5, 0, 0.98, 0.8)
    return cv.rgba()


@family(2, 'c2_spray', 6, 256, 162, first=8)
def _spray(k, w, h):
    """drops that fly away from the lens, in loose swarms: every one drawn out a little towards the middle, the outer ones bigger"""
    rnd = SP.Rng(1980 + 7 * k)
    cv = canvas(w, h, 1980 + k, WATER)
    swarms = [(rnd(0, 6.283), rnd(0.35, 0.9)) for _ in range(4)]
    for i in range(34):
        a, d = swarms[i % 4]
        a, d = a + rnd(-0.8, 0.8), min(1.0, max(0.12, d + rnd(-0.35, 0.35)))
        x, y = w / 2 + d * (w / 2 - 5) * math.cos(a), h / 2 + d * (h / 2 - 5) * math.sin(a)
        r, ln = 0.7 + 1.7 * d * rnd(0.2, 1.0) ** 1.5, (2 + 10 * d) * rnd(0.3, 1.0)
        dx, dy = (w / 2 - x) / max(1, math.hypot(w / 2 - x, h / 2 - y)), (h / 2 - y) / max(1, math.hypot(w / 2 - x, h / 2 - y))
        cv.stroke([(x, y), (x + dx * ln, y + dy * ln)], [r, 0.25], 0.95, rnd(0.6, 1.0))
    return cv.rgba()


def petals(w, h, seed, n):
    rnd = SP.Rng(seed)
    cv = canvas(w, h, seed, PINK)
    for i in range(n):
        a, d = rnd(0, 6.283), 25 * rnd(0.05, 1.0) ** 0.7
        x, y, q, r = w / 2 + d * math.cos(a), h / 2 + d * math.sin(a), rnd(0, 3.14), rnd(4.6, 7.4)
        cv.dot(x, y, r, r * rnd(0.5, 0.8), q, 0.98, rnd(0.25, 0.75))
        cv.dot(x + 0.2 * r * math.cos(q), y + 0.2 * r * math.sin(q), r * 0.45, r * 0.3, q, 1, rnd(0.8, 1.0))
    return cv.rgba()


@family(3, 'c2_petal', 6, 64, first=8)
def _petal(k, w, h):
    """a handful of petals"""
    return petals(w, h, 2010 + 7 * k, 9 + k % 3)


@family(3, 'c2_few', 2, 64, first=14)
def _few(k, w, h):
    """three of them"""
    return petals(w, h, 2060 + 7 * k, 3)


@fx('c2_rise', 'drops that leave the water and rise')
def c2_rise():
    return dict(looks=[[glyph([(0, dict(p=f'c2_rise_{i}', s=(1.2, 0.5), a=0.95, at=(0, 0.18, 0))), (4, dict(s=(1.2, 1.2), at=(0, 0.55, 0))), (12, dict(a=0.85, s=(1.15, 1.44), at=(0, 0.98, 0))), (16, dict(a=0.1, at=(0, 1.12, 0)))],
                              16, bb='vertical', view=3)] for i in range(6)])


@fx('c2_drip', 'drops that fall from her feet')
def c2_drip():
    return dict(looks=[[glyph([(0, dict(p=f'c2_drip_{i}', s=(0.42, 0.3), at=(0, -0.1, 0))), (3, dict(s=(0.42, 0.62), at=(0, -0.28, 0))), (6, dict(at=(0, -0.66, 0))), (9, dict(at=(0, -1.22, 0), a=0.6))], 9, bb='vertical', view=3)] for i in range(4)])


@fx('c2_spray', 'drops that the wind carries away from the lens')
def c2_spray():
    return dict(looks=[[glyph([(0, dict(p=f'c2_spray_{i}', s=(2.6, 1.65), at=(0, 0, 0.3), a=0.9)), (4, dict(at=(0.1, 0.1, -2.4))), (7, dict(at=(0.2, 0.0, -4.6), a=0.4))], 7, bb='center', view=3)] for i in range(6)])


@family(5, 'c2_front', 3, 256, 72, first=8)
def _front(k, w, h):
    """seen from above: a line of foam that runs over the water, its front edge (up) sharp and scalloped, torn threads behind it"""
    x, y = paint.grid(w, h)
    edge = 0.50 + 0.30 * (paint.fbm(1140 + 5 * k, x * 2.4 + 5, 0 * x + 3, 3) - 0.5) + 0.16 * (SP.value(1144 + k, x * 9 + 30, 0 * x + 7) - 0.5)
    back = np.maximum(edge - y, 0)                            # how far behind its front a texel lies
    much = np.where(back <= 0, 0, 0.92 * np.exp(-(back / 0.20) ** 1.2) + 0.40 * np.exp(-back / 0.55) * SP.sstep(0.42, 0.66, paint.fbm(1148 + k, x * 5, y * 1.2, 3)))
    much = much * SP.sstep(1.0, 0.72, np.abs(x)) * (0.35 + 0.65 * SP.sstep(0.25, 0.6, paint.fbm(1152 + k, x * 1.6 + 9, 0 * x + 2, 2)))
    n = paint.lace(1156 + 9 * k, x * 1.8, y * 0.5, 4.2)
    a = SP.sstep(1.0 - much, 1.18 - much, n)
    return paint.rgba(paint.mix((0.66, 0.87, 0.95), (1, 1, 1), SP.sstep(0.2, 0.8, a * much + 0.2 * n)), 0.92 * a, 1140 + k, 0.4)


@fx('c2_front', 'a line of foam that the wind drives over the water')
def c2_front():
    return dict(looks=[[glyph([(0, dict(p=f'c2_front_{i}', s=(6.4, 1.8), a=0.4, at=(0, 0.045, 0))), (2, dict(a=0.95, at=(0, 0.045, 1.5))), (8, dict(s=(7.2, 1.7), a=0.85, at=(0, 0.045, 5.0))), (13, dict(s=(7.8, 1.5), a=0.1, at=(0, 0.045, 7.0)))], 13, flat=True, view=3)] for i in range(3)])


@fx('c2_shin', 'water that breaks at a leg')
def c2_shin():
    return dict(looks=[[burst(0.16, side)[0]] for side in 'rl'])


@fx('c2_gather', 'petals from all round into the place where a body will be')
def c2_gather():
    def way(i, a, y):
        at = lambda r, d, h: (r * math.cos(math.radians(a + d)), h, 0.7 * r * math.sin(math.radians(a + d)))
        return glyph([(0, dict(p=f'c2_petal_{i % 6}', s=0.62, a=0.3, at=at(1.8, 0, y + 0.35))), (3, dict(s=0.80, a=0.98, at=at(1.25, 40, y + 0.18), q=turn('z', 60))), (6, dict(s=0.78, at=at(0.68, 90, y), q=turn('z', 130))),
                      (9, dict(s=0.60, at=at(0.12, 150, 0.92 + 0.70 * (y - 0.92)), q=turn('z', 190)))], 9, bb='vertical', view=3)
    return dict(looks=[[way(i + 2 * j, 360 * i / 5 + 24 * j, (0.35, 1.5, 0.8, 1.9, 1.15)[(i + j) % 5]) for i in range(5)] for j in range(3)])


@fx('c2_part', 'petals out of the place where she stood, up and away with the wind')
def c2_part():
    def way(i, a, y):
        at = lambda r, d, h, w: (r * math.cos(math.radians(a + d)) + w, h, 0.7 * r * math.sin(math.radians(a + d)))
        return glyph([(0, dict(p=f'c2_petal_{i % 6}', s=0.70, a=0.98, at=at(0.10, 0, y, 0))), (3, dict(s=0.82, at=at(0.55, 35, y + 0.10, 0.12), q=turn('z', 45))), (8, dict(s=0.76, a=0.95, at=at(0.95, 70, y + 0.42, 0.70), q=turn('z', 110))),
                      (14, dict(s=0.60, a=0.1, at=at(1.15, 95, y + 0.95, 1.75), q=turn('z', 170)))], 14, bb='vertical', view=3)
    return dict(looks=[[way(i + 2 * j, 360 * i / 5 + 24 * j, (0.40, 1.45, 0.85, 1.80, 1.15)[(i + j) % 5]) for i in range(5)] for j in range(3)])


@fx('c2_leaves', 'the last of them, few and slow: they drift on with the wind and sink to the water; with the sound of the same moment of her own fight')
def c2_leaves():
    def way(i, x, y, z, far, late):                           # (not the petals of her fight: they are dark on this water, and the game leaves their leaves hanging in the air when play begins)
        at = lambda u, h: (x + far * u, y + h, z)
        return glyph([(0, dict(p=f'c2_few_{i % 2}', s=0.70, a=0.98, at=at(0, 0))), (7 + late, dict(at=at(0.34, 0.32), q=turn('z', 70))), (15 + late, dict(at=at(0.66, 0.12), q=turn('z', 150))), (23 + late, dict(at=at(0.88, -0.42), a=0.9, q=turn('z', 215))),
                      (29 + late, dict(s=0.6, at=at(1.0, -0.95), a=0.1, q=turn('z', 260)))], 29 + late, bb='vertical', view=3)
    return dict(looks=[[way(0, 0.15, 1.75, 0.1, 3.3, 0), way(1, 0.0, 1.35, -0.3, 2.3, 2), way(1, 0.3, 1.05, 0.3, 4.1, 1), way(0, -0.1, 1.55, 0.4, 1.5, 3)]], before=['function rlk:boss/scarlet/fx/snd/petal_break'])
