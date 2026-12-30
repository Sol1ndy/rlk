"""The effects of her words (tools/story/scene_c5.py), beside those of effects_c2.py. Lives in ticks, sizes in blocks (see the head of tools/build_story_fx.py).

name          place                        direction        lives   what it takes up, how to use it
c5_fall       in the air, 2.3 over water   any              12      eight drops that fall 2.2, spread over 1.7; one or two at a time, never right before the lens
c5_gust       on the water                 where it blows   8       drops torn off the water by the wind: 2.4 wide, up to 1.1 high, they fly 4 on; seen best from ahead or from the side
c5_bolt       on the water, 14 to 30 away  any              6       a bolt as high as the sky for a low lens (36), forked, thin; for far ones only
c5_ring       on the water                 any              13      the small ring of a drop that has come down, .7 across
"""
import math

from . import paint
from .card import glyph
from .effects import fx
from .effects_c2 import lay, rest, twigs
from .paint import SP, WATER, canvas, flesh, many

FIRST = 0xE500                                                # this file's 256 characters


def family(row, stem, n, w, h=None, first=0):
    paint.block(FIRST + 16 * row + first)
    return many(stem, n, w, h)


@family(0, 'c5_fall', 6, 136, 80)
def _fall(k, w, h):
    """a few drops on their way down, each drawn out a little; no two alike, none in a row with another"""
    rnd = SP.Rng(5100 + 7 * k)
    cv = canvas(w, h, 5100 + k, WATER)
    for i in range(8):
        r = 0.8 + 1.3 * rnd() ** 2
        x, y, ln = 6 + (w - 12) * (i + rnd(0.1, 0.9)) / 8, rnd(8, h - 12), r * rnd(2.2, 4.0)
        cv.stroke([(x, y - ln), (x, y + ln * 0.4)], [r * 0.25, r], 0.92, 0.5)
        cv.dot(x - 0.2 * r, y, r * 0.4, r * 0.5, 0, 1, 1)
    return cv.rgba()


@fx('c5_fall', 'a few drops that fall out of the air')
def c5_fall():
    at = lambda t: -0.0145 * t * t - 0.012 * t
    return dict(looks=[[glyph([(0, dict(p=f'c5_fall_{i}', s=(1.7, 1.0), a=0.5, at=(0, 0, 0))), *((t, dict(at=(0, at(t), 0), a=0.9)) for t in (3, 6, 9)), (12, dict(at=(0, at(12), 0), a=0.8))], 12, bb='vertical', view=3)] for i in range(6)])


@fx('c5_ring', 'the ring of a drop on the water')
def c5_ring():
    return [glyph([(0, dict(p='ring_0', s=0.12, a=0.9, at=(0, 0.04, 0))), (4, dict(p='ring_1', s=0.40, a=0.75)), (13, dict(p='ring_2', s=0.70, a=0.1))], 13, flat=True, view=3)]


@family(1, 'c5_gust', 4, 200, 92)
def _gust(k, w, h):
    """a loose handful of drops flung up, most of them low, drawn out along a flat bow; the heavy ones low, the fine ones high"""
    rnd = SP.Rng(5200 + 11 * k)
    cv = canvas(w, h, 5200 + k, WATER)
    for _ in range(30):
        up = rnd() ** 2.0
        x, y, r = rnd(12, w - 12), h - 5 - (h - 14) * up, 0.5 + 1.2 * (1 - up) * rnd() ** 1.5
        ln, a = r * rnd(2.0, 6.0), rnd(-0.7, 0.7)
        cv.stroke([(x, y), (x + ln * math.sin(a), y + ln * math.cos(a))], [r, r * 0.3], 0.95, rnd(0.5, 1.0))
    return cv.rgba()


@fx('c5_gust', 'drops the wind tears off the water')
def c5_gust():
    return dict(looks=[[glyph([(0, dict(p=f'c5_gust_{i}', s=(1.5, 0.45), at=(0, 0.25, 0), a=0.8)), (3, dict(s=(2.1, 0.95), at=(0, 0.50, 1.6))), (8, dict(s=(2.6, 1.05), at=(0, 0.34, 4.0), a=0.15))], 8, bb='vertical', view=3)] for i in range(4)])


TALL = 6
for _j in range(3):
    @family(2 + _j, 'c5_bolt' + 'abc'[_j], TALL, 128, 256)
    def _bolt(k, w, h, j=_j):
        """one long line from the upper edge to the lower one, its forks in the upper two thirds and hanging down: a, b the stroke, c what is left of it"""
        rnd = SP.Rng(5300 + 41 * k)
        pts = SP.jag((w * rnd(0.30, 0.70), 0), (w / 2, h - 3), 0.13, rnd, 7)
        tw = [t for t in twigs(rnd, pts, 6, 46, 0.06, 0.72, 0.7) if t[1][-1][1] > t[1][0][1]]
        cv = canvas(w, h, 5300 + k + 40 * j)
        if j == 2:
            rest(cv, rnd, pts, 0.5, 6)
        else:
            lay(cv, pts, *((1.05, 0.8) if j == 0 else (0.6, 0.5)), 0, 1, tw if j == 0 else tw[::2], glow=1.6 if j == 0 else 0.9)
        flesh(cv, 0.3 * (j == 0))
        return cv.rgba()


@fx('c5_bolt', 'a far bolt, as high as the sky')
def c5_bolt():
    look = lambda i: [glyph([(0, dict(p=f'c5_boltb_{i}', s=(17.0, 36.0))), (1, dict(p=f'c5_bolta_{i}')), (3, dict(p=f'c5_boltb_{i}')), (4, dict(p=f'c5_boltc_{i}'))], 6, pos=(0, 17.9, 0), bb='vertical', view=6)]
    return dict(looks=[look(i) for i in range(TALL)])
