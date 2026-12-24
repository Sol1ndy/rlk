"""The pictures of the turning rings, the three crescents, the violet cross and the hanging moons (홍련 fx kit, glyph cards): PICS for
tools/mboss_hr_fx_glyph.py (more()). A disc of light seen square on: the blade's way is its rim, the strongest place of the rim is at the
bottom of the picture (0 deg; + to the right), the disc is R_IN of the picture's half wide. The presets lay it into the plane of a cut."""
import math

import numpy as np

import skill_fx_paint as SP

CP0 = 0xECC0                                           # its first code point (32 are its own)
R_IN = 0.80                                            # radius of a disc's rim (half the picture = 1)
WHITE, PINK, ROSE, MAG = (1.0, 0.985, 1.0), (1.0, 0.80, 0.985), (0.945, 0.62, 0.93), (0.77, 0.42, 0.77)
VIOLET, DEEP, PALE = (0.44, 0.17, 0.50), (0.31, 0.02, 0.40), (1.0, 0.73, 0.945)
LINE_COL = ((0.985, 0.80, 0.97), (0.945, 0.68, 0.93), (0.85, 0.56, 0.86), (0.75, 0.47, 0.78), (0.63, 0.37, 0.64))


class Sheet:
    """n x n texels painted one over the other: x right, y up, r the radius, f the bearing from the bottom (deg, + right)"""

    def __init__(self, n, seed):
        g = (np.arange(n) + 0.5) / n * 2 - 1
        self.n, self.seed = n, seed
        self.x, self.y = np.meshgrid(g, -g)
        self.r, self.f = np.hypot(self.x, self.y), np.degrees(np.arctan2(self.x, -self.y))
        self.rgb, self.a, self.soft = np.zeros((n, n, 3)), np.zeros((n, n)), np.zeros((n, n), bool)

    def over(self, rgb, a, soft=False):
        """soft: thin and pale stays thin and pale here (out)"""
        a = np.clip(a, 0, 1)
        if soft:
            a = np.where(a > 0.1, a, 0)                 # (below it the shader draws nothing: no loose dots either)
            self.soft |= a > 0
        rgb = np.asarray(rgb, float)
        new = a + self.a * (1 - a)
        k = (a / np.maximum(new, 1e-6))[..., None]
        self.rgb, self.a = rgb * k + self.rgb * (1 - k), new

    def grain(self, along=16.0, across=44.0, seed=0):
        """streaks that run round the disc: 0..1"""
        s = self.seed + seed

        def at(f):
            return 0.6 * SP.value(s, f / along + 50, self.r * across + 50) + 0.4 * SP.value(s + 1, f / (0.45 * along) + 90, self.r * 2.1 * across + 50)
        k = SP.sstep(120, 175, np.abs(self.f))         # (no seam at the far side, where the bearing jumps from 180 to -180)
        return at(self.f) * (1 - k) + at(np.abs(self.f)) * k

    def out(self, G, streaks=False):
        """streaks: light that thins out goes apart into streaks along the rim, not into dots; the edges painted `soft` fade as they are (near the
        camera a texel is 6 pixels wide: a hard edge would show steps)"""
        noise = SP.blue(self.seed, self.n, self.n)
        if streaks:
            order = np.argsort(self.grain(11, 64, 77) + 0.12 * noise, axis=None, kind='stable')
            noise = np.empty(self.n ** 2)
            noise[order] = (np.arange(self.n ** 2) + 0.5) / self.n ** 2
            noise = noise.reshape(self.n, self.n)
        im = G._rgba(self.rgb, self.a, noise)
        k = self.soft & (self.a >= 0.1) & (self.a < G.GRAIN)
        im[k, 3], im[k, :3] = np.round(self.a[k] * 255), np.clip(np.round(self.rgb[k] * 255), 0, 255)
        return im


def ramp(t, *cols):
    """t 0..1 -> a colour out of cols"""
    t = np.clip(t, 0, 1) * (len(cols) - 1)
    c = np.asarray(cols, float)
    i = np.minimum(t.astype(int), len(cols) - 2)
    return c[i] + (c[i + 1] - c[i]) * (t - i)[..., None]


def taper(f, span, k):
    """1 at the strongest place of the rim, 0 from `span` deg on"""
    return np.where(np.abs(f) < span, np.cos(np.radians(np.clip(f / span, -1, 1) * 90)), 0.0) ** k


