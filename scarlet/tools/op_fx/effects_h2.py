"""The effects of the words after the last fight and of the way out (tools/story/scene_h2.py, scene h, 250 .. 1985). Nothing here shines. Lives in ticks, sizes in blocks (see the head of tools/build_story_fx.py).

name          place                        direction        lives   what it is, how to use it
h2_ash        the middle of what goes to   any              30      dark flakes with a few gilded ones: they come away close together, then the wind takes them to the right of the picture, up a little and apart. Three looks
              ash
h2_flakes     in the air                   any              46      the last of it, seen from the other side: five single flakes that go past to the left of the picture, over 2.5
h2_sunk       on the water, where the      any              30      a ring that is not whole, and foam that is drawn into its middle: something long has gone under there
              handle went under
h2_drawn      the middle of the tear       away from it     12      four petals and four thin threads of water that start 2.4 to 3.6 ahead and are drawn into the tear, faster and faster. Three looks: every 2 or 3 ticks
h2_pull       on the water under the tear  away from it     14      pale streaks on the water that run towards the tear. Three looks
h2_rush       5 blocks ahead of the lens   any              10      three petals a call that come from there and go past the lens at the edges of the picture. Four looks
h2_tear       the middle of the tear       where people     stays   the tear as it stands open, there at once and in the size SIZE (for a picture that begins with it); any other one goes. rift_close shuts it
                                           are
"""
import math

import numpy as np

from . import paint
from .card import CARD, NEW, TAG, glyph, turn
from .effects import RIFT, fx
from .paint import SP, many, rgba

paint.block(0xEA00)
SIZE = (5.4, 4.6)                                             # the scale of the open tear: 2.5 wide, 4.5 high (as far as it gapes in scene_h2.py)
ASH, DUSK, GILT, PALE = (0.10, 0.08, 0.15), (0.25, 0.20, 0.33), (0.72, 0.53, 0.24), (0.86, 0.95, 1.0)


def chips(k, w, h, n, spread, big, gilt, rag=False):
    """n small irregular chips round the middle of the cell; rag: the cloud has a torn outline, a few chips stand off it"""
    rnd = SP.Rng(6100 + 31 * k + n)
    rgb, a = np.zeros((h, w, 3)), np.zeros((h, w))
    yy, xx = np.mgrid[0:h, 0:w]
    for i in range(n):
        r, phi = spread * math.sqrt(rnd(0, 1)), rnd(0, 2 * math.pi)
        if rag:
            r *= (0.75 + 0.45 * math.sin(2 * phi + 1.7 * k) * math.sin(3 * phi + k)) * (1.3 if i % 5 == 0 else 1)
        x, y, b, q = w / 2 + r * w / 2 * math.cos(phi), h / 2 + r * h / 2 * math.sin(phi), rnd(0.8, big), rnd(0, math.pi)
        u, v = (xx - x) * math.cos(q) + (yy - y) * math.sin(q), (yy - y) * math.cos(q) - (xx - x) * math.sin(q)
        on = np.abs(u) + np.abs(v) * rnd(1.2, 2.4) + 0.35 * u * (1 if i % 2 else -1) < b
        c = np.array(GILT if rnd(0, 1) < gilt else ASH if rnd(0, 1) < 0.6 else DUSK) * rnd(0.85, 1.15)
        rgb[on], a[on] = c, 0.95
    return rgba(rgb, a, 6100 + k)


@many('h2_ash', 3, 64)
def _ash(k, w, h):
    return chips(k, w, h, 190, 0.62, 2.9, 0.06, True)


@many('h2_thin', 3, 64)
def _thin(k, w, h):
    return chips(10 + k, w, h, 62, 0.94, 2.1, 0.09)


@many('h2_flake', 4, 10)
def _flake(k, w, h):
    return chips(20 + k, w, h, 2 + k % 2, 0.35, 2.6, 0.5 if k == 1 else 0.0)


@many('h2_thread', 3, 40, 6)
def _thread(k, w, h):
    """a drop drawn out by the wind: a thin thread, thicker at the end that goes ahead (to the right)"""
    x, y = paint.grid(w, h)
    a = np.clip(1 - np.abs(y - 0.12 * np.sin(3 * x + 2 * k)) * (3.4 - 1.8 * (x + 1) / 2), 0, 1) * np.clip((x + 1) * 0.9, 0, 1) * (x < 0.92)
    return rgba(np.broadcast_to(PALE, (h, w, 3)), 0.85 * a, 6160 + k)


