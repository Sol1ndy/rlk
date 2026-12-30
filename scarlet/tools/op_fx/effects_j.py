"""The effects of the breaking of the seal (tools/story/scene_j.py, 156 .. 200). Lives in ticks, sizes in blocks. An effect is seen from the tick after its call on. All are turned to the lens;
the lens stands west of her, so the wave is on the left of the picture.

name          place             lives   what it takes up, how to use it
j_feed        her left wrist    2       the lightning of the wave goes over into the one on her wrist: threads from the left into the middle, 0.9 across; one call is one flicker
j_tear        her left wrist    5       a crack goes through the seal: forks out of the middle for a tick, one or two of them long, 1.1 across, then pieces of them
j_burst       her left wrist    7       it bursts: the same half as large again for two ticks, and seven thin splinters of lightning that fly apart, each its own way, and fall
"""
import math

import skill_fx_paint as SP

from . import paint
from .card import glyph, turn
from .effects import fx
from .effects_c2 import lay, rest, twigs
from .paint import canvas, flesh, many

FIRST = 0xEC00                                                # this file's 256 characters


def family(row, stem, n, w, h=None, first=0):
    """n pictures <stem>_0 ... from character `first` of the row of 16 on"""
    paint.block(FIRST + 16 * row + first)
    return many(stem, n, w, h)


@family(0, 'j_feed', 4, 128)
def _feed(k, w, h):
    """two or three threads from the left edge into the middle, where they wind once round it"""
    rnd, c = SP.Rng(9700 + 23 * k), w / 2
    cv = canvas(w, h, 9700 + k)
    for i in range(2 + k % 2):
        a = c + rnd(-0.55, 0.50) * c
        pts = SP.jag((rnd(2, 14), a), (c + rnd(-4, 6), c + rnd(-7, 7)), 0.16, rnd, 5)
        lay(cv, pts, 0.7, 1.4, 0, 1, twigs(rnd, pts, 2, 18, 0.15, 0.7, 0.3), glow=1.2, tip=0.2)
    p = [(c + 13 * math.cos(u) + rnd(-2, 2), c + 5 * math.sin(u) + rnd(-2, 2)) for u in (0.4, 1.2, 2.0, 2.9, 3.7, 4.6)]
    lay(cv, p, 1.2, 0.6, glow=1.0, tip=0.2)
    return flesh(cv, 0.15).rgba()


# the forks of a crack: [direction in degrees (0 right, 90 up), length]: no two alike, never a star
FORKS = (((165, 0.95), (62, 0.80), (-105, 0.50)), ((143, 0.55), (88, 0.95), (-62, 0.70)), ((131, 0.95), (-12, 0.80), (-150, 0.45)), ((152, 0.80), (71, 0.55), (-40, 0.92)))


@family(1, 'j_tear', 8, 160)
def _tear(k, w, h):
    """0 .. 3 whole, 4 .. 7 what is left of each a moment later"""
    rnd, c = SP.Rng(9800 + 37 * (k % 4)), w / 2
    cv = canvas(w, h, 9800 + k)
    for deg, ln in FORKS[k % 4]:
        a, r = math.radians(deg + rnd(-8, 8)), c * 0.96 * ln
        pts = SP.jag((c + 4 * math.cos(a), c - 4 * math.sin(a)), (c + r * math.cos(a), c - r * math.sin(a)), 0.17, rnd, 5)
        tw = twigs(rnd, pts, 3, 26 * ln, 0.25, 0.85, 0.5)
        if k < 4:
            lay(cv, pts, 1.4, 0.5, 0, 1, tw, glow=1.2, tip=0.2)
        else:
            rest(cv, rnd, pts, 0.7, 2)
    return flesh(cv, 0.18 * (k < 4)).rgba()


@family(2, 'j_bit', 6, 56, 28)
def _bit(k, w, h):
    """a splinter of lightning: one kinked needle, a side one on every other"""
    rnd = SP.Rng(9900 + 13 * k)
    cv = canvas(w, h, 9900 + k)
    pts = SP.jag((3, h / 2 + rnd(-5, 5)), (w - 3, h / 2 + rnd(-5, 5)), 0.22, rnd, 3)
    lay(cv, pts, 1.1, 0.4, 0, 1, twigs(rnd, pts, 1, 13, 0.3, 0.6, 0) if k % 2 else (), glow=0.8, tip=0.35)
    return flesh(cv, 0.12).rgba()


@fx('j_feed', "the wave's lightning goes over into that of her wrist, one flicker")
def j_feed():
    return dict(looks=[[glyph([(0, dict(p=f'j_feed_{i}', s=0.9, at=(-0.04, 0, 0.17)))], 2, bb='center', tags=('rlk_st_wrist',)), glyph([(0, dict(p=f'wrist_{(3 * i) % 8}', s=0.46, at=(0, 0, 0.16)))], 2, bb='center', tags=('rlk_st_wrist',))] for i in range(4)])


@fx('j_tear', 'a crack goes through the seal')
def j_tear():
    return dict(looks=[[glyph([(0, dict(p=f'j_tear_{i}', s=1.1, at=(0, 0, 0.19))), (2, dict(p=f'j_tear_{4 + i}', s=1.15)), (5, dict(a=0.5))], 5, bb='center')] for i in range(4)])


# the splinters: (the way in the picture: x to the right, y up), size, ticks, turn on the way
BITS = ((-0.62, 0.42, 0.20, 6, 40), (-0.24, 0.70, 0.25, 7, -30), (0.28, 0.52, 0.16, 6, 55), (0.66, 0.34, 0.22, 7, -45), (0.74, -0.06, 0.14, 6, 25), (0.38, -0.42, 0.18, 5, -60), (-0.72, -0.14, 0.20, 6, -25))


@fx('j_burst', 'the seal bursts: splinters of lightning fly apart and fall')
def j_burst():
    def bit(i, x, y, s, life, spin):
        way = math.degrees(math.atan2(y, x))
        return glyph([(0, dict(p=f'j_bit_{i % 6}', s=(2 * s, s), at=(0.25 * x + 0.13 * (i % 3 - 1), 0.25 * y - 0.09 * (i % 2), 0.2), q=turn('z', way))), (2, dict(at=(0.70 * x, 0.70 * y, 0.22), s=(1.7 * s, 0.75 * s), q=turn('z', way + 0.4 * spin))),
                      (life - 2, dict(at=(x, y - 0.08, 0.22), s=(1.2 * s, 0.45 * s), q=turn('z', way + spin))), (life, dict(at=(1.08 * x, y - 0.24, 0.22), s=(0.5 * s, 0.2 * s), a=0.15))], life, bb='center')
    out = [glyph([(0, dict(p='j_tear_1', s=1.6, at=(0, 0, 0.2))), (1, dict(p='j_tear_2', s=1.7)), (2, dict(p='j_tear_6', s=1.8)), (4, dict(a=0.4))], 4, bb='center')]
    return dict(looks=[out + [bit(i, *b) for i, b in enumerate(BITS)]])