def fill(s, a, hole, soft, col=PALE, edge=ROSE, deep=0.0, k=1.0):
    """the pale light inside the rim: thin at the hole in the middle; deep: how far it has gone over into violet near the rim; k: along the rim"""
    g = s.grain(26, 30, 5)
    w = SP.sstep(hole, hole + soft, s.r) * (s.r < R_IN)
    c = ramp((s.r - hole) / (R_IN - hole), col, col, edge)
    c = c + (np.asarray(VIOLET) - c) * (deep * SP.sstep(0.45, 0.80, s.r))[..., None]
    s.over(c, a * k * w * (0.72 + 0.56 * g))


def swoosh(f, lo, hi, k, on=-10.0):
    """the width of a crescent along its rim: 0 at `lo`, growing to 1 at `on` (a little before the place where the blade stops), 0 again at `hi`"""
    up, dn = np.clip((f - lo) / (on - lo), 0, 1) ** k, np.cos(np.radians(np.clip((f - on) / (hi - on), 0, 1) * 90)) ** 0.8
    return np.where(f < on, up, dn) * (f > lo) * (f < hi)


def band(s, thick, t, white=0.42, a=1.0, cols=(WHITE, PINK, ROSE, MAG), rag=0.9):
    """the white band on the rim: thick (of the picture's half) times t (0..1 along the rim: taper, swoosh)"""
    t = thick * t
    u = (R_IN - s.r) / np.maximum(t, 1e-4)             # 0 on the rim, 1 at the band's inner edge
    g, fine = s.grain(), s.grain(34, 88, 60)
    body = np.clip((1.30 - u) / 0.75 * (0.42 + rag * g), 0, 1) * (u >= 0)
    streak = 0.30 * SP.sstep(0.50, 0.80, fine) * SP.sstep(0.10, 0.45, u)                     # pink streaks run through the white
    s.over(ramp((u - white * 0.6) / (1.25 - white * 0.6) + streak, *cols), a * np.where(t > 1e-3, body, 0))
    halo(s, SP.sstep(0.015, 0.05, t))


def halo(s, k):
    """the rim glows outward: strong over five texels, faint over fifteen"""
    v = (s.r - R_IN) / (0.125 * np.maximum(k, 0.01))
    s.over(ramp(v, ROSE, MAG), (v >= 0) * (k > 0.05) * 0.42 * np.clip(1 - v, 0, 1) ** 1.2, True)
    v = (s.r - R_IN) / (0.045 * np.maximum(k, 0.01))
    s.over(ramp(v, WHITE, PINK, ROSE), (v >= 0) * (k > 0.05) * 0.95 * np.clip(1 - v, 0, 1) ** 1.3, True)


def ring(s, r, w, a, col, ecc=0.0, at=0.0, lo=-180.0, hi=180.0, tear=0.0, soft=26.0):
    """one line round the disc: radius r pushed ecc to the bearing `at`, half width w, from lo to hi deg, torn"""
    rr = r + ecc * np.cos(np.radians(s.f - at))
    d = np.abs(s.r - rr) / np.maximum(w, 1e-4)
    k = np.clip(1.15 * np.exp(-(d / 0.95) ** 2), 0, 1)
    if hi - lo < 360:
        k = k * SP.sstep(lo, lo + soft, s.f) * (1 - SP.sstep(hi - soft, hi, s.f))
    if tear:
        g = SP.value(s.seed + 31 + int(1000 * r), s.f / 17 + 40, s.r * 0 + 11.5)
        k = k * SP.sstep(tear - 0.16, tear + 0.10, g)
    s.over(col, a * k, True)


# ------------------------------------------------------------------------------------------------------------ the turning rings
def ring_1(G, n):                                      # the strongest: a white band on the near half, pale light over the whole disc
    s = Sheet(n, 1310)
    fill(s, 0.58, 0.06, 0.30)
    ring(s, R_IN - 0.008, 0.012, 0.9, PINK)
    ring(s, 0.66, 0.007, 0.55, PALE, 0.012, 60)
    ring(s, 0.55, 0.006, 0.45, PALE, 0.016, -80)
    band(s, 0.165, taper(s.f, 132, 1.15), white=0.50)
    return s.out(G, True)


def ring_2(G, n):                                      # it breaks up from the inside: streaks, magenta near the rim
    s = Sheet(n, 1310)
    fill(s, 0.46, 0.34, 0.26, ROSE, MAG, 0.6)
    ring(s, R_IN - 0.006, 0.011, 0.9, PINK)
    for r, e, at in ((0.735, 0.010, 40), (0.675, 0.014, -50), (0.60, 0.012, 100)):
        ring(s, r, 0.008, 0.7, ROSE, e, at)
    band(s, 0.115, taper(s.f, 122, 1.3), white=0.24, rag=1.25)
    return s.out(G, True)


