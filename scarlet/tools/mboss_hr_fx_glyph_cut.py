"""The pictures of the two golden dashes of 홍련's kit (황광 섬월 hcut, 황광 난참 kcut) for the glyph cards of tools/mboss_hr_fx_glyph.py, which
finds this file by itself. A painter is f(G, n) -> n x n x 4 texels (uint8); G = that module (its helpers _rgba, _curves).

cut_ball_*   she bursts into a ball of light (_1 torn into tufts)
cut_glow     the light round it: as the kit's `pool`, but gone above the ground, where a standing card is cut off in a line
cut_nest_*   a tangle of threads that turns about the upright: five steps of 24 degrees, then it is as at first
cut_disc_*   a quarter of the disc of light, its middle in the lower left corner, its true reach at DISC_R of the side: 0 full and hot .. 3 the fill
             nearly gone, 4 the rim and dashes, 5 the rim torn, 6 grains; cut_disc_o: the quarter the sweep is just entering (from the upper edge on),
             cut_disc_s: the one it began in (its tail)
cut_needle   the thrust: a long lens with a white heart (stretched by its card)
cut_streak   the light a dash leaves behind it, its head at the right end (stretched)
cut_beam_*   a struck line across its width: 0 white hot, 1 magenta, 2 a violet plank (stretched)
cut_star_*   a violet star of four long rays, its edges split into red and blue; _1 dying
cut_bits_*   what is left of the lines: short dashes in the air
cut_gust_*   where she leaves: light and torn reeds flung up from the ground (the ground lies at the lower edge)"""
import math

import numpy as np

import skill_fx_paint as SP

CP0 = 0xECA0
DISC_R = 0.972                         # the end of the disc (its hit: api.HITS['hcut'] 4.5 b) as a share of a quarter's side
RIM_R = 0.80                           # its broad rim
S = SP.sstep


def _hex(h):
    return np.array([int(h[i:i + 2], 16) / 255 for i in (1, 3, 5)])


WHITE, BLUSH, PINK, MAG, DEEP, VIOLET, BLUE, RED = map(_hex, ('#FFF9FE', '#FDC9F4', '#F39BE6', '#DB6AD2', '#A944B4', '#8A4FB0', '#8FB8FF', '#FF7A92'))


class Sheet:
    """layers of light, laid one over the other"""

    def __init__(self, n):
        self.n = n
        g = (np.arange(n) + 0.5) / n
        self.u, self.v = np.meshgrid(g, 1 - g)                          # 0..1, v up
        self.x, self.y = self.u * 2 - 1, self.v * 2 - 1                 # -1..1
        self.rgb, self.a = np.zeros((n, n, 3)) + PINK, np.zeros((n, n))

    def lay(self, col, a):
        a = np.clip(a, 0, 1)
        col = np.broadcast_to(np.asarray(col, float), self.rgb.shape)
        out = a + self.a * (1 - a)
        k = np.where(out > 1e-6, a / np.maximum(out, 1e-6), 0)[..., None]
        self.rgb, self.a = self.rgb * (1 - k) + col * k, out
        return self

    def done(self, G, seed):
        return G._rgba(self.rgb, self.a, SP.blue(seed, self.n, self.n))


def _ramp(t, *cols):
    """colours over t 0..1 (steps of equal length)"""
    t = np.clip(t, 0, 1) * (len(cols) - 1)
    i = np.minimum(t.astype(int), len(cols) - 2)
    c, f = np.array(cols), (t - i)[..., None]
    return c[i] * (1 - f) + c[i + 1] * f


