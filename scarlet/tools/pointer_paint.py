#!/usr/bin/env python3
"""Painter of the pointer's glyph (font rlk:death, U+E111). Imported by tools/build_fade.py, whose shader puts the pieces together.

The front of 홍련's katana, broken off into two splinters: cold steel, red only in the light on its cutting edge. While the pointer lies on a
button the steel brightens and the light swings open like a petal.

One unit is one pixel of a picture 1080 lines high. Three upright pieces stand side by side on the cell; the shader leans them back by TILT:
  0  the usual pointer                1  the lit steel                2  the lit steel's open petal of light
The blade lies on a circle: s runs along its back from the tip, t across it, from the back (0) to the cutting edge. Every part is a band
between two curves over s, so each one ends as a splinter where its curves meet.
"""
import numpy as np

CELL = 250                                  # the cell (px): what fits on a font page beside the page's own two glyphs
K, S = 2.6, 6                               # texels for a unit; samples for a texel
TIPS, TOP = (4.6, 30.6, 56.4), 3.6          # where the tip of each piece stands in the cell (units from the left; from the top)
TILT = 23                                   # degrees the shader leans the pieces back
LEAN, BEND = np.radians(27), 400            # how far the back leans at the tip; the radius of the blade's curve
POINT, WIDE, BASE = 26, 13.0, 14.8          # the polished point: its length, the width at its end; the width near the break
BREAK, REACH = 71, 86                       # where the steel ends, where the light ends (along the back)
BOX = (-6, -6, 64, 82)                      # what the leaning pieces fill round the tip: left, top, right, bottom
SEEN = (43, 73)                             # how far the usual pointer reaches to the right and down
AXIS = 35                                   # degrees from the vertical: where the body lies behind the tip (its middle)
# the cutting edge on the upright pieces: how far to the right of the tip, a polynomial over the height below it (the petal opens from this line)
EDGE = (0.0721, 1.11608, -0.0332162, 4.78517e-4, -3.33784e-6, 8.30067e-9)
END = 71.5                                  # how far below the tip the steel of the upright pieces ends; only the light goes on


def rgb(h):
    return np.array([int(h[i:i + 2], 16) for i in (0, 2, 4)], np.float32)


def ramp(a, b, x):
    return np.clip((x - a) / (b - a), 0, 1)


def mix(a, b, u):
    return a + (b - a) * u[..., None]