def ring_3(G, n):                                      # lines, none quite round the same middle
    s = Sheet(n, 1310)
    fill(s, 0.38, 0.56, 0.18, MAG, MAG, 0.9)
    for r, w, a, c, e, at in ((0.815, 0.0125, 0.95, 0, 0.010, 0), (0.775, 0.010, 0.85, 1, 0.012, 130), (0.735, 0.011, 0.85, 1, 0.014, -70), (0.690, 0.008, 0.7, 2, 0.018, 50),
                              (0.640, 0.008, 0.65, 3, 0.016, -140), (0.585, 0.007, 0.55, 4, 0.022, 90)):
        ring(s, r, w * (0.75 + 0.55 * taper(s.f, 150, 1.0)), a, LINE_COL[c], e, at)
    return s.out(G, True)


def ring_4(G, n):
    s = Sheet(n, 1310)
    for r, w, a, c, e, at, t in ((0.835, 0.0095, 0.9, 1, 0.014, 0, 0.18), (0.785, 0.0085, 0.8, 2, 0.018, 130, 0.30), (0.735, 0.0095, 0.8, 2, 0.020, -70, 0.24), (0.680, 0.007, 0.7, 3, 0.024, 50, 0.42)):
        ring(s, r, w, a, LINE_COL[c], e, at, tear=t)
    return s.out(G, True)


def ring_5(G, n):
    s = Sheet(n, 1310)
    for r, w, a, c, e, at, t in ((0.855, 0.0080, 0.85, 2, 0.020, 10, 0.40), (0.790, 0.0075, 0.75, 3, 0.026, 140, 0.50), (0.730, 0.0080, 0.75, 4, 0.026, -70, 0.46)):
        ring(s, r, w, a, LINE_COL[c], e, at, tear=t)
    return s.out(G, True)


# ------------------------------------------------------------------------------------------------- the crescents, the falling moons
# (the blade comes from the far end of the disc and stops at the bottom of the picture; sd 1: over the left side, -1: over the right one)
def way(n, seed, sd):
    s = Sheet(n, seed)
    s.x, s.f = sd * s.x, sd * s.f
    return s


def _strands(s, rows):
    for r, w, a, c, e, at, lo, hi, t in rows:
        ring(s, r, w * (0.55 + 0.75 * swoosh(s.f, lo, hi, 0.8)), a, LINE_COL[c], e, at, lo, hi, t, 40)


def trace(s, thick, lo, hi, a, tear):
    """what is left of the light: deep violet, torn along the way of the blade"""
    t = thick * swoosh(s.f, lo, hi, 0.8, 4.0)
    u = (R_IN + 0.01 - s.r) / np.maximum(t, 1e-4)
    g = s.grain(30, 26, 9)
    s.over(ramp(u, VIOLET, VIOLET, DEEP), a * (u >= 0) * (t > 1e-3) * np.clip((1.12 - u) * 3, 0, 1) * SP.sstep(tear - 0.10, tear + 0.08, g))


def cres_0(G, n, sd=1, hole=0.10, soft=0.40):          # whole and white-hot: thin from the far end, a third of the way in where the blade stops
    s = way(n, 1420, sd)
    fill(s, 0.56, hole, soft, k=0.35 + 0.65 * swoosh(s.f, -200, 120, 0.7))
    ring(s, R_IN - 0.006, 0.010, 0.85, PINK, lo=-176, hi=80, soft=40)
    ring(s, 0.62, 0.007, 0.6, PALE, 0.02, 30, -130, 60, soft=40)
    band(s, 0.235, swoosh(s.f, -168, 52, 1.35), white=0.42)
    return s.out(G, True)


def cres_1(G, n, sd=1, hole=0.42, soft=0.26):          # it comes apart: five lines round one middle, violet between them
    s = way(n, 1420, sd)
    fill(s, 0.34, hole, soft, ROSE, MAG, 0.7, k=0.3 + 0.7 * swoosh(s.f, -200, 110, 0.7))
    trace(s, 0.36, -150, 92, 0.72, 0.28)
    band(s, 0.075, swoosh(s.f, -150, 48, 1.3), white=0.25, rag=1.2)
    _strands(s, ((0.800, 0.0120, 0.95, 0, 0.006, 0, -168, 84, 0), (0.745, 0.0105, 0.9, 0, 0.010, 60, -146, 74, 0), (0.690, 0.0105, 0.85, 1, 0.012, -50, -132, 70, 0),
                 (0.630, 0.0095, 0.8, 1, 0.014, 40, -118, 62, 0), (0.560, 0.0085, 0.7, 2, 0.016, -60, -100, 54, 0)))
    return s.out(G, True)