# ------------------------------------------------------------------------------------------------ 황광 섬월: the ball and the threads
def _threads(k, x, y, seed, loops, wide, size=1.0):
    """a tangle of curled threads round a middle, turned k steps of 24 degrees about the upright: (how bright, how near) at every texel. Every loop is
    there three times, a third of a turn apart: after five steps the tangle looks as it did"""
    R, m = SP.Rng(seed), 84
    best, near = np.zeros(x.shape), np.zeros(x.shape)
    for _ in range(loops):
        t = np.linspace(0, 2 * math.pi * R(0.70, 1.05), m) + R(0, 6.28)
        tilt, yaw, r = R(0.45, 1.45), R(0, 6.28), size * R(0.44, 0.72)
        w2, w3, w5, p2, p3, p5, q2, q3 = R(0.10, 0.30), R(0.08, 0.22), R(0.02, 0.10), R(0, 6.28), R(0, 6.28), R(0, 6.28), R(0, 6.28), R(0, 6.28)
        rr = r * (1 + w2 * np.sin(2 * t + p2) + w3 * np.sin(3 * t + p3) + w5 * np.sin(5 * t + p5))
        up = r * (0.24 * np.sin(2 * t + q2) + 0.16 * np.sin(3 * t + q3))                       # (out of its plane: no loop is a flat ring)
        px, py, pz = rr * np.cos(t), rr * np.sin(t) * math.sin(tilt) + up * math.cos(tilt), rr * np.sin(t) * math.cos(tilt) - up * math.sin(tilt)
        thin = np.sin(np.pi * np.linspace(0.02, 0.98, m)) ** 0.4 * (0.65 + 0.35 * np.sin(3 * t + p2))
        for third in range(3):
            a = yaw + 2 * math.pi * third / 3 + math.radians(24 * k)
            qx, qz = px * math.cos(a) + pz * math.sin(a), pz * math.cos(a) - px * math.sin(a)
            z = np.clip((qz / size + 1) / 2, 0, 1)
            w = wide * (0.45 + 0.65 * z) * thin
            ux, uy = np.diff(qx), np.diff(py)
            dx, dy = x[..., None] - qx[:-1], y[..., None] - py[:-1]
            f = np.clip((dx * ux + dy * uy) / np.maximum(ux * ux + uy * uy, 1e-9), 0, 1)
            d = np.hypot(dx - f * ux, dy - f * uy) / np.maximum(w[:-1] + f * np.diff(w), 1e-4)
            i = d.argmin(-1)
            b = np.clip(1.35 * (1 - np.take_along_axis(d, i[..., None], -1)[..., 0]), 0, 1) * (0.50 + 0.50 * z[i])
            near = np.where(b > best, z[i], near)
            best = np.maximum(best, b)
    return best, near


def nest(k):
    def paint(G, n):
        s = Sheet(n)
        d = np.hypot(s.x, s.y)
        s.lay(_ramp(d / 0.8, WHITE, BLUSH, _hex('#CFA2F0')), 0.55 * np.clip(1 - d / 0.80, 0, 1) ** 1.2)
        b, z = _threads(k, s.x, s.y, 33, 5, 0.036)
        s.lay(_hex('#BF84E4'), 0.80 * S(0.04, 0.34, b))
        s.lay(_ramp(0.10 + 0.90 * z, _hex('#D9A6F4'), BLUSH, WHITE), S(0.24, 0.62, b))
        return s.done(G, 710 + k)
    return paint


def glow(G, n):
    s = Sheet(n)
    d = np.hypot(s.x, s.y / np.where(s.y < 0, 0.27, 1.0))                                   # (a dome: its lower half is flat)
    a = np.clip(1 - d, 0, 1) ** 1.15 * (0.72 + 0.45 * SP.value(925, s.x * 9 + 40, s.y * 9 + 40))
    return G._rgba(G._mix((1, 1, 1), (0.62, 0.36, 0.62), S(0.05, 0.95, d)), a, SP.blue(925, n, n))


