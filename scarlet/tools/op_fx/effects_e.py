"""The effects of the entrance (tools/story/scene_e.py). Quiet things: a petal, a ring on the water; and once, at 「법칙」, lightning that runs over the water. It is a line like all lightning here (effects_c2.py): thin,
jagged, forked, white with a rim of violet, another shape every two ticks. Lives in ticks, sizes in blocks (see the head of tools/build_story_fx.py).

name          place                        direction        lives   what it takes up, how to use it
e_ring        on the water, where the      any              13      lightning runs out to all sides from the place: .7 a tick, up to 8 away; no circle: pieces of different length that go out one after the other. Low arcs stand
              spear strikes                                         on it, so that it is seen from low too
e_pass        on the water, the middle     where it runs    24      a piece of that ring, far out: 13 wide, bent a little, runs 19 ahead (.8 a tick) and falls apart on its way
              of it
e_petal       on the water, where it       any              150     one petal comes down from 1.9 over the place, swaying (40 ticks), and lies there
              comes down
e_drift       on the water                 where the wind   120     nine petals that go by low over the water, 7 ahead, some of them down onto it
                                           goes
"""
import math

import skill_fx_paint as SP

from . import paint
from .card import glyph, qmul, turn
from .effects import fx
from .effects_c2 import PINK, lay, rest, twigs
from .paint import canvas, flesh, many

paint.block(0xE600)
TAU = 2 * math.pi


# ---------------------------------------------------------------------------------------------------------------- the lightning on the water
def piece(rnd, w, r0, a0, a1, rough):
    """a jagged line round the middle of a picture from the angle a0 to a1, now nearer, now farther"""
    n = max(2, round((a1 - a0) / 0.32))
    way = [(r0 * (1 + rnd(-rough, rough)) * w / 2, a0 + (a1 - a0) * (i + (rnd(-0.25, 0.25) if 0 < i < n else 0)) / n) for i in range(n + 1)]
    way = [(w / 2 + r * math.cos(a), w / 2 + r * math.sin(a)) for r, a in way]
    pts = [way[0]]
    for p, q in zip(way, way[1:]):
        pts += SP.jag(p, q, 0.24, rnd, 3)[1:]
    return [(min(w - 3, max(3, x)), min(w - 3, max(3, y))) for x, y in pts]


@many('e_ring', 6, 256)
def _ring(k, w, h):
    """0, 1: near the spear, thick lines and long pieces. 2 .. 5: farther out, thinner, more and more of it gone"""
    rnd = SP.Rng(6100 + 37 * k)
    cv = canvas(w, h, 6100 + k)
    part, thick, reach = ((0.93, 2.0, 30), (0.88, 1.2, 28), (0.78, 1.3, 24), (0.66, 1.25, 20), (0.50, 1.1, 16), (0.30, 0.9, 10))[k]
    n = (3, 5, 6, 7, 8, 8)[k]
    a = rnd(0, TAU)
    for i in range(n):
        wide = TAU / n * part * rnd(0.55, 1.35)
        pts = piece(rnd, w, 0.80, a, a + min(wide, TAU / n * 1.12), 0.10)
        if k == 5:
            rest(cv, rnd, pts, thick, 2)
        else:
            lay(cv, pts, thick, thick * 0.7, 0, 1, twigs(rnd, pts, 3, reach, 0.1, 0.9), glow=1.4, tip=0.2)
        a += TAU / n * rnd(0.92, 1.08)
    return flesh(cv, 0.28 if k < 4 else 0).rgba()


@many('e_hop', 8, 208, 64)
def _hop(k, w, h):
    """seen from the side: a line that jumps along over the water; the last three: what is left of it"""
    rnd = SP.Rng(6200 + 19 * k)
    cv = canvas(w, h, 6200 + k)
    n = 2 + k % 3
    cut = sorted(rnd(0.15, 0.85) for _ in range(n - 1))
    xs = [5 + (w - 10) * c for c in (0.0, *cut, 1.0)]
    for i, (a, b) in enumerate(zip(xs, xs[1:])):
        if b - a < 14:
            continue
        up = min(h - 14, (b - a) * rnd(0.18, 0.55))
        arch = [(a + (b - a) * u, h - 3 - up * math.sin(math.pi * u) ** 0.8 * rnd(0.6, 1.15)) for u in (0, 0.18, 0.4, 0.62, 0.84, 1)]
        pts = [arch[0]]
        for p, q in zip(arch, arch[1:]):
            pts += SP.jag(p, q, 0.30, rnd, 3)[1:]
        pts = [(x, min(h - 2, max(3, y))) for x, y in pts]
        if k > 4:
            rest(cv, rnd, pts, 0.8, 2)
        else:
            lay(cv, pts, 1.35, 1.0, 0, 1, twigs(rnd, pts, 2, 20), glow=1.3)
    return flesh(cv, 0.2 if k < 5 else 0).rgba()