def cres_2(G, n, sd=1):
    s = way(n, 1420, sd)
    trace(s, 0.34, -132, 84, 0.70, 0.40)
    _strands(s, ((0.812, 0.0120, 0.95, 0, 0.008, 0, -158, 82, 0), (0.755, 0.0100, 0.9, 1, 0.012, 60, -132, 74, 0.12), (0.700, 0.0100, 0.85, 1, 0.014, -50, -116, 70, 0.10),
                 (0.635, 0.0085, 0.75, 2, 0.018, 40, -100, 60, 0.20), (0.560, 0.0075, 0.65, 3, 0.020, -60, -80, 50, 0.26)))
    return s.out(G, True)


def cres_3(G, n, sd=1):
    s = way(n, 1420, sd)
    trace(s, 0.29, -104, 72, 0.66, 0.53)
    _strands(s, ((0.826, 0.0095, 0.9, 1, 0.012, 0, -142, 80, 0.10), (0.765, 0.0080, 0.8, 2, 0.016, 60, -112, 72, 0.26), (0.705, 0.0085, 0.8, 2, 0.018, -50, -94, 66, 0.24),
                 (0.630, 0.0070, 0.65, 3, 0.022, 40, -72, 54, 0.38)))
    return s.out(G, True)


def cres_4(G, n, sd=1):                                # two hairs
    s = way(n, 1420, sd)
    _strands(s, ((0.842, 0.0085, 0.85, 2, 0.016, 0, -122, 78, 0.30), (0.770, 0.0075, 0.75, 3, 0.022, 60, -86, 66, 0.40)))
    return s.out(G, True)


def dawn(G, n, sd=1):                                  # the piece of the rim the blade has done so far: from a point 104 deg back, swelling toward the blade
    s = way(n, 1470, sd)
    u0 = np.clip((s.f + 104) / 108, 0, 1)
    on = (1 - SP.sstep(-14, 8, s.f)) * (s.f > -104)                                    # (soft where it ends: no straight cut through the air)
    w = 0.15 * u0 ** 1.1 * on
    u = (R_IN - s.r) / np.maximum(w, 1e-4)
    g = s.grain()
    s.over(PALE, 0.50 * SP.sstep(-90, -10, s.f) * on * SP.sstep(0.44, 0.70, s.r) * (s.r < R_IN) * (0.72 + 0.56 * s.grain(26, 30, 5)))
    s.over(ramp((u - 0.30) / 0.9, WHITE, PINK, ROSE, MAG), (w > 1e-3) * (u >= -0.05) * np.clip((1.30 - u) / 0.75 * (0.42 + 0.9 * g), 0, 1))
    halo(s, on * SP.sstep(0.015, 0.05, w))
    return s.out(G, True)


def _back(f, **k):                                     # the same over the right side (cards have no mirror image: they are seen from one side only)
    return lambda G, n: f(G, n, -1, **k)


# -------------------------------------------------------------------------------------------- the hanging moons: the strip on the ground, the silk
def strip(G, n):                                       # 16 b long (top to bottom), 3.2 b wide: a thin white-pink heart, a pale area that tears at its edges
    s = Sheet(n, 1510)
    u, v = np.abs(s.x) * 1.6, s.y                      # blocks from the middle line
    end = 1 - SP.sstep(0.80, 0.99, np.abs(v) + 0.05 * SP.value(1511, s.x * 9 + 40, v * 0 + 3.5))
    g = 0.6 * SP.value(1512, s.x * 26 + 40, v * 3 + 40) + 0.4 * SP.value(1513, s.x * 60 + 40, v * 6 + 40)
    s.over((0.98, 0.74, 0.92), 0.40 * end * (1 - SP.sstep(1.10, 1.52, u + 0.35 * (g - 0.5))) * (0.62 + 0.62 * g))
    s.over((0.93, 0.50, 0.84), 0.62 * end * np.exp(-(u / 0.34) ** 2) * (0.6 + 0.6 * g))
    s.over((1.0, 0.965, 1.0), end * (1 - SP.sstep(0.10, 0.22, u * (0.8 + 0.5 * g))))
    return s.out(G)