def ball(k):
    def paint(G, n):
        s = Sheet(n)
        an, d = np.arctan2(s.y, s.x), np.hypot(s.x, s.y / 1.05)
        tuft = 0.50 * SP.value(61 + k, an / math.pi * 5 + 9, d * 2.2 + 3 * k, 10) + 0.30 * SP.value(65 + k, an / math.pi * 13 + 9, d * 4 + 5 * k, 26) + 0.20 * SP.value(68, s.x * 12 + 30, s.y * 12 + 30)
        r = d / ((0.56, 0.46)[k] + (0.42, 0.62)[k] * tuft)
        s.lay(_ramp(r / 1.1, WHITE, BLUSH, _hex('#E2A6F0'), _hex('#A66BC8')), (1.0, 0.84)[k] * np.clip(1.7 * (1 - r), 0, 1))
        b, z = _threads(k, s.x, s.y, 47, 3, 0.034, 1.02)
        s.lay(_ramp(z, BLUSH, WHITE), (0.70, 0.95)[k] * S(0.24, 0.60, b))
        s.lay(WHITE, (1.0, 0.75)[k] * np.clip(1.5 * (1 - d / 0.44), 0, 1) ** 1.2)
        return s.done(G, 720 + k)
    return paint


# ------------------------------------------------------------------------------------------------ 황광 섬월: the disc
#        the fill's opacity, how torn it is, the rim's half width, its opacity, its glow, how torn the rim is, the dashes, the thin line at the reach
DISC = {0: (0.86, 0.10, 0.026, 1.0, 1.0, 0.0, 0.25, 0.75), 1: (0.72, 0.35, 0.025, 1.0, 1.0, 0.0, 0.70, 0.85), 2: (0.46, 0.65, 0.022, 1.0, 0.90, 0.0, 1.0, 0.85),
        3: (0.19, 0.90, 0.018, 1.0, 0.75, 0.0, 1.0, 0.75), 4: (0.0, 1.0, 0.0135, 0.95, 0.55, 0.12, 0.85, 0.60), 5: (0.0, 1.0, 0.0090, 0.85, 0.30, 0.52, 0.60, 0.35),
        6: (0.0, 1.0, 0.0060, 0.70, 0.10, 0.84, 0.35, 0.0)}
FILL = tuple(map(_hex, ('#C93ABF', '#F055DA', '#FB8AE6', '#FFC6F4')))                      # the disc is the most glaring magenta of the fight