@many('h2_streak', 3, 64, 24)
def _streak(k, w, h):
    """pale broken lines on the water, all of them one way"""
    x, y = paint.grid(w, h)
    rnd, a = SP.Rng(6180 + k), np.zeros((h, w))
    for i in range(5):
        at, x0, x1 = rnd(-0.85, 0.85), rnd(-1, -0.1), rnd(0.1, 1)
        line = np.clip(1 - np.abs(y - at - 0.10 * np.sin(4 * x + i)) * 11, 0, 1) * (x > x0) * (x < x1)
        a = np.maximum(a, line * np.clip((x - x0) * 2, 0, 1) * np.clip((x1 - x) * 3, 0, 1))
    return rgba(np.broadcast_to(PALE, (h, w, 3)), 0.62 * a * (paint.fbm(6190 + k, 6 * x, 3 * y) > 0.40), 6180 + k)


@many('h2_broken', 2, 96)
def _broken(k, w, h):
    """a thin ring with gaps, a little foam inside it"""
    x, y = paint.grid(w, h)
    r, phi = np.hypot(x, y), np.arctan2(y, x)
    gap = 0.5 + 0.5 * np.sin(2 * phi + 1.3 * k) * np.sin(5 * phi + k)
    ring = np.clip(1 - np.abs(r - 0.80 - 0.03 * np.sin(3 * phi + k)) * 26, 0, 1) * np.clip(1.6 * gap, 0, 1)
    foam = np.clip(1 - np.abs(r - 0.34 - 0.10 * np.sin(4 * phi + 2 * k)) * 7, 0, 1) * (paint.fbm(6200 + k, 7 * x, 7 * y) > 0.52)
    return rgba(np.broadcast_to(PALE, (h, w, 3)), np.maximum(0.8 * ring, 0.6 * foam), 6200 + k)


@fx('h2_ash', 'what she carried goes to ash, and the wind takes it to the right of the picture')
def h2_ash():
    def cloud(j, i):
        a, late = 2.1 * i + 0.8 * j, i % 3
        x, y = 0.20 * math.cos(a), 0.22 * math.sin(a)
        far, up = 1.9 + 0.7 * ((i + j) % 3), 0.30 + 0.30 * ((2 * i + j) % 3)
        at = lambda u: (x + far * u, y + up * u - 0.30 * u * u, 0)
        q = lambda d: turn('z', -d)
        return glyph([(0, dict(p=f'h2_ash_{(i + j) % 3}', s=0.46, a=0.98, at=at(0), q=q(50 * i))), (4 + late, dict(s=0.58, at=at(0.05), q=q(50 * i + 6))), (11 + late, dict(p=f'h2_thin_{(i + j) % 3}', s=0.80, a=0.95, at=at(0.30), q=q(50 * i + 24))), (19 + late, dict(s=1.0, a=0.8, at=at(0.64), q=q(50 * i + 46))),
                      (28 + late, dict(s=1.15, a=0.1, at=at(1.0), q=q(50 * i + 66)))], 28 + late, bb='center', view=3, light=11)
    return dict(looks=[[cloud(j, i) for i in range(3)] for j in range(3)])


@fx('h2_flakes', 'single flakes that go past, to the left of the picture')
def h2_flakes():
    def one(i):
        x, y, far = (0.0, 0.5, -0.4, 0.8, -0.7)[i], (0.35, -0.10, 0.62, 0.12, -0.32)[i], (2.6, 2.1, 2.4, 2.9, 2.2)[i]
        at = lambda u, h: (x - far * u, y + h, 0)
        q = lambda d: turn('z', d * (1 if i % 2 else -1))
        return glyph([(0, dict(p=f'h2_flake_{i % 4}', s=0.10, a=0.15, at=at(0, 0), q=q(0))), (5, dict(a=0.95, at=at(0.12, 0.05), q=q(40))), (17, dict(at=at(0.42, 0.16), q=q(150))), (30, dict(at=at(0.72, 0.02), q=q(230))), (38 + 2 * i, dict(s=0.08, at=at(1, -0.22), a=0.1, q=q(320)))], 38 + 2 * i, bb='center', view=3, light=12)
    return dict(looks=[[one(i) for i in range(5)]])


@fx('h2_sunk', 'something long has gone under: a broken ring, foam drawn into its middle')
def h2_sunk():
    at = dict(at=(0, 0.02, 0))
    return dict(looks=[[glyph([(0, dict(p='h2_broken_0', s=0.45, a=0.9, **at)), (8, dict(s=1.5, a=0.8)), (30, dict(s=3.0, a=0.1))], 30, flat=True, view=3), glyph([(0, dict(p=None, s=0.4, **at)), (5, dict(p='h2_broken_1', a=0.75)), (14, dict(s=1.1, a=0.6)), (28, dict(s=2.0, a=0.1))], 28, flat=True, roll=130, view=3)]])