def silk(G, n):                                        # threads that run round her, loose, each with a loop beside its way
    s = Sheet(n, 1530)
    for r, w, a, c, e, at, lo, hi in ((0.80, 0.0150, 1.0, 0, 0.05, 20, -160, 118), (0.74, 0.0115, 0.9, 1, 0.09, -70, -130, 150), (0.66, 0.0105, 0.8, 1, 0.12, 120, -20, 176), (0.86, 0.0095, 0.7, 2, 0.06, -120, 60, 178)):
        ring(s, r + 0.018 * np.sin(np.radians(s.f * 3 + 40 * at)), w, a, LINE_COL[c], e, at, lo, hi, 0, 60)
    return s.out(G)


# ------------------------------------------------------------------------------------------------------------ the violet cross
def burst(G, n, k=0):                                  # the ground bursts open: white, pink, a ragged violet edge like a cloud's; k 1: torn from the inside
    s = Sheet(n, 1550)
    y = s.y + 0.62
    ang, rad = np.degrees(np.arctan2(y, s.x)), np.hypot(s.x, y * 0.86)
    lobes = SP.value(1551, ang / 13 + 40, ang * 0 + 7.5)
    edge = (0.40 + 0.09 * k) + 0.62 * lobes ** 1.4 * (0.55 + 0.45 * np.abs(np.sin(np.radians(ang)))) + 0.10 * SP.value(1552, ang / 3.1 + 40, rad * 9 + 40)
    u = rad / np.maximum(edge, 0.05)
    puff = 0.6 * SP.value(1553, s.x * 7 + 40, s.y * 6 + 40) + 0.4 * SP.value(1554, s.x * 17 + 40, s.y * 15 + 40)
    a = (1 - SP.sstep(0.74, 1.0, u + 0.22 * (puff - 0.5))) * SP.sstep(-0.99, -0.80, s.y + 0.06 * puff)
    if k:
        a = a * SP.sstep(0.36, 0.60, puff + 0.45 * u) * 0.9
    s.over(ramp(u + 0.30 * (puff - 0.5) + 0.22 * k, WHITE, WHITE, PINK, ROSE, MAG, VIOLET), a)
    return s.out(G)


def spike(G, n):                                       # a needle of light, lying: a white heart, a pink fringe
    s = Sheet(n, 1560)
    w = 0.34 * np.clip(1 - np.abs(s.x), 0, 1) ** 1.5 + 0.02
    u = np.abs(s.y) / w
    s.over(ramp(u, WHITE, WHITE, PINK, ROSE), np.where(u < 0.95, np.clip(1.9 * (1 - u), 0.4, 1), 0))
    return s.out(G)


def star(G, n):                                        # a small four-pointed star
    s = Sheet(n, 1565)
    u = (np.abs(s.x) / 0.98) ** 0.40 + (np.abs(s.y) / 0.98) ** 0.40
    s.over(ROSE, 0.62 * np.exp(-(s.r / 0.17) ** 2), soft=True)
    s.over(ramp((u - 0.70) / 0.34, WHITE, PINK, ROSE), np.clip((1.06 - u) * 8, 0, 1))
    return s.out(G)


def dashes(G, n):                                      # two arcs of light in pieces
    s = Sheet(n, 1570)
    for r, w, k, a, lo, hi in ((R_IN, 0.0190, 13, 1.0, -158, 150), (0.70, 0.0140, 17, 0.9, -128, 166)):
        on = SP.sstep(0.44, 0.52, SP.value(1571 + int(r * 100), s.f / k + 40, s.r * 0 + 5.5))
        thick = 0.55 + 0.65 * SP.value(1573 + int(r * 100), s.f / 40 + 40, s.r * 0 + 5.5)
        ring(s, r, w * thick, a, (1.0, 0.93, 0.985) if r == R_IN else PINK, lo=lo, hi=hi, soft=10)
        s.a = np.where(np.abs(s.r - r) < 0.03, s.a * on, s.a)
    return s.out(G)