@many('e_front', 6, 256, 96)
def _front(k, w, h):
    """seen from above: a long jagged line across, forked ahead (upwards); from picture to picture more of it is gone"""
    rnd = SP.Rng(6300 + 41 * k)
    cv = canvas(w, h, 6300 + k)
    way = [(4 + (w - 8) * i / 9, h * (0.62 + rnd(-0.20, 0.20))) for i in range(10)]
    pts = [way[0]]
    for p, q in zip(way, way[1:]):
        pts += SP.jag(p, q, 0.25, rnd, 3)[1:]
    pts = [(x, min(h - 3, max(3, y))) for x, y in pts]
    tw = twigs(rnd, pts, 6, 34, 0.05, 0.95)
    if k > 3:
        rest(cv, rnd, pts, 0.9, 5 - (k - 4) * 2)
    else:
        for lo, hi in (((0, 1),), ((0, 0.46), (0.52, 1)), ((0.02, 0.30), (0.38, 0.72), (0.80, 1)), ((0.06, 0.28), (0.45, 0.66), (0.84, 0.97)))[k]:
            lay(cv, pts, 1.35, 1.1, lo, hi, tw, glow=1.4, tip=0.05)
    return flesh(cv, 0.26 if k < 4 else 0).rgba()


def stands(phi, keys, life, wide=2.0, tall=0.62, first=0):
    """a low arc that stands on the water across the direction phi (degrees, 0 = ahead) and goes out along it. keys: (age, how far out, how large)"""
    a = math.radians(phi)
    q, q2 = turn('y', phi), turn('y', phi + 180)             # (its other side: the arc is seen from both)
    out = []
    for turned in (q, q2):
        ks = []
        for i, (t, r, s) in enumerate(keys):
            one = dict(at=(math.sin(a) * r, tall * s / 2 - 0.03, math.cos(a) * r), s=(wide * s, tall * s))
            if i + 1 < len(keys):
                one['p'] = f'e_hop_{(first + i) % 5 if i < len(keys) - 2 else 5 + first % 3}'
            if i == 0:
                one['q'] = turned
            ks.append((t, one))
        out.append(glyph(ks, life, view=4))
    return out


@fx('e_ring', 'lightning that runs out over the water from the place where the spear strikes')
def e_ring():
    out = [glyph([(0, dict(p='e_ring_0', s=1.0, a=0.98, at=(0, 0.05, 0))), (1, dict(p='e_ring_0', s=2.6)), (2, dict(p='e_ring_1', s=4.3)), (3, dict(p='e_ring_1', s=6.0)), (5, dict(p='e_ring_2', s=9.4)), (7, dict(p='e_ring_3', s=12.8)), (9, dict(p='e_ring_4', s=16.0)), (11, dict(p='e_ring_5', s=18.6, a=0.9)), (13, dict(s=20.6, a=0.3))],
                 13, flat=True, view=4)]
    for i, (phi, life) in enumerate(((8, 11), (52, 8), (97, 11), (141, 9), (-128, 11), (-84, 9), (-38, 10))):
        ks = [(0, 0.35, 0.45), (2, 1.8, 0.8), (4, 3.2, 1.0), (6, 4.6, 1.0), (8, 6.0, 0.9), (10, 7.2, 0.8)]
        out += stands(phi, [k for k in ks if k[0] < life - 1] + [(life, 0.7 * life + 0.2, 0.6)], life, 1.9 + 0.3 * (i % 3), 0.55 + 0.12 * (i % 2), i)
    return out