@fx('h2_drawn', 'petals and drops that the tear draws in')
def h2_drawn():
    def way(i, j):
        a, far = 2 * math.pi * (i + 0.37 * j) / 8 + 0.5 * (i % 2), 2.4 + 0.4 * ((i + 2 * j) % 4)
        x, y = 1.9 * math.cos(a), 1.35 * math.sin(a) - 0.15
        end = (0.25 * math.cos(a), 0.6 * math.sin(a))
        at = lambda u: (x + (end[0] - x) * u, y + (end[1] - y) * u, far * (1 - u))
        n = 10 + i % 3
        if i % 2:                                             # a petal; it turns over on its way
            q = lambda d: turn('z', d)
            return glyph([(0, dict(p=f'c2_petal_{(i + j) % 6}', s=0.55, a=0.15, at=at(0), q=q(40 * i))), (3, dict(a=0.95, at=at(0.07), q=q(40 * i + 40))), (n - 3, dict(at=at(0.50), q=q(40 * i + 140))), (n, dict(s=0.3, at=at(1), a=0.5, q=q(40 * i + 220)))], n, bb='center', view=3)
        aim = math.degrees(math.atan2(end[1] - y, end[0] - x))
        return glyph([(0, dict(p=f'h2_thread_{(i + j) % 3}', s=(0.12, 0.03), a=0.1, at=at(0), q=turn('z', aim))), (3, dict(s=(0.32, 0.045), a=0.8, at=at(0.10))), (n - 3, dict(s=(0.55, 0.05), at=at(0.55))), (n, dict(s=(0.30, 0.03), at=at(1), a=0.3))], n, bb='center', view=3)
    return dict(looks=[[way(i, j) for i in range(8)] for j in range(3)])


@fx('h2_pull', 'the water runs towards the tear')
def h2_pull():
    def way(i, j):
        x, far = (-1.25, -0.35, 0.55, 1.35)[i] + 0.2 * j, 3.6 - 0.5 * ((i + j) % 3)
        at = lambda u: (x * (1 - 0.55 * u), 0.03, far * (1 - u) + 0.3)
        return glyph([(0, dict(p=f'h2_streak_{(i + j) % 3}', s=(0.8, 0.36), a=0.12, at=at(0))), (4, dict(s=(1.2, 0.40), a=0.75, at=at(0.18))), (9, dict(s=(1.7, 0.36), at=at(0.60))), (14, dict(s=(1.4, 0.24), a=0.1, at=at(1)))], 14, flat=True, roll=90, view=3)
    return dict(looks=[[way(i, j) for i in range(4)] for j in range(3)])


@fx('h2_rush', 'petals and drops from ahead that go past the lens on both sides')
def h2_rush():
    def past(i, j):
        a = 0.9 + 2.09 * i + 0.75 * j
        x, y, wide = 1.15 * math.cos(a), 0.62 * math.sin(a) + 0.1, 1.5 + 0.2 * ((i + j) % 3)
        at = lambda u: (x * (1 + (wide - 1) * u), y * (1 + (wide - 1) * u), 6.0 * u ** 1.7)
        q = lambda d: turn('z', 70 * i + d * (1 if (i + j) % 2 else -1))
        return glyph([(0, dict(p=f'c2_petal_{(2 * i + j) % 6}', s=0.42, a=0.1, at=at(0), q=q(0))), (3, dict(a=0.95, at=at(0.30), q=q(70))), (6, dict(at=at(0.60), q=q(150))), (10, dict(a=0.8, at=at(1), q=q(260)))], 10, bb='center', view=3, light=13)
    return dict(looks=[[past(i, j) for i in range(3)] for j in range(4)])


@fx('h2_tear', 'the tear as it stands open, there at once')
def h2_tear():
    stands = f'components:{{"minecraft:custom_model_data":{{colors:[{0xFFFAF2}]}},"minecraft:item_model":"rlk:op/rift"}}'
    return dict(looks=[[]], before=[
        f'kill @e[type=minecraft:item_display,tag={RIFT}]',
        f'summon minecraft:item_display ~ ~ ~ {{Tags:["{TAG}","{CARD}","rlk_room","{NEW}","{RIFT}"],item:{{id:"minecraft:paper",count:1,{stands}}},item_display:"none",'
        f'brightness:{{sky:15,block:15}},view_range:4f,transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[{SIZE[0]}f,{SIZE[1]}f,1f],right_rotation:[0f,0f,0f,1f]}},data:{{w:5980,n:{{data:{{w:0}}}}}}}}',
        f'tp @e[tag={NEW}] ~ ~ ~ ~ ~', f'tag @e[tag={NEW}] remove {NEW}'])