def small(a):
    """samples -> texels"""
    return a.reshape(a.shape[0] // S, S, a.shape[1] // S, S, -1).mean((1, 3))


def soft(a, r):
    """blurred by r units"""
    n = np.arange(-round(4 * r * K), round(4 * r * K) + 1)
    g = np.exp(-(n / (r * K)) ** 2 / 2)
    a = np.pad(a, len(n) // 2)
    for axis in (0, 1):
        a = np.apply_along_axis(np.convolve, axis, a, g / g.sum(), 'valid')
    return a


def blade(s):
    """the lines of the blade over s: the cutting edge, the ridge, the temper line"""
    k = ramp(0, POINT, s)
    edge = WIDE * (1 - (1 - k) ** 1.62) + (BASE - WIDE) * ramp(POINT, 60, s)
    return edge, .43 * WIDE * k ** .75, edge - (3 + .35 * np.sin(s * .38)) * ramp(0, 8, s)


class Piece:
    def __init__(self, tip, w):
        """w texels wide, its tip `tip` units from the left"""
        u, v = np.meshgrid((np.arange(w * S) + .5) / S / K - tip, (np.arange(CELL * S) + .5) / S / K - TOP)
        a, b = np.cos(np.radians(TILT)), np.sin(np.radians(TILT))
        # the steel starts half a unit before the place it points at, so that the pixel there is full
        x, y = u * a + v * b + .5, v * a - u * b + .6
        c, n = np.cos(LEAN), np.sin(LEAN)
        x, y = x + BEND * c, y - BEND * n
        self.s, self.t = BEND * np.arctan2(x * n + y * c, x * c - y * n), np.hypot(x, y) - BEND
        self.pic, self.red = np.zeros(self.s.shape + (4,), np.float32), np.zeros(self.s.shape, bool)

    def part(self, m, col, a=1., light=False):
        """paints the samples of a mask over what is there"""
        m = m & (self.s > 0)
        self.pic[m, 3] = np.broadcast_to(a, m.shape)[m]
        self.pic[m, :3] = np.broadcast_to(col, m.shape + (3,))[m] * self.pic[m, 3:]
        if light:
            self.red |= m

    def steel(self, lit):
        """a dark flat along the back, a bright one towards the edge, the white temper zone, and the light on the cutting edge"""
        s, t = self.s, self.t
        edge, ridge, temper = blade(s)
        tones = 'c3d1dc f0f5f8 8a9cac 5d6f81 d0dbe4 eaf0f4 ffffff' if lit else '93a4b4 c6d3dd 6d7d8c 4a5866 b2c0cc c6d2dc e6edf2'
        flat0, face0, flat1, flat2, face1, face2, back = map(rgb, tones.split())
        white = rgb('ffffff')
        glint, flash = ramp(6, 1, s), np.exp(-((s - 27) / 13) ** 2)            # white at the very tip; the light on the widest place
        across = s - .9 * (t - ridge)                                          # the line between the polished point and the blade
        flat = mix(flat0, mix(flat1, flat2, ramp(POINT, POINT + 16, s)), ramp(POINT - 4, POINT + 3, across))
        face = mix(face0, mix(face1, face2, ramp(POINT, 60, s)), ramp(POINT - 1, POINT + 1, across))
        self.part((t > 0) & (t < ridge * (1 - ramp(48, 69, s))), mix(np.where((t < 2.1)[..., None], back, flat), white, glint))
        self.part((t > ridge + (edge - .15 - ridge) * ramp(46, BREAK, s)) & (t < edge) & (s < BREAK),
                  np.where((t > temper)[..., None], white, mix(face, white, glint)))
        if lit:
            self.part((np.abs(t - ridge) < .75 * flash) & (s > 4) & (s < 46), white)
        red1, red2, red3 = map(rgb, ('ff3148 ff8a94 e01c38' if lit else 'e0142f ff4a5e b01028').split())
        dying = 1 - (ramp(50, BREAK, s) if lit else ramp(58, 83, s))
        self.part((t < edge) & (t > edge - 1.6 * ramp(1, 8, s) * dying), mix(mix(red1, red2, flash), red3, ramp(55, 85, s)), light=True)

    def petal(self, lit):
        """the light beside the edge, a narrow band like a closed petal; lit, it is open: dark inside, crimson outside, white-hot along its outer line"""
        s, t = self.s, self.t
        edge = blade(s)[0]
        q = ramp(0, REACH, s)
        full = np.maximum(np.sin(np.pi * q ** .8), 0) ** .7
        outer = 28.5 * (1 - (1 - q) ** 3.1) if lit else edge + 2.3 * full ** 1.7
        a = 1 - .55 * ramp(.4, 1, q)
        bands = [('980b22', a, 9, 0)]                                          # from the first number to the second inside the outer line
        if lit:
            bands = [('8e0a20', a, 5.6 * full ** 1.3, 0), ('d8142e', a, 3.2 * full ** 1.3, 0), ('ff3148', a, 2.2 * full, 0),
                     ('ffeaea', 1, 1.9 * ramp(.2, 1, full) * ramp(1, .5, q), .3)]
        for col, a, far, near in bands:
            self.part((t > np.maximum(outer - far, edge)) & (t < outer - near) & (q < 1), rgb(col), a, light=True)

    def done(self):
        """below it all a tight dark contour (for bright grounds) and the red glow of the light; premultiplied, 0 .. 1"""
        pic, red = small(self.pic), small(self.red.astype(np.float32))[..., 0]
        dark = np.minimum(soft(pic[..., 3], 1) * 2.6, 1) * .9
        glow = np.minimum(soft(red, .9) * 2.2, 1) * .45
        under = np.concatenate([rgb('b00824') * glow[..., None], (dark + glow * (1 - dark))[..., None]], 2)
        return pic + under * (1 - pic[..., 3:])


def borders():
    """the pieces' borders on the cell (px)"""
    return [0, round((TIPS[1] - TIPS[0]) * K), round((TIPS[2] - TIPS[0]) * K), CELL]


def cell():
    """the glyph's cell: uint8 (CELL, CELL, 4), straight alpha"""
    b = borders()
    out = []
    for n in range(3):
        p = Piece(TIPS[n] - b[n] / K, b[n + 1] - b[n])
        if n != 2:
            p.steel(n == 1)
        if n != 1:
            p.petal(n == 2)
        out.append(p.done())
    pic = np.concatenate(out, 1)
    a = pic[..., 3:]
    pic = np.concatenate([pic[..., :3] / np.maximum(a, 1e-6), a * 255], 2).clip(0, 255).round().astype(np.uint8)
    pic[pic[..., 3] == 0] = 0
    assert pic[-1, :, 3].max() == 0 and pic[0, :, 3].max() < 40, 'the pointer does not fit its cell'
    assert pic[:, b[:-1] + [n - 1 for n in b[1:]], 3].max() == 0, 'a piece runs over its borders: TIPS'
    return pic


def leaned(pic, n, least):
    """where a piece of the cell stands round its tip once the shader leans it: x to the right, y down (units) of every texel more opaque than `least`"""
    b, c, d = borders(), np.cos(np.radians(TILT)), np.sin(np.radians(TILT))
    y, x = np.nonzero(pic[:, b[n]:b[n + 1], 3] > least)
    u, v = (x + b[n] + .5) / K - TIPS[n], (y + .5) / K - TOP
    return u * c + v * d, v * c - u * d


def check(pic):
    """the numbers above that the shader and the commands take over (EDGE, END, AXIS, SEEN, BOX) say what is drawn on the cell"""
    s = np.linspace(2, BREAK, 200)
    r, a, c, n = BEND + blade(s)[0], s / BEND, np.cos(LEAN), np.sin(LEAN)
    x, y = r * np.cos(a) * c + r * np.sin(a) * n - BEND * c - .5, r * np.sin(a) * c - r * np.cos(a) * n + BEND * n - .6
    a, b = np.cos(np.radians(TILT)), np.sin(np.radians(TILT))
    u, v = x * a - y * b, x * b + y * a
    far = np.abs(sum(k * v ** i for i, k in enumerate(EDGE)) - u).max()
    assert far < .6, f'EDGE is {far:.2f} units off the cutting edge'
    assert abs(v[-1] - END) < 1, f'the steel ends {v[-1]:.1f} units below the tip: END'
    x, y = leaned(pic, 0, 60)
    a = np.degrees(np.arctan2(x.mean(), y.mean()))
    assert abs(a - AXIS) < 2, f'the body lies {a:.1f} degrees from the vertical: AXIS'
    assert abs(x.max() - SEEN[0]) < 1 and abs(y.max() - SEEN[1]) < 1, f'the usual pointer reaches {x.max():.1f} to the right and {y.max():.1f} down: SEEN'
    for n in range(3):
        x, y = leaned(pic, n, 2)
        a = x.min(), y.min(), x.max(), y.max()
        # 2.5: the shader's blur, on a screen of 360 lines
        assert all(p - 2.5 > q for p, q in zip(a[:2], BOX[:2])) and all(p + 2.5 < q for p, q in zip(a[2:], BOX[2:])), \
            f'BOX cuts piece {n}, which reaches ' + ' '.join(f'{p:.1f}' for p in a)
