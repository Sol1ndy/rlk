"""The effects of the farewell before the gate (tools/story/scene_i.py). Lives in ticks, sizes in blocks (see the head of tools/build_story_fx.py).

name          place                        direction        lives   what it takes up, how to use it
i_veil        the ground under the place   0 (south)        17      the skin of the vortex where somebody steps through it: rags of it, 2 wide, 2.9 high, that bulge and tear off. 3 ticks before the
              where he comes out                                    body is there; the body stands .15 behind them
i_part        her feet                     any              26      petals out of the place where she stood, up and away to the left of the picture: call it four times, 2 ticks apart
i_stream      her feet                     any              44      the last of them: they drift past 플레이어 to the left of the picture and sink to the water
i_loose       a place in the air           any              60      two petals that sail down to the left of the picture
i_steel       the mouth of the scabbard    any              6       the light on an inch of steel: a line .3 long that runs from the guard to the scabbard (to the lower left in the picture)
"""
import numpy as np
import skill_fx_paint as SP

from . import paint
from .card import glyph, turn
from .effects import fx
from .paint import many, pic

paint.block(0xEB00)
DARK, MID, PALE = (np.array(c, float) for c in ((0x12, 0x0A, 0x28), (0x56, 0x38, 0xB4), (0xB4, 0x9C, 0xFF)))      # the colours of the vortex


@many('i_veil', 5, 96, 144)
def _veil(k, w, h):
    y, x = np.mgrid[0:h, 0:w]
    u, v = (x + .5) / w * 2 - 1, (y + .5) / h * 2 - 1
    bend = u + .22 * np.sin(2.6 * v + .5 * k) + .10 * k * v * u
    long = SP.value(501, bend * 5.0 + 9, v * 1.5 + 5 + .16 * k) * .62 + SP.value(502, bend * 13 + 30, v * 3.2 + 9 + .3 * k) * .38          # strands that hang and are drawn aside
    body = 1 - np.hypot(u / .92, v / .97) ** 2.4
    a = np.clip((body * 1.35 + long * 1.1 - .72 - .235 * k) * 7, 0, 1)
    light = np.clip((long - .43) * 2.5, 0, 1)
    c = np.where(light[..., None] < .5, DARK + (MID - DARK) * (2 * light[..., None]), MID + (PALE - MID) * (2 * light[..., None] - 1))
    return np.dstack([c, 255 * a]).round().astype(np.uint8)


@pic('i_steel', 64, 8)
def _steel(w, h):
    y, x = np.mgrid[0:h, 0:w]
    u, v = (x + .5) / w * 2 - 1, (y + .5) / h * 2 - 1
    a = np.clip((1 - np.abs(u) ** 1.6 - np.abs(v) * 1.5) * 3, 0, 1)
    c = np.array((0xD8, 0xE2, 0xFF), float) + (255 - np.array((0xD8, 0xE2, 0xFF), float)) * np.clip(1.4 - 2.2 * np.abs(v), 0, 1)[..., None]
    return np.dstack([c, 255 * a]).round().astype(np.uint8)


@fx('i_veil', 'the skin of the vortex round somebody who steps out of it')
def i_veil():
    def rag(x, z, g, late):
        keys = [(0, dict(p='i_veil_0', s=(1.5 * g, 2.2), a=.98, at=(x, 1.2, z))), (3 + late, dict(p='i_veil_1', s=(1.8 * g, 2.5), at=(x, 1.28, z + .08))), (6 + late, dict(p='i_veil_2', s=(2.0 * g, 2.7), at=(1.15 * x, 1.32, z + .1))),
                (9 + late, dict(p='i_veil_3', s=(2.15 * g, 2.85), at=(1.3 * x, 1.36, z + .08))), (12 + late, dict(p='i_veil_4', s=(2.25 * g, 2.9), a=.8, at=(1.4 * x, 1.4, z))), (15 + late, dict(a=.1))]
        return glyph(keys, 15 + late, view=4)
    return [rag(-.12, .1, 1, 0), rag(.14, .16, -1, 2)]


def sail(p, s0, points, life, start=0.0, view=3):
    """a petal picture on its way through points [(share of the life, left, up, towards the lens)], turning over as it goes"""
    keys = [(0, dict(p=p, s=s0, a=.98, at=(-points[0][1], points[0][2], points[0][3]), q=turn('z', start)))]
    for i, (share, x, y, z) in enumerate(points[1:]):
        end = i == len(points) - 2
        keys.append((round(share * life), dict(at=(-x, y, z), q=turn('z', start - 75 * (i + 1)), s=s0 * (.8 if end else 1), **(dict(a=.1) if end else {}))))
    return glyph(keys, life, bb='vertical', view=view)


@fx('i_part', 'petals out of the place where she stood, up and away with the wind')
def i_part():
    def way(i, j):
        y, x = (.35, 1.45, .8, 1.85, 1.15)[(i + j) % 5], (-.16, .05, .18, -.04, .12)[(i + 2 * j) % 5]
        far = (1.3, 2.1, 1.0, 1.7, 2.6)[(2 * i + j) % 5]
        return sail(f'c2_petal_{(i + 2 * j) % 6}', .62, [(0, x, y, 0), (.2, x + .22, y + .10, .1), (.55, x + .45 * far, y + .42, .1), (1, x + far, y + .55 + .1 * (i % 3), 0)], 20 + 3 * (i % 3), 40 * i)
    return dict(looks=[[way(i, j) for i in range(5)] for j in range(3)])


@fx('i_stream', 'the last of them: past him and down to the water; with the sound of the same moment of her own fight')
def i_stream():
    ways = ((.55, 1.75, 5.2, 34, 0), (.1, 1.35, 4.2, 38, 1), (.0, 1.95, 6.0, 40, 0), (.3, .95, 3.4, 36, 1), (-.1, 1.55, 4.8, 44, 1), (.2, 2.15, 6.6, 42, 0), (.1, .65, 2.6, 34, 1))
    return dict(looks=[[sail(f'c2_few_{p}', .6, [(0, x, y, 0), (.22, x + .2 * far, y + .28, .1), (.5, x + .5 * far, y + .16, .15), (.76, x + .78 * far, y - .22, .1), (1, x + far, max(.1, y - .75), 0)], life, 50 * i) for i, (x, y, far, life, p) in enumerate(ways)]],
                before=['function rlk:boss/scarlet/fx/snd/petal_break'])


@fx('i_loose', 'two petals that sail by')
def i_loose():
    return [sail('c2_few_0', .34, [(0, 0, 0, 0), (.25, .35, -.12, 0), (.5, .62, -.42, 0), (.75, 1.1, -.55, 0), (1, 1.35, -.95, 0)], 60, 20)]


@fx('i_steel', 'the light on an inch of steel')
def i_steel():
    q = turn('z', 28)
    return [glyph([(0, dict(p='i_steel', s=(.10, .035), a=.98, at=(-.05, -.02, .06), q=q)), (2, dict(s=(.30, .045), at=(-.12, -.06, .06))), (4, dict(s=(.16, .03), at=(-.2, -.1, .06))), (6, dict(s=(.04, .02), a=.4))], 6, bb='center', view=3)]