def dome(G, n, k=0):                                   # the dome from the side: 7 b wide, 2.9 b high, its foot at the bottom of the picture; k 1: in rags
    s = Sheet(n, 1580)
    y = (s.y + 0.88) / 1.76
    e = np.hypot(s.x / 0.915, y)
    inside = (e < 1) * (y > -0.02)
    along = np.degrees(np.arctan2(s.x, np.maximum(y, 1e-3)))
    g = 0.6 * SP.value(1581, along / 5 + 60, e * 14 + 40) + 0.4 * SP.value(1582, along / 2.2 + 60, e * 30 + 40)
    haze = 0.55 * SP.value(1583, s.x * 5 + 40, s.y * 9 + 40) + 0.45 * SP.value(1584, s.x * 13 + 40, s.y * 20 + 40)
    s.over(ramp(e, MAG, MAG, ROSE), inside * ((0.26 + 0.48 * e ** 3) if k == 0 else (0.12 + 0.52 * e ** 4)) * (0.55 + 0.75 * g) * (1 if k == 0 else SP.sstep(0.46, 0.66, g)))
    # smoke along its foot, violet, ragged
    foot = 1 - SP.sstep(0.05, 0.20 + 0.16 * haze, y)
    ends = 1 - SP.sstep(0.80, 0.98, np.abs(s.x) + 0.16 * (haze - 0.5))
    s.over(ramp(haze * 1.1, DEEP, VIOLET, MAG), ends * SP.sstep(-0.06, 0.0, y + 0.05 * haze) * foot * (0.78 - 0.12 * k) * SP.sstep(0.24 + 0.14 * k, 0.52 + 0.14 * k, haze + 0.26 * np.abs(s.x)))
    # its rim: a white line, broken once the dome goes
    s.over(ROSE, (0.46 if k == 0 else 0.22) * np.exp(-((e - 0.955) / 0.038) ** 2) * (y > 0.0), soft=True)
    d = np.abs(e - 0.965) / (0.030 if k == 0 else 0.015)
    t = 1.0 if k == 0 else SP.sstep(0.40, 0.56, SP.value(1585, along / 11 + 60, e * 0 + 3.5))
    s.over(ramp(d, WHITE, PINK, ROSE), np.clip(1.5 * (1 - d), 0, 1) * (y > 0.02) * t * (0.95 if k == 0 else 0.75))
    s.over(PINK, 0.6 * np.clip(1.3 * (1 - np.abs(e - 0.90 - 0.012 * np.sin(np.radians(along * 2))) / 0.011), 0, 1) * (y > 0.10) * t)
    return s.out(G)


def dust(G, n):                                        # what the dome throws round: a cloud of small dashes of light, thicker toward the middle
    s = Sheet(n, 1590)
    rnd = np.random.default_rng(1591)
    m = 0
    while m < 130:
        x, y = rnd.uniform(-0.94, 0.94, 2)
        d = math.hypot(x, y)
        if d > 0.94 or d < 0.10 or rnd.uniform() < 0.72 * d:
            continue
        m += 1
        t, l, w = math.atan2(x, y) + rnd.uniform(-0.5, 0.5) + math.pi / 2, rnd.uniform(0.012, 0.050), rnd.uniform(0.0060, 0.0115)
        u, v = (s.x - x) * math.cos(t) - (s.y - y) * math.sin(t), (s.x - x) * math.sin(t) + (s.y - y) * math.cos(t)
        s.over((WHITE, PINK, ROSE)[m % 3], (np.abs(u) < l) * (np.abs(v) < w) * rnd.uniform(0.65, 1.0))
    return s.out(G)


PICS = {'moon_ring_1': ring_1, 'moon_ring_2': ring_2, 'moon_ring_3': ring_3, 'moon_ring_4': ring_4, 'moon_ring_5': ring_5}
for _k, _f in (('dawn', dawn), ('cres_0', cres_0), ('cres_1', cres_1), ('cres_2', cres_2), ('cres_3', cres_3), ('cres_4', cres_4)):
    PICS[f'moon_{_k}'], PICS[f'moon_{_k}r'] = _f, _back(_f)
PICS |= {'moon_strip': strip, 'moon_silk': silk, 'moon_burst_0': burst, 'moon_burst_1': lambda G, n: burst(G, n, 1), 'moon_spike': spike, 'moon_star': star, 'moon_dashes': dashes,
         'moon_dome_0': dome, 'moon_dome_1': lambda G, n: dome(G, n, 1), 'moon_dust': dust}
# the hanging moons, which lie before the moon of the sky and before her: their light keeps to the rim, the middle is free
for _k, _f, _a in (('fall_0', cres_0, dict(hole=0.44, soft=0.26)), ('fall_1', cres_1, dict(hole=0.56, soft=0.16))):
    PICS[f'moon_{_k}'], PICS[f'moon_{_k}r'] = (lambda G, n, f=_f, a=_a: f(G, n, 1, **a)), _back(_f, **_a)
RES = {k: 128 if k in ('moon_spike', 'moon_star') else 256 for k in PICS}