def disc(k, opening=0):
    def paint(G, n):
        fa, torn, w, ra, ga, rt, da, la = DISC[k]
        s = Sheet(n)
        r, th = np.hypot(s.u, s.v), np.arctan2(s.v, s.u) / (math.pi / 2)                    # th 0..1; every noise closes over a quarter
        grain = 0.50 * SP.value(81, th * 3, r * 26, 3) + 0.30 * SP.value(82, th * 7, r * 60, 7) + 0.20 * SP.value(83, th * 2, r * 11, 2)      # (long streaks round the middle)
        inside = 1 - S(RIM_R - 0.012, RIM_R + 0.004, r)
        # the fill: magenta in streaks, hotter toward the rim, thin about the middle (whoever stands there is seen)
        body = 0.30 + 0.70 * S(0.05, 0.62, r)
        hole = 1 - torn * S(0.38 + 0.10 * torn, 0.60, 1 - grain)
        col = _ramp(0.95 * grain + 0.35 * S(0.45, 0.80, r) - 0.12, *FILL)
        s.lay(col, fa * body * hole * inside)
        s.lay(BLUSH, (0.55 if k < 3 else 0.30) * fa / 0.8 * S(0.66, 0.80, grain) * inside * S(0.2, 0.5, r))
        # the glow on both sides of the rim, its split edges, its white heart
        tear = np.ones(r.shape)
        if rt:
            seg = SP.value(88, th * 9, r * 0 + 3, 9) * 0.6 + SP.value(89, th * 23, r * 0 + 5, 23) * 0.4
            tear = S(rt * 0.62 - 0.05, rt * 0.62 + 0.07, seg)
        q = r - RIM_R
        s.lay(FILL[2], ga * 0.85 * np.exp(-np.maximum(-q, 0) / 0.060) * (q < 0) * tear)
        s.lay(FILL[1], ga * 0.80 * np.exp(-np.maximum(q, 0) / 0.034) * (q >= 0) * tear)
        s.lay(BLUSH, ga * 0.70 * np.exp(-np.abs(q) / (1.5 * w)) * tear)
        s.lay(BLUE, 0.80 * ra * np.clip(1.2 - np.abs(q - 1.75 * w) / (0.62 * w), 0, 1) * tear)
        s.lay(RED, 0.65 * ra * np.clip(1.2 - np.abs(q + 1.75 * w) / (0.62 * w), 0, 1) * tear)
        s.lay(WHITE, ra * np.clip(1.6 - np.abs(q) / (0.66 * w), 0, 1) * tear)
        if k >= 4:                                                                          # ... it splits into strands
            for off, al, sd in ((-0.040, 0.80, 91), (-0.078, 0.55, 92), (0.030, 0.45, 93)):
                part = S(0.35 + 0.35 * rt, 0.55 + 0.35 * rt, SP.value(sd, th * 6, r * 0 + 2, 6))
                s.lay(BLUSH, al * ra * part * np.clip(1.5 - np.abs(q - off * (1 + 0.30 * (k - 4))) / 0.0050, 0, 1))
        # short white dashes that run round inside
        R = SP.Rng(97)
        for _ in range(20):
            r0, t0, ln, wd = R(0.40, 0.76), R(0.0, 1.0), R(0.04, 0.12), R(0.0030, 0.0052)
            t0 += 0.05 * k
            dt = np.abs(np.mod(th - t0 + 0.5, 1) - 0.5)
            s.lay(WHITE, da * np.clip(1.6 - np.abs(r - r0) / wd, 0, 1) * np.clip(1.5 - dt / (ln * 0.55 / r0), 0, 1))
        # the thin line where the cut ends
        if la:
            br = S(0.10, 0.30, SP.value(95, th * 8, r * 0 + 1, 8) + 0.35 * (k < 3))
            s.lay(MAG, 0.45 * la * np.exp(-np.abs(r - DISC_R + 0.004) / 0.014))
            s.lay(BLUSH, la * br * np.clip(1.5 - np.abs(r - DISC_R + 0.004) / 0.0062, 0, 1))
        if k == 6:                                                                          # grains
            s.a *= np.where(SP.blue(733, n // 2, n // 2) < 0.55, 1, 0).repeat(2, 0).repeat(2, 1)
        if opening == 1:                                                                    # the sweep comes from the upper edge (th 1) and has come this far
            front = 0.30 + 0.05 * np.sin(9 * r)
            s.a *= S(front - 0.10, front + 0.03, th)
            s.lay(WHITE, 0.95 * np.clip(1.4 - np.abs(th - front - 0.02) * r / 0.022, 0, 1) * inside * S(0.06, 0.30, r))
        if opening == 2:                                                                    # it began here: a thin tail along the rim that grows inward
            on = 1 - th
            low = RIM_R - 0.10 - 0.86 * S(0.0, 0.85, on)
            s.a *= S(0.02, 0.50, on) * S(low, low + 0.14, r)
        s.a *= 1 - S(0.985, 1.0, r)
        return s.done(G, 730 + k + 10 * opening)
    return paint


# ------------------------------------------------------------------------------------------------ the thrust, the streak
def needle(G, n):
    s = Sheet(n)
    half = np.clip(np.sin(np.pi * np.clip(s.u, 0, 1) ** 0.80), 0, 1) ** 0.75                 # a lens, its belly nearer the hilt
    q = np.abs(s.y) / np.maximum(0.96 * half, 1e-3)
    s.lay(MAG, 0.85 * np.clip(1.25 * (1 - q), 0, 1) ** 0.8 * (half > 0.02))
    s.lay(BLUSH, np.clip(1.5 * (1 - q / 0.80), 0, 1) * (half > 0.02))
    s.lay(MAG, 0.55 * np.exp(-((q - 0.60) / 0.10) ** 2) * (half > 0.1))                      # (a finer line inside its edge)
    s.lay(WHITE, np.clip(1.8 * (1 - q / 0.46), 0, 1) * S(0.0, 0.10, half))
    return s.done(G, 750)


def streak(G, n):
    s = Sheet(n)
    f = 0.6 * SP.value(101, s.u * 2.4 + 3, s.v * 15 + 2) + 0.4 * SP.value(102, s.u * 5 + 3, s.v * 37 + 2)
    wide = 0.30 + 0.66 * s.u ** 0.7
    body = np.clip(1.25 * (1 - np.abs(s.y + 0.05) / wide), 0, 1)
    al = body * S(0.30 - 0.25 * s.u, 0.78 - 0.25 * s.u, f) * S(0.0, 0.35, s.u) * (1 - S(0.93, 1.0, s.u))
    s.lay(_ramp(0.15 + 0.55 * s.u + 0.45 * (f - 0.4), VIOLET, MAG, PINK, BLUSH), 0.92 * al)
    R = SP.Rng(105)
    for _ in range(11):
        y0, a, b, w = R(-0.80, 0.74), R(0.02, 0.55), R(0.62, 0.99), R(0.012, 0.030)
        s.lay(WHITE, 0.95 * np.clip(1.5 - np.abs(s.y - y0) / w, 0, 1) * S(a, a + 0.25, s.u) * (1 - S(b - 0.08, b, s.u)))
    return s.done(G, 752)


# ------------------------------------------------------------------------------------------------ 황광 난참: the lines, the stars, the dashes
def beam(k):
    def paint(G, n):
        s = Sheet(n)
        q = np.abs(s.y)
        ends = S(0.0, 0.05, s.u) * (1 - S(0.95, 1.0, s.u))
        f = 0.6 * SP.value(111 + k, s.u * 7 + 3, s.v * 9 + 2) + 0.4 * SP.value(114 + k, s.u * 17 + 3, s.v * 25 + 2)
        fib = 0.5 * SP.value(121 + k, s.u * 3 + 3, s.v * 34 + 2) + 0.5 * SP.value(124 + k, s.u * 8 + 3, s.v * 72 + 2)     # fibres along the line

        def along(seed, cells):                                                              # a noise that changes along the line only
            return SP.value(seed, s.u * cells + 3, np.zeros(s.u.shape) + 0.5)
        if k < 2:                                                                            # both run out into points
            q = q / (0.30 + 0.70 * S(0.0, 0.09, s.u) * (1 - S(0.91, 1.0, s.u)))
            y = np.where(s.y < 0, -q, q)
        if k == 0:                                                                           # white hot, a soft magenta sheath; its heart's edges part into blue and red
            w = 0.20 + 0.09 * (along(131, 11) - 0.5) + 0.05 * (along(132, 27) - 0.5)
            s.lay(_ramp(q, PINK, MAG, MAG, DEEP), 0.95 * np.clip(1.9 * (1 - q), 0, 1) ** 1.1 * ends * (0.50 + 0.80 * fib))
            s.lay(PINK, 0.95 * (1 - S(w + 0.18, w + 0.36, q)) * ends * (0.80 + 0.35 * fib))
            for at, seed in ((0.46, 134), (-0.52, 135), (0.62, 136), (-0.70, 137)):           # hairs of light beside the heart
                s.lay(BLUSH, 0.90 * np.exp(-((y - at - 0.03 * (along(seed + 10, 6) - 0.5)) / 0.016) ** 2) * S(0.42, 0.66, along(seed, 5)) * ends)
            for col, sign, seed in ((BLUE, 1, 140), (_hex('#FF6E62'), -1, 141)):
                s.lay(col, 0.95 * np.exp(-((sign * y - w - 0.050) / 0.034) ** 2) * (0.35 + 0.65 * S(0.30, 0.62, along(seed, 23))) * ends)
            s.lay(WHITE, (1 - S(w - 0.045, w + 0.030, q)) * ends)
        elif k == 1:                                                                         # magenta, a narrower heart
            w = 0.21 + 0.10 * (along(133, 9) - 0.5)
            s.lay(_ramp(q, PINK, MAG, DEEP), 0.85 * np.clip(1.25 * (1 - q), 0, 1) * ends * (0.62 + 0.60 * fib))
            s.lay(PINK, 0.90 * (1 - S(0.50, 0.66, q)) * ends * (0.62 + 0.55 * fib))
            s.lay(BLUSH, (1 - S(w - 0.05, w + 0.06, q)) * ends)
            s.lay(WHITE, 0.9 * np.exp(-((y - 0.02) / 0.05) ** 2) * S(0.40, 0.65, along(138, 6)) * ends)
        else:                                                                                # a plank of violet light
            s.lay(_ramp(0.3 + 0.7 * (0.5 * f + 0.5 * fib), DEEP, _hex('#B668CC'), _hex('#D79BE4')), 0.80 * (1 - S(0.78, 0.95, q)) * ends * (0.70 + 0.45 * f))
            s.lay(_hex('#E9B7F0'), 0.62 * np.exp(-((q - 0.72) / 0.07) ** 2) * ends)
        return s.done(G, 760 + k)
    return paint


def star(k):
    def paint(G, n):
        s = Sheet(n)
        d = np.hypot(s.x, s.y)
        far, thin, heat = ((1.0, 1.0, 1.0), (0.80, 0.55, 0.70))[k]

        def rays(turn, reach, w, dx=0.0):
            c, z = math.cos(turn), math.sin(turn)
            a, b = s.x * c + s.y * z, -s.x * z + s.y * c
            out = np.zeros(d.shape)
            for p, q in ((a, b), (b, a)):
                ln = np.clip(1 - np.abs(p) / reach, 0, 1)
                out = np.maximum(out, np.clip(1.5 - np.abs(q - dx) / np.maximum(w * ln ** 0.75, 1e-4), 0, 1) * (ln > 0) * S(0, 0.12, ln))
            return out
        s.lay(_ramp(d / 0.62, BLUSH, _hex('#E27BEA'), VIOLET), 0.95 * heat * np.clip(1 - d / 0.70, 0, 1) ** 1.5)
        s.lay(BLUE, 0.80 * heat * rays(0, 0.97 * far, 0.030 * thin, 0.030))
        s.lay(RED, 0.80 * heat * rays(0, 0.97 * far, 0.030 * thin, -0.030))
        s.lay(_hex('#F09CF4'), 0.90 * rays(0, 0.99 * far, 0.044 * thin))
        s.lay(_hex('#D98BEE'), 0.70 * heat * rays(math.pi / 4, 0.44 * far, 0.030 * thin))
        s.lay(WHITE, rays(0, 0.82 * far, 0.025 * thin))
        s.lay(WHITE, np.clip(1.7 * (1 - d / (0.13 * thin + 0.04)), 0, 1))
        return s.done(G, 770 + k)
    return paint


def bits(k):
    def paint(G, n):
        s = Sheet(n)
        R = SP.Rng(121 + 7 * k)
        for i in range(15):
            a, d = R(0, 2 * math.pi), 0.92 * math.sqrt(R(0.02, 1.0))
            cx, cy, t = d * math.cos(a), d * math.sin(a), R(0, math.pi)
            ln, w = R(0.05, 0.15), R(0.006, 0.011)
            c, z = math.cos(t), math.sin(t)
            p, q = (s.x - cx) * c + (s.y - cy) * z, -(s.x - cx) * z + (s.y - cy) * c
            m = np.clip(1 - np.abs(p) / ln, 0, 1)
            s.lay((MAG, PINK, _hex('#C28BEA'))[i % 3], 0.85 * np.clip(1.5 - np.abs(q) / (2.3 * w), 0, 1) * S(0, 0.25, m))
            s.lay(WHITE if i % 4 else BLUSH, np.clip(1.5 - np.abs(q) / w, 0, 1) * S(0.08, 0.40, m))
        return s.done(G, 780 + k)
    return paint


def gust(k):
    """k 0 .. 2: it leaves the ground, stands like two wings, comes apart. The strokes are blurred by their speed: a mist in streaks, hairs in it, torn bits ahead"""
    def paint(G, n):
        s = Sheet(n)
        x, y = s.x, s.v * 1.62                                                               # the ground = the lower edge, the middle of it = where she stood
        r, el = np.hypot(x, y), np.arctan2(y, np.abs(x)) / (math.pi / 2)                     # el 0 along the ground .. 1 straight up
        side = np.where(x > 0, 0.0, 40.0)
        th = el * 26 + side
        wing = 0.34 + 0.66 * np.exp(-((el - 0.30) / 0.30) ** 2)                              # (two wings, little in the middle)
        reach = (0.62, 0.96, 1.08)[k] * (0.42 + 0.58 * wing) * (0.70 + 0.55 * SP.value(131, th * 0.55 + 3, r * 0 + 2))
        hair = 0.55 * SP.value(132, th * 1.7 + 5, r * 2.2 + 4 - k) + 0.45 * SP.value(133, th * 4.3 + 5, r * 3.1 + 4 - k)
        q = r / np.maximum(reach, 1e-3)
        back = S((0.0, 0.10, 0.34)[k], (0.05, 0.42, 0.80)[k], q)                             # (it lets go of the ground)
        mist = np.clip(1.7 * (1 - q), 0, 1) ** 1.1 * back
        s.lay(_ramp(q, (WHITE, _hex('#F9D3F4'), _hex('#EBC0EE'))[k], _hex('#F6D6F3'), _hex('#C99BDD')), (1.0, 0.95, 0.62)[k] * mist * S(0.10, 0.56, hair))
        s.lay(WHITE, (1.0, 0.85, 0.50)[k] * S(0.60, 0.74, hair) * np.clip(2.2 * (1 - q), 0, 1) * back)
        d = np.hypot(x, y)
        s.lay(_ramp(d / 0.6, WHITE, _hex('#FBD9F5'), _hex('#D09CE0')), (1.0, 0.50, 0.12)[k] * np.clip(1 - d / (0.52, 0.66, 0.7)[k], 0, 1) ** 1.1)
        R = SP.Rng(137)
        for i in range(64):                                                                  # torn reeds: short lines along their way
            sd, e = (1 if R() < 0.5 else -1), (R(0.02, 0.62) if R() < 0.8 else R(0.62, 0.98)) * math.pi / 2
            far, ln, w, dw = R(0.45, 1.12) * (0.62, 0.98, 1.16)[k], R(0.05, 0.19) * (1.2, 1.0, 0.70)[k], R(0.0055, 0.0125), R(-0.45, 0.10) * (0.2, 0.9, 1.9)[k]
            cx, cy = sd * far * math.cos(e), far * math.sin(e) + 0.02
            c, z = sd * math.cos(e + dw), math.sin(e + dw)
            p_, q_ = (x - cx) * c + (y - cy) * z, -(x - cx) * z + (y - cy) * c
            q_ += (0.10, 0.20, 0.32)[k] * sd / ln * p_ * p_                                  # (a blade of a reed: bent, thin at both ends)
            m = np.clip(1 - np.abs(p_) / ln, 0, 1)
            s.lay((WHITE, _hex('#F4DDF4'), _hex('#D7B4E4'))[i % 3], (0.95, 1.0, 0.90)[k] * np.clip(1.5 - np.abs(q_) / (1.15 * w * np.sqrt(m) + 1e-4), 0, 1) * (m > 0))
        s.a *= 1 - S(0.94, 1.0, np.maximum(np.abs(x), s.v))
        return s.done(G, 790 + k)
    return paint


PICS = {
    **{f'cut_ball_{k}': ball(k) for k in range(2)},
    **{f'cut_nest_{k}': nest(k) for k in range(5)},
    **{f'cut_disc_{k}': disc(k) for k in range(7)},
    'cut_disc_o': disc(0, 1),
    'cut_needle': needle, 'cut_streak': streak,
    **{f'cut_beam_{k}': beam(k) for k in range(3)},
    **{f'cut_star_{k}': star(k) for k in range(2)},
    **{f'cut_bits_{k}': bits(k) for k in range(3)},
    **{f'cut_gust_{k}': gust(k) for k in range(3)},
    'cut_disc_s': disc(0, 2), 'cut_glow': glow,
}
RES = {n: 256 for n in PICS if n.startswith(('cut_nest', 'cut_disc', 'cut_star', 'cut_bits', 'cut_gust', 'cut_beam'))}