@fx('e_pass', 'a piece of that ring, far out: it goes by')
def e_pass():
    out, v = [], 0.8
    # what lies on the water: three pieces side by side, the outer ones behind the middle one
    for i, (x, back, yaw, life) in enumerate(((-4.6, 0.9, 16, 17), (0.1, 0.0, 0, 24), (4.7, 1.0, -17, 20))):
        q, ks = turn('z', -yaw), []
        for j, t in enumerate(range(0, life, 2)):
            u = t / life
            ks.append((t, dict(p=f'e_front_{int(j + i) % 2 if u < 0.35 else 2 + (j + i) % 2 if u < 0.75 else 4 + (j + i) % 2}', s=(5.0, 1.7), at=(x, 0.05, v * t - back))))
        ks[0][1].update(q=q, a=0.98)
        out.append(glyph(ks + [(life, dict(at=(x, 0.05, v * life - back), a=0.4))], life, flat=True, view=4))
    # what jumps over it
    for i, (x, back, yaw, life) in enumerate(((-5.4, 1.3, 20, 13), (-2.9, 0.4, 9, 20), (-0.7, 0.0, 2, 15), (1.4, 0.05, -4, 23), (3.4, 0.5, -12, 14), (5.6, 1.4, -20, 18))):
        for turned in (turn('y', -yaw), turn('y', 180 - yaw)):
            ks = [(t, dict(p=f'e_hop_{(i + j) % 5 if t < life * 0.7 else 5 + (i + j) % 3}', s=(2.2 + 0.2 * (i % 2), 0.62), at=(x, 0.28, v * t - back))) for j, t in enumerate(range(0, life, 2))]
            ks[0][1].update(q=turned, a=0.98)
            out.append(glyph(ks + [(life, dict(at=(x, 0.28, v * life - back)))], life, view=4))
    return out


# ---------------------------------------------------------------------------------------------------------------- petals
@many('e_leaf', 4, 32)
def _leaf(k, w, h):
    """one petal of the cherry, its end notched: from the side and from above"""
    rnd = SP.Rng(6400 + 11 * k)
    x, y = paint.grid(w, h)
    a = math.radians((20, -35, 60, 5)[k])
    u, v = x * math.cos(a) + y * math.sin(a), (y * math.cos(a) - x * math.sin(a)) / (0.95, 0.62, 0.80, 0.42)[k]
    np = paint.np
    half = 0.56 * np.sqrt(np.clip(1 - (u / 0.86) ** 2, 0, 1)) * (1 + 0.42 * u)
    on = (np.abs(v) < half) & (u < 0.86 - 0.20 * np.exp(-60 * v * v))
    rgb = paint.mix((0.93, 0.62, 0.76), (1.0, 0.90, 0.95), np.clip(0.45 + 0.45 * u + 0.3 * np.abs(v) + rnd(-0.1, 0.1), 0, 1))
    return paint.rgba(rgb, on * 1.0, 6400 + k)


@fx('e_petal', 'one petal comes down onto the water')
def e_petal():
    ks = []
    for i, t in enumerate(range(0, 41, 5)):
        u = t / 40
        ks.append((t, dict(p=f'e_leaf_{i % 3}', at=(0.34 * math.sin(u * 7.2) * (1 - u) - 0.0, 0.03 + 1.87 * (1 - u) ** 1.06, 0), q=turn('z', 70 * math.sin(u * 7.2 + 1.2)))))
    ks[0][1].update(s=0.115, a=0.98)
    lies = glyph([(0, dict(p=None, s=0.12, a=0.98, at=(0, 0.045, 0))), (40, dict(p='e_leaf_0')), (100, dict(at=(0.10, 0.045, 0.05), q=turn('z', 25))), (150, dict(at=(0.16, 0.045, 0.09), q=turn('z', 40), a=0.4))], 150, flat=True, view=2)
    return [glyph(ks, 40, bb='vertical', view=2), lies]


@fx('e_drift', 'petals that go by low over the water')
def e_drift():
    rnd, out = SP.Rng(6500), []
    for i in range(9):
        x, z, y, far, life, late = -3.6 + 7.2 * (i + rnd(0.1, 0.9)) / 9, rnd(-2.6, 1.8), rnd(0.35, 1.5), rnd(5.0, 8.0), int(rnd(84, 118)), int(rnd(0, 12))
        sinks, ks = rnd(0.2, 1.0) * y, []
        for j, t in enumerate(range(0, life, 12)):
            u = t / life
            ks.append((t, dict(p=f'e_leaf_{(i + j) % 4}', at=(x + 0.35 * math.sin(u * 6 + i), max(0.05, y - sinks * u + 0.14 * math.sin(u * 9 + 2 * i)), z + far * u), q=qmul(turn('y', 180 + 40 * math.sin(i + u * 5)), turn('z', 50 * math.sin(3 * i + u * 8))))))
        ks[0][1].update(s=0.10 + 0.03 * (i % 3), a=0.98)
        out.append(glyph(ks + [(life, dict(a=0.2))], life, view=2))
    return out
