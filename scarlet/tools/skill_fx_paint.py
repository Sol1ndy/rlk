#!/usr/bin/env python3
"""Painters of the skills' effect glyphs (font rlk:skfx); those of the burst skills: tools/skill_fx_red.py, skill_fx_white.py. Imported by tools/build_skill_fx.py --resourcepack only.

Every picture is drawn here from formulas (numpy, own hash noise, no fonts, no random module), so the same source always
gives the same bytes. The look: a white-hot thin line, blue-white lightning braided round it, a grainy fan behind it,
hard needles; no soft cartoon glow.

Two facts of the 26.3 client decide how the fall-offs are made (shader core/text):
  - a texel under alpha 0.1 is thrown away: a wide faint glow would end in a hard edge, so every soft part thins out as
    GRAIN (fewer and fewer texels of a readable alpha) instead of as a smooth ramp;
  - the blending is plain 'over', not additive: brightness is alpha times whiteness, the core has to be nearly opaque.
"""
import math

import numpy as np

# ice white to light blue: the beta skills and 템페스트 (gold, yellow, violet and deep blue are the boss's cues). Another ramp: canvas.ramp
RAMP = ((0.0, (0x86, 0xCB, 0xFF)), (0.35, (0xB6, 0xE2, 0xFF)), (0.7, (0xE2, 0xF5, 0xFF)), (1.0, (0xFF, 0xFF, 0xFF)))
A_MIN = 0.115                       # the smallest alpha that is written: just over the shader's 0.1


# ------------------------------------------------------------------------------------------------- noise
def _hash(a):
    a = a.astype(np.uint64)
    a = (a ^ (a >> np.uint64(30))) * np.uint64(0xBF58476D1CE4E5B9)
    a = (a ^ (a >> np.uint64(27))) * np.uint64(0x94D049BB133111EB)
    return a ^ (a >> np.uint64(31))


def white(seed, h, w):
    """white noise 0..1, one value per texel"""
    n = np.arange(h * w, dtype=np.uint64) + np.uint64(((seed * 7919 + 1) * 0x9E3779B97F4A7C15) & 0xffffffffffffffff)
    return ((_hash(n) >> np.uint64(12)).astype(np.float64) / float(1 << 52)).reshape(h, w)


def blue(seed, h, w):
    """noise 0..1 (evenly spread) without its low frequencies: texels thinned out by it stand apart from each other. Plain white
    noise thins them out in clumps, and the end of a soft part looks dirty"""
    a = white(seed, h, w)
    fy, fx = np.fft.fftfreq(h)[:, None], np.fft.rfftfreq(w)[None, :]
    high = 1.0 - np.exp(-(fx * fx + fy * fy) / (2 * 0.2 ** 2))
    for _ in range(8):
        order = np.argsort(np.fft.irfft2(np.fft.rfft2(a) * high, s=(h, w)), axis=None, kind='stable')
        a = np.empty(h * w)
        a[order] = (np.arange(h * w) + 0.5) / (h * w)
        a = a.reshape(h, w)
    return a


def value(seed, u, v, wrap_u=0):
    """smooth value noise at the points (u, v) (lattice step 1), optionally periodic in u"""
    iu, iv = np.floor(u), np.floor(v)
    fu, fv = u - iu, v - iv
    fu, fv = fu * fu * (3 - 2 * fu), fv * fv * (3 - 2 * fv)
    iu, iv = iu.astype(np.int64), iv.astype(np.int64)

    def at(a, b):
        if wrap_u:
            a = np.mod(a, wrap_u)
        k = (a + 4096).astype(np.uint64) * np.uint64(73856093) + (b + 4096).astype(np.uint64) * np.uint64(19349663)
        return (_hash(k + np.uint64(seed * 83492791 + 5)) >> np.uint64(12)).astype(np.float64) / float(1 << 52)
    top = at(iu, iv) * (1 - fu) + at(iu + 1, iv) * fu
    bot = at(iu, iv + 1) * (1 - fu) + at(iu + 1, iv + 1) * fu
    return top * (1 - fv) + bot * fv


class Rng:
    """a small deterministic generator for the shapes (strand paths, needle angles)"""

    def __init__(self, seed):
        self.s = (seed * 2654435761 + 12345) & 0xffffffffffffffff

    def __call__(self, a=0.0, b=1.0):
        self.s = (self.s * 6364136223846793005 + 1442695040888963407) & 0xffffffffffffffff
        return a + (b - a) * ((self.s >> 24) / float(1 << 40))


def sstep(e0, e1, x):
    t = np.clip((x - e0) / (e1 - e0), 0.0, 1.0)
    return t * t * (3 - 2 * t)


# ------------------------------------------------------------------------------------------------- canvas
class Canvas:
    """alpha and whiteness planes; layers are laid over each other"""

    def __init__(self, w, h, seed):
        self.w, self.h, self.seed, self.ramp = w, h, seed, RAMP
        self.a = np.zeros((h, w))
        self.t = np.zeros((h, w))
        yy, xx = np.mgrid[0:h, 0:w]
        self.x, self.y = xx + 0.5, yy + 0.5
        self.n = blue(seed, h, w)

    def over(self, al, wh):
        al = np.clip(al, 0.0, 1.0)
        a = self.a * (1 - al) + al
        with np.errstate(divide='ignore', invalid='ignore'):
            self.t = np.where(a > 0, (self.t * self.a * (1 - al) + wh * al) / np.where(a > 0, a, 1), 0.0)
        self.a = a

    def grain(self, dens, al, wh, low=0.17):
        """a soft part of alpha dens * al: smooth with a fine grain while it can be drawn, and where it gets fainter than `low`
        fewer and fewer texels of that alpha (large pale areas take the smallest one the shader lets through)"""
        want = np.clip(dens, 0, 1) * al
        fine = want * (0.91 + 0.18 * self.n)
        sparse = np.where(self.n * low < want, low, 0.0)
        self.over(np.where(want >= low, fine, np.where(want > 0.006, sparse, 0.0)), wh)

    def stroke(self, pts, half, al=1.0, wh=1.0, glow=0.0, glow_a=0.3, fade=None):
        """a polyline with a width per point (half widths in texels) and a grainy halo of `glow` texels round it"""
        m = max(half) + 1.5 + glow * 2.2
        core, halo = np.zeros((self.h, self.w)), np.zeros((self.h, self.w))
        k = len(pts) - 1
        for i in range(k):
            (x0, y0), (x1, y1) = pts[i], pts[i + 1]
            xa, xb = int(max(0, math.floor(min(x0, x1) - m))), int(min(self.w, math.ceil(max(x0, x1) + m)))
            ya, yb = int(max(0, math.floor(min(y0, y1) - m))), int(min(self.h, math.ceil(max(y0, y1) + m)))
            if xa >= xb or ya >= yb:
                continue
            x, y = self.x[ya:yb, xa:xb], self.y[ya:yb, xa:xb]
            dx, dy = x1 - x0, y1 - y0
            ll = dx * dx + dy * dy
            t = np.clip(((x - x0) * dx + (y - y0) * dy) / ll, 0, 1) if ll > 0 else np.zeros_like(x)
            d = np.hypot(x - x0 - dx * t, y - y0 - dy * t)
            hw = half[i] + (half[i + 1] - half[i]) * t
            f = 1.0 if fade is None else fade[i] + (fade[i + 1] - fade[i]) * t
            # a line thinner than a texel gets fainter instead of vanishing between two texels
            c = np.clip(hw + 0.5 - d, 0, 1) * np.minimum(1.0, hw * 2 + 0.25) * f
            core[ya:yb, xa:xb] = np.maximum(core[ya:yb, xa:xb], c)
            if glow > 0:
                g = np.exp(-(np.maximum(0, d - hw) / glow) ** 2) * f
                halo[ya:yb, xa:xb] = np.maximum(halo[ya:yb, xa:xb], g)
        if glow > 0:
            self.grain(halo * 0.62, glow_a * (0.55 + 0.45 * halo), 0.12 + 0.3 * halo)
        self.over(core * al, wh)

    def dot(self, x, y, lx, ly, ang, al, wh):
        """one flake: a small hard rectangle (lx by ly texels) turned by ang"""
        r = math.hypot(lx, ly) + 1.5
        xa, xb, ya, yb = int(max(0, x - r)), int(min(self.w, x + r + 1)), int(max(0, y - r)), int(min(self.h, y + r + 1))
        if xa >= xb or ya >= yb:
            return
        c, s = math.cos(ang), math.sin(ang)
        px, py = self.x[ya:yb, xa:xb] - x, self.y[ya:yb, xa:xb] - y
        u, v = np.abs(px * c + py * s), np.abs(-px * s + py * c)
        m = np.clip(lx / 2 + 0.5 - u, 0, 1) * np.clip(ly / 2 + 0.5 - v, 0, 1) * al
        a = self.a[ya:yb, xa:xb]
        na = a * (1 - m) + m
        self.t[ya:yb, xa:xb] = np.where(na > 0, (self.t[ya:yb, xa:xb] * a * (1 - m) + wh * m) / np.where(na > 0, na, 1), 0)
        self.a[ya:yb, xa:xb] = na

    def rgba(self):
        """the finished picture, 8 bit; alpha in 5-bit steps (the grain would not compress otherwise)"""
        t = np.clip(self.t, 0, 1)
        rgb = np.zeros((self.h, self.w, 3))
        for (t0, c0), (t1, c1) in zip(self.ramp, self.ramp[1:]):
            m = (t >= t0) & (t <= t1)
            f = ((t - t0) / (t1 - t0))[..., None]
            rgb = np.where(m[..., None], np.array(c0) * (1 - f) + np.array(c1) * f, rgb)
        rgb = np.round(rgb / 8.0) * 8.0
        a = np.where(self.a < A_MIN, 0.0, np.clip(self.a, 0, 1))
        a = np.round(a * 31) / 31 * 255
        out = np.zeros((self.h, self.w, 4), dtype=np.uint8)
        out[..., :3] = np.where(a[..., None] > 0, np.clip(rgb, 0, 255), 0).astype(np.uint8)
        out[..., 3] = np.round(a).astype(np.uint8)
        return out


# ------------------------------------------------------------------------------------------------- lightning
def jag(p0, p1, rough, rnd, depth=5):
    """a lightning path from p0 to p1 (midpoint displacement; rough = the first throw as a share of the length)"""
    pts = [p0, p1]
    amp = math.hypot(p1[0] - p0[0], p1[1] - p0[1]) * rough
    for _ in range(depth):
        out = [pts[0]]
        for a, b in zip(pts, pts[1:]):
            dx, dy = b[0] - a[0], b[1] - a[1]
            ll = math.hypot(dx, dy) or 1.0
            o, s = rnd(-1, 1) * amp, rnd(0.36, 0.64)
            out += [(a[0] + dx * s - dy / ll * o, a[1] + dy * s + dx / ll * o), b]
        pts = out
        amp *= 0.52
    return pts


def bolt(cv, pts, w0, w1, rnd, branches=0, reach=40, glow=3.0, al=1.0, wh=1.0, glow_a=0.32, sub=0.6, tips=0.0):
    """a strand that thins from w0 to w1 (half widths) with side branches; tips = the share of its length over which each end
    runs out into a point (a strand that just stops has a blunt, boxy end)"""
    n = len(pts)
    half = [w0 + (w1 - w0) * i / (n - 1) for i in range(n)]
    fade = None
    if tips:
        fade = [min(1.0, 0.08 + min(i, n - 1 - i) / (tips * (n - 1))) for i in range(n)]
        half = [max(0.2, a * f) for a, f in zip(half, fade)]
    for _ in range(branches):
        i = int(rnd(0.12, 0.85) * (n - 1))
        j = min(n - 1, i + 2)
        ang = math.atan2(pts[j][1] - pts[i][1], pts[j][0] - pts[i][0]) + rnd(0.45, 1.05) * (1 if rnd() < 0.5 else -1)
        ln = reach * rnd(0.45, 1.0)
        q = jag(pts[i], (pts[i][0] + math.cos(ang) * ln, pts[i][1] + math.sin(ang) * ln), 0.2, rnd, 4)
        m = len(q)
        cv.stroke(q, [max(0.18, half[i] * sub * (1 - k / (m - 1))) for k in range(m)], al * 0.9, wh * 0.92, glow * 0.7, glow_a * 0.7)
    cv.stroke(pts, half, al, wh, glow, glow_a, fade)


# ------------------------------------------------------------------------------------------------- quarter arcs
# The tile is one quarter of a disc: its lower left corner = the middle of the swing, +x = angle 0, up = angle 90 degrees,
# the swing runs from 0 to 90. Tiles laid side by side make any swing; every picture that is meant to be continued has the
# same cut through it at 0 and at 90 (all noise runs periodically over the 90 degrees).
RIM = 0.945
HAIR = 2101                 # one seed for the hair lines of all arcs: with a seed per picture they would break off at every joint


def polar(cv):
    x, y = cv.x / cv.w, (cv.h - cv.y) / cv.h
    return np.hypot(x, y), np.degrees(np.arctan2(y, x)) / 90.0


def arc(cv, line, amp, depth, al=1.0, grain=1.0, hair=0.5, cut=None):
    """a crescent: line(p) = half width of the white line, amp(p) = strength of the fan, depth(p) = how far it reaches inwards
    (p = 0..1 over the quarter)"""
    r, p = polar(cv)
    ln, am, dp = line(p), amp(p), np.maximum(depth(p), 1e-3)
    u = (RIM - r) / dp
    inside = (u >= 0) & (u <= 1)
    # hair lines along the swing: noise that is fine across it and slow along it
    hr = value(HAIR, p * 3, r * 150, 3) * 0.6 + value(HAIR + 1, p * 6, r * 70, 6) * 0.4
    fan = np.where(inside, (1 - np.clip(u, 0, 1)) ** 1.35, 0) * am * (1 - hair + hair * 1.7 * hr)
    if cut is not None:
        fan = fan * cut(p, r)
    cv.grain(np.clip(fan * 1.25, 0, 1) * grain, np.clip(0.2 + fan * 0.95, 0, 0.9) * al, 0.1 + 0.75 * np.clip(fan, 0, 1))
    body = np.where(inside, np.clip(1 - u * 3.1, 0, 1), 0) * am
    if cut is not None:
        body = body * cut(p, r)
    cv.over(np.clip(body * (0.72 + 0.4 * hr), 0, 0.93) * al, 0.55 + 0.45 * body)
    # the line itself, a cold edge outside it
    d = np.abs(r - RIM) * cv.w
    k = 1.0 if cut is None else cut(p, r)
    edge = np.exp(-(np.maximum(0, d - ln) / 3.4) ** 2) * np.clip(ln, 0, 1) * k
    cv.grain(edge * 0.8, 0.34 * al, 0.2)
    cv.over(np.clip(ln + 0.5 - d, 0, 1) * np.minimum(1, ln * 1.6) * al * k, 1.0)


def const(v):
    return lambda p: np.full_like(p, v)


def ramp(a, b, v0, v1):
    return lambda p: v0 + (v1 - v0) * sstep(a, b, p)


def arc_hot(cv):
    arc(cv, const(2.6), const(1.0), const(0.36))


def _gaps(seed, share, step=5):
    """the arc breaks up into streaks: noise that is slow along the swing and fine across it. No streak touches the two ends of the
    tile: often nothing follows there, and it would end in a straight cut"""
    def f(p, r):
        n = value(seed, p * step, r * 62, step) * 0.72 + value(seed + 9, p * step * 3, r * 120, step * 3) * 0.28
        return sstep(share - 0.07, share + 0.09, n - 0.6 * (1 - sstep(0.0, 0.2, np.minimum(p, 1 - p))))
    return f


def arc_brk(cv):
    arc(cv, const(1.1), const(0.62), const(0.30), hair=0.6, cut=_gaps(cv.seed + 40, 0.55))


def arc_head(cv, flip=False):
    """the front end of the swing: the crescent swells and runs out in a blade-sharp tip"""
    def f(p):
        return 1 - p if flip else p
    arc(cv, lambda p: 2.6 * (1 - sstep(0.78, 0.985, f(p))), lambda p: 1.0 - 0.15 * sstep(0.5, 0.9, f(p)),
        lambda p: (0.36 + 0.10 * sstep(0.0, 0.55, f(p))) * (1 - sstep(0.55, 0.97, f(p))) + 0.002)


def arc_tail(cv, flip=False):
    """the back end: from nothing to the full crescent"""
    def f(p):
        return 1 - p if flip else p
    arc(cv, lambda p: 2.6 * sstep(0.03, 0.8, f(p)) ** 0.8, lambda p: sstep(0.08, 1.0, f(p)),
        lambda p: 0.02 + 0.34 * sstep(0.1, 1.0, f(p)))


def ring_path(cv, rnd, r0, sway, knots, p0=0.0, p1=1.0, r_end=None, fine=0.010):
    """a strand that follows the rim: knots in (angle, radius), jagged between them. At both ends it stands at r_end, so the
    strands of neighbouring tiles meet"""
    r_end = r0 if r_end is None else r_end
    ks = []
    for i in range(knots + 1):
        p = p0 + (p1 - p0) * i / knots
        j = 0 if i in (0, knots) else rnd(-0.32, 0.32) * (p1 - p0) / knots
        ks.append((p + j, r_end if i in (0, knots) else r0 + rnd(-1, 1) * sway))
    pts = []
    for (pa, ra), (pb, rb) in zip(ks, ks[1:]):
        seg = [(pa, ra), (pb, rb)]
        amp = 0.35 * abs(pb - pa)
        for _ in range(3):
            out = [seg[0]]
            for a, b in zip(seg, seg[1:]):
                out += [((a[0] + b[0]) / 2 + rnd(-1, 1) * amp * 0.25, (a[1] + b[1]) / 2 + rnd(-1, 1) * (amp * 0.16 + fine)), b]
            seg = out
            amp *= 0.5
        pts += seg if not pts else seg[1:]
    # a strand that left the tile would be cut off in a straight line
    return [(min(r, 0.975) * math.cos(p * math.pi / 2) * cv.w, cv.h - min(r, 0.975) * math.sin(p * math.pi / 2) * cv.h) for p, r in pts]


def zap(cv, strands, w, glow, twigs, sway=0.045, al=1.0, broken=0):
    """the lightning braid round the arc's line, one quarter. Every strand runs out into a point at both ends of the tile: often nothing
    follows there, and a thick strand would be cut off in a straight line"""
    rnd = Rng(cv.seed)
    for i in range(strands):
        ends = (RIM - 0.004, RIM - 0.045, RIM + 0.012)[i % 3]
        pts = ring_path(cv, rnd, RIM - 0.012 - 0.03 * (i % 2), sway * (1 + 0.5 * i), 7 + i, r_end=ends)
        if broken:
            n = len(pts)
            for _ in range(broken):
                a = int(rnd(0, 0.9) * n)
                b = min(n - 1, a + int(n * rnd(0.06, 0.17)))
                if b - a > 2:
                    m = b - a
                    bolt(cv, pts[a:b + 1], w, w * 0.6, rnd, 0, glow=glow, al=al, tips=0.3)
                    if rnd() < twigs / 10:
                        bolt(cv, pts[a:a + m // 2 + 1], w * 0.7, 0.2, rnd, 1, 30, glow * 0.6, al * 0.9)
        else:
            bolt(cv, pts, w * (1 - 0.22 * i), w * (1 - 0.22 * i), rnd, twigs, 34, glow, al, tips=0.07)


# ------------------------------------------------------------------------------------------------- thrusts and flashes
def lance(cv):
    """the thrust: from a thin tail at the left to a needle tip at the right"""
    w, h, mid = cv.w, cv.h, cv.h / 2
    u, v = cv.x / w, cv.y - mid
    rnd = Rng(cv.seed)
    half = 0.4 + (h * 0.30) * sstep(0.02, 0.62, u) * (1 - sstep(0.62, 0.985, u)) ** 0.8
    d = np.abs(v) / np.maximum(half, 0.5)
    hr = value(cv.seed + 1, u * 3, v * 0.7 + 50) * 0.6 + value(cv.seed + 2, u * 7, v * 1.7 + 90) * 0.4
    body = np.clip(1 - d, 0, 1) ** 0.8
    cv.grain(body * (0.6 + 0.7 * hr), 0.2 + 0.6 * body, 0.15 + 0.7 * body)
    cv.over(np.clip(half * 0.34 + 0.5 - np.abs(v), 0, 1) * sstep(0.0, 0.25, u) * (1 - sstep(0.9, 0.995, u)), 1.0)
    for _ in range(9):                                      # hair lines beside it
        y, a, ln = rnd(-0.42, 0.42) * h, rnd(0.05, 0.55), rnd(0.18, 0.4)
        cv.stroke([(a * w, mid + y), ((a + ln) * w, mid + y * 0.72)], [0.2, 0.55], 0.75, 0.85)
    for _ in range(2):
        pts = jag((w * rnd(0.02, 0.12), mid + rnd(-4, 4)), (w * 0.965, mid + rnd(-2, 2)), 0.055, rnd, 6)
        bolt(cv, pts, 1.0, 0.7, rnd, 3, 26, 2.6, 0.95)


def braid(cv, rnd, n, i, sway, inset):
    """the path of strand i along a straight cut, from tip to tip: it swings sway texels to either side; the later strands start and end
    up to `inset` of the length further in"""
    w, mid, ph = cv.w, cv.h / 2, rnd(0, 6.28)
    p0, p1 = 0.012 + rnd(0, inset) * (i > 0), 0.988 - rnd(0, inset) * (i > 0)
    pts = []
    for j in range(n + 1):
        p = j / n
        e = min(1.0, 5 * p, 5 * (1 - p))
        pts.append(((p0 + (p1 - p0) * p) * w, mid + (math.sin(j * 0.62 + ph + i * 2.1) * sway * 0.62 + rnd(-1, 1) * sway * 0.62) * e))
    fine = [pts[0]]
    for a, b in zip(pts, pts[1:]):
        fine += [((a[0] + b[0]) / 2 + rnd(-2, 2), (a[1] + b[1]) / 2 + rnd(-2.6, 2.6)), b]
    return fine


def slit(cv, k):
    """a straight cut seen from its side: a slim white lens and the lightning that leaves it. 0 the cut, 1 thinner and more
    lightning, 2 and 3 the lightning alone (the second one thinner)"""
    w, h, mid = cv.w, cv.h, cv.h / 2
    u, v = cv.x / w * 2 - 1, cv.y - mid
    rnd = Rng(cv.seed)
    lens = np.clip(1 - np.abs(u) / 0.985, 0, 1) ** 0.62
    if k < 2:
        half = lens * (6.4, 2.6)[k]
        hr = value(cv.seed + 1, u * 4 + 9, v * 0.9 + 50)
        soft = np.exp(-(np.maximum(0, np.abs(v) - half) / (7.5, 5.5)[k]) ** 2) * lens
        cv.grain(soft * (0.55 + 0.7 * hr), (0.62, 0.42)[k], 0.15 + 0.5 * soft)
        cv.over(np.clip(half + 0.5 - np.abs(v), 0, 1), 1.0)
        for _ in range((7, 4)[k]):                          # hair lines beside it
            y, a, ln = rnd(-0.30, 0.30) * h, rnd(0.10, 0.6), rnd(0.14, 0.32)
            cv.stroke([(a * w, mid + y), ((a + ln / 2) * w, mid + y * 0.95), ((a + ln) * w, mid + y * 0.9)], [0.15, 0.7, 0.15], 0.8, 0.85)
    for i in range((2, 3, 3, 2)[k]):
        fine = braid(cv, rnd, 22, i, (0.13, 0.20, 0.23, 0.25)[k] * h, 0.07)
        bolt(cv, fine, (1.0, 1.35, 1.25, 1.0)[k] - 0.18 * i, (0.9, 1.1, 0.9, 0.7)[k] - 0.15 * i, rnd, (2, 4, 5, 6)[k], 26, 2.8, 1,
             tips=0.13)


def needles(cv, count, r0, r1, wmin, wmax, rnd, al=1.0, cx=None, cy=None, squash=1.0, arc_=(0, 2 * math.pi), wh=1.0):
    """thin spikes that fly outwards: broad near the middle, needle-sharp at the end"""
    cx, cy = cv.w / 2 if cx is None else cx, cv.h / 2 if cy is None else cy
    R = min(cv.w, cv.h) / 2
    for i in range(count):
        th = arc_[0] + (arc_[1] - arc_[0]) * (i + rnd(0.1, 0.9)) / count
        a, b = r0 * rnd(0.6, 1.3) * R, r1 * rnd(0.45, 1.0) * R
        c, s = math.cos(th), math.sin(th) * squash
        wd = rnd(wmin, wmax)
        cv.stroke([(cx + c * a, cy + s * a), (cx + c * (a + b) / 2, cy + s * (a + b) / 2), (cx + c * b, cy + s * b)],
                  [wd, wd * 0.62, 0.15], al, wh)


def star(cv, k):
    """the flash at the contact: hard needles, no halo"""
    rnd = Rng(cv.seed)
    c = cv.w / 2
    r = np.hypot(cv.x - c, cv.y - c) / c
    if k == 0:
        cv.grain(np.exp(-(r / 0.34) ** 2) * 0.9, 0.5, 0.35)
        needles(cv, 22, 0.05, 0.62, 1.2, 3.0, rnd)
        for th, ln in ((0.35, 0.98), (0.35 + math.pi, 0.9), (1.95, 0.86), (1.95 + math.pi, 0.95)):
            cv.stroke([(c, c), (c + math.cos(th) * c * ln, c + math.sin(th) * c * ln)], [6.5, 0.2], 1, 1, 2.5, 0.3)
        cv.over(1 - sstep(0.13, 0.22, r), 1.0)
    else:
        needles(cv, 26, 0.34, 0.95, 0.5, 1.5, rnd)
        cv.grain(np.exp(-((r - 0.33) / 0.10) ** 2) * 0.55, 0.42, 0.3)


def spray(cv, k):
    """a tall tongue of sparks thrown up from the bottom middle"""
    w, h = cv.w, cv.h
    rnd = Rng(cv.seed)
    cx, by = w / 2, h - 3
    if k == 0:
        yy = (by - cv.y) / h
        half = (0.05 + 0.19 * sstep(0, 0.45, yy)) * (1 - 0.75 * sstep(0.35, 0.95, yy)) * w
        d = np.abs(cv.x - cx - 6 * np.sin(yy * 5)) / np.maximum(half, 1)
        hr = value(cv.seed + 3, cv.x / 5.0, cv.y / 42.0)
        body = np.clip(1 - d, 0, 1) * (1 - sstep(0.45, 0.98, yy))
        cv.grain(body * (0.45 + 1.1 * hr), 0.25 + 0.6 * body, 0.2 + 0.8 * body)
        cv.over(np.clip(body * 2.2 - 0.9, 0, 1) * (0.6 + 0.5 * hr), 1.0)
    for i in range(46 if k == 0 else 58):
        th = -math.pi / 2 + rnd(-1, 1) * rnd(0.05, 0.62)
        a = rnd(0.02, 0.5 if k == 0 else 0.75) * h
        ln = rnd(0.10, 0.34 if k == 0 else 0.16) * h
        x0, y0 = cx + math.cos(th) * a * 0.9, by + math.sin(th) * a
        cv.stroke([(x0, y0), (x0 + math.cos(th) * ln * 0.9, y0 + math.sin(th) * ln)], [rnd(0.6, 1.7), 0.2], 1, rnd(0.7, 1.0))
    for i in range(2):
        bolt(cv, jag((cx + rnd(-8, 8), by), (cx + rnd(-34, 34), h * rnd(0.08, 0.3)), 0.13, rnd, 5), 1.3, 0.4, rnd, 3, 40, 2.8, 1)


def burst(cv, k):
    """the big contact of the fourth thrust: 0 a white core with thick spikes, 1 the same torn open, 2 the last needles"""
    rnd = Rng(cv.seed)
    c = cv.w / 2
    dx, dy = (cv.x - c) / c, (cv.y - c) / c
    r, th = np.hypot(dx, dy), np.arctan2(dy, dx)
    lump = value(cv.seed + 1, th / (2 * math.pi) * 11 + 20, r * 0 + 3.5, 0) * 0.6 + value(cv.seed + 2, th / (2 * math.pi) * 27 + 60, r * 0 + 7.5) * 0.4
    if k == 0:
        fine = value(cv.seed + 3, th / (2 * math.pi) * 60 + 90, r * 9)
        R = 0.20 + 0.30 * lump + 0.12 * fine
        cv.grain(np.exp(-(r / 0.56) ** 2) * 0.85 * (1 - sstep(0.62, 0.96, r)), 0.55, 0.2, low=0.12)
        needles(cv, 60, 0.06, 0.74, 1.6, 4.6, rnd)
        needles(cv, 16, 0.06, 1.0, 2.2, 5.0, rnd)
        for i in range(6):
            a = rnd(0, 2 * math.pi)
            bolt(cv, jag((c, c), (c + math.cos(a) * c * 0.9, c + math.sin(a) * c * 0.9), 0.13, rnd, 5), 2.2, 0.4, rnd, 3, 40, 3, 1)
        cv.over(1 - sstep(R - 0.05, R + 0.03, r), 1.0)
    elif k == 1:
        R = 0.36 + 0.30 * lump
        ring = (1 - sstep(R - 0.06, R + 0.08, r)) * sstep(0.02, R, r)
        cv.grain(ring * (0.35 + 0.9 * lump), 0.62, 0.25 + 0.5 * ring)
        cv.over((1 - sstep(0.06, 0.24, r)) * 0.95, 1.0)
        needles(cv, 40, 0.30, 0.97, 1.0, 3.0, rnd)
        for i in range(5):
            a = rnd(0, 2 * math.pi)
            bolt(cv, jag((c, c), (c + math.cos(a) * c * 0.88, c + math.sin(a) * c * 0.88), 0.16, rnd, 5), 1.7, 0.4, rnd, 3, 44, 3, 1)
    else:
        needles(cv, 34, 0.62, 1.0, 0.4, 1.2, rnd)
        for i in range(6):
            a = rnd(0, 2 * math.pi)
            bolt(cv, jag((c + math.cos(a) * c * 0.12, c + math.sin(a) * c * 0.12), (c + math.cos(a) * c * 0.8, c + math.sin(a) * c * 0.8),
                         0.2, rnd, 5), 1.0, 0.3, rnd, 2, 40, 2.4, 0.95)


# ------------------------------------------------------------------------------------------------- floor
def floor_light(cv):
    """light on the floor: a pale pool, broken by darker lumps (the ground is not a mirror); its end is a narrow band of grain"""
    c = cv.w / 2
    r = np.hypot(cv.x - c, cv.y - c) / c
    lump = value(cv.seed + 1, cv.x / 34.0, cv.y / 34.0) * 0.6 + value(cv.seed + 2, cv.x / 13.0, cv.y / 13.0) * 0.4
    f = np.clip(1 - r / 0.97, 0, 1)
    al = (0.84 * f ** 1.9 + 0.085 * sstep(0.0, 0.3, f)) * (0.55 + 0.9 * lump)
    cv.grain(np.ones_like(f), np.clip(al, 0, 0.82), np.clip(0.12 + 1.05 * f, 0, 1), low=0.12)


def tendrils(cv, k):
    """lightning that crawls over the floor away from the middle"""
    rnd = Rng(cv.seed)
    c = cv.w / 2
    n = (7, 6, 6)[k]
    for i in range(n):
        a = 2 * math.pi * (i + rnd(0.15, 0.85)) / n
        r0, r1 = (0.03, 0.14, 0.42)[k] * c, (0.80, 0.97, 0.98)[k] * c * rnd(0.72, 1.0)
        bend = rnd(-0.5, 0.5)
        pts = jag((c + math.cos(a) * r0, c + math.sin(a) * r0), (c + math.cos(a + bend) * r1, c + math.sin(a + bend) * r1), 0.17, rnd, 6)
        w = (1.9, 1.35, 0.85)[k]
        bolt(cv, pts, w, 0.35, rnd, (4, 3, 2)[k], 50, (3.6, 3.0, 2.2)[k], 1.0)


def flakes(cv, k):
    """small hard white chips flying apart, longer ones further out"""
    rnd = Rng(cv.seed)
    c = cv.w / 2
    for i in range((120, 80)[k]):
        a, r = rnd(0, 2 * math.pi), (0.2 + 0.78 * math.sqrt(rnd())) * c
        ln = rnd(1.8, 5.0) if rnd() < 0.8 else rnd(6.0, 10.0)
        cv.dot(c + math.cos(a) * r, c + math.sin(a) * r, ln * (1, 0.7)[k], rnd(1.2, 2.6) * (1, 0.8)[k],
               a + rnd(-0.5, 0.5), rnd(0.75, 1.0), rnd(0.55, 1.0))


def shock(cv):
    """a pressure ring: a thin uneven line and the air it combs outwards, further here and less far there"""
    c = cv.w / 2
    r = np.hypot(cv.x - c, cv.y - c) / c
    th = np.arctan2(cv.y - c, cv.x - c) / (2 * math.pi) + 0.5
    lump = value(cv.seed + 1, th * 9, r * 0 + 2.5, 9)
    far = 0.09 + 0.20 * lump
    u = (r - 0.70) / far
    comb = value(cv.seed + 2, th * 190, r * 3, 190) * 0.6 + value(cv.seed + 3, th * 71, r * 2 + 40, 71) * 0.4
    air = np.where((u > 0) & (u < 1), (1 - np.clip(u, 0, 1)) ** 1.3, 0) * sstep(0.34, 0.74, comb)
    cv.grain(air * 1.15, 0.72, 0.35 + 0.5 * comb)
    n = value(cv.seed + 4, th * 30, r * 0 + 7.5, 30)
    d = np.abs(r - 0.70 - 0.006 * (n - 0.5)) * c
    cv.over(np.clip(0.7 + 1.9 * n + 0.5 - d, 0, 1) * (0.45 + 0.55 * n), 1.0)


def ring(cv):
    """a thin ring with lightning round it"""
    rnd = Rng(cv.seed)
    c = cv.w / 2
    r = np.hypot(cv.x - c, cv.y - c) / c
    cv.over(np.clip(1.5 + 0.5 - np.abs(r - 0.88) * c, 0, 1), 1.0)
    cv.grain(np.exp(-((r - 0.86) / 0.05) ** 2) * 0.7, 0.4, 0.25)
    for s in range(2):
        pts, n = [], 40
        off = [rnd(-0.055, 0.055) for _ in range(n)]
        for i in range(n + 1):
            a, rr = 2 * math.pi * i / n, 0.875 + off[i % n]
            pts.append((c + math.cos(a) * rr * c, c + math.sin(a) * rr * c))
        bolt(cv, pts, 0.9, 0.9, rnd, 4, 20, 2.2, 0.95)


# ------------------------------------------------------------------------------------------------- upright pieces and waves
def column(cv, k):
    """the kick's upright light: 0 a beam with bolts, 1 bolts alone, 2 their rest"""
    w, h = cv.w, cv.h
    rnd = Rng(cv.seed)
    cx = w / 2
    y = (h - cv.y) / h
    if k == 0:
        half = w * (0.07 + 0.20 * (1 - y) ** 2.0) * (1 - 0.8 * sstep(0.45, 1.0, y))
        d = np.abs(cv.x - cx) / np.maximum(half, 0.6)
        hr = value(cv.seed + 1, cv.x / 3.0, cv.y / 70.0) * 0.6 + value(cv.seed + 2, cv.x / 1.6, cv.y / 40.0) * 0.4
        body = np.clip(1 - d, 0, 1) * (1 - sstep(0.62, 1.0, y))
        cv.grain(np.clip(body * (0.5 + 1.0 * hr), 0, 1), 0.2 + 0.7 * body, 0.15 + 0.8 * body)
        for i in range(9):
            x = cx + rnd(-1, 1) * rnd(0.3, 1.0) * w * 0.13
            t = rnd(0.45, 0.97)
            cv.stroke([(x, h - 2), (cx + (x - cx) * 0.8, h * (1 - t * 0.55)), (cx + (x - cx) * 0.45, h * (1 - t))], [rnd(1.6, 3.4), rnd(1.0, 2.0), 0.15], 1, 1)
    for i in range((2, 3, 2)[k]):
        top = (cx + rnd(-0.34, 0.34) * w, h * rnd(0.03, 0.09))
        pts = jag((cx + rnd(-0.1, 0.1) * w, h - 3), top, 0.10, rnd, 6)
        bolt(cv, pts, (1.7, 1.7, 0.8)[k], (0.7, 0.7, 0.3)[k], rnd, (3, 5, 3)[k], 34, (3, 3, 2)[k], 1)
    for i in range((10, 16, 22)[k]):
        cv.dot(rnd(0.04, 0.96) * w, rnd(0.02, 0.95) * h, rnd(1.5, 3), rnd(2.5, 7), rnd(-0.3, 0.3), 0.95, rnd(0.6, 1))


def wave(cv):
    """the flying blade: a straight heavy cut, white right through, combed hair lines on both sides and lightning that runs out beyond
    its tips. It bends to no side: a bow would seem to fly off to where its back points"""
    w, h, mid = cv.w, cv.h, cv.h / 2
    u, v = cv.x / w * 2 - 1, cv.y - mid
    rnd = Rng(cv.seed)
    lens = np.clip(1 - np.abs(u) / 0.94, 0, 1) ** 0.5
    half = 8.0 * lens
    hr = value(cv.seed + 1, u * 3 + 9, v * 0.55 + 40) * 0.6 + value(cv.seed + 2, u * 8 + 30, v * 1.4 + 70) * 0.4
    soft = np.exp(-(np.maximum(0, np.abs(v) - half) / 10.0) ** 2) * lens
    cv.grain(soft * (0.45 + 0.9 * hr), 0.6, 0.15 + 0.5 * soft)
    cv.over(np.clip(half + 0.5 - np.abs(v), 0, 1), 1.0)
    for i in range(12):                                     # hair lines beside it, thinner further out
        y, a, ln = rnd(0.15, 0.36) * h * (1 if i % 2 else -1), rnd(0.08, 0.6), rnd(0.16, 0.34)
        cv.stroke([(a * w, mid + y), ((a + ln / 2) * w, mid + y * 0.96), ((a + ln) * w, mid + y * 0.92)], [0.15, 0.9, 0.15], 0.85, 0.9)
    for i in range(3):
        pts = braid(cv, rnd, 20, i, h * (0.14 + 0.03 * i), 0.05)
        bolt(cv, pts, 1.6 - 0.25 * i, 1.4 - 0.25 * i, rnd, 4, 28, 3.0, 1, tips=0.12)


def flare(cv):
    """the star at the hilt with its long level flare"""
    w, h = cv.w, cv.h
    cx, cy = w / 2, h / 2
    u, v = np.abs(cv.x - cx) / cx, np.abs(cv.y - cy)
    cv.over(np.clip(2.1 * (1 - u) ** 1.6 + 0.5 - v, 0, 1) * np.minimum(1, (1 - u) * 3), 1.0)
    cv.grain(np.exp(-(v / (h * 0.10)) ** 2) * np.clip(1 - u * 1.25, 0, 1) * 0.7, 0.36, 0.2)
    r = np.hypot(cv.x - cx, cv.y - cy) / cy
    cv.grain(np.exp(-(r / 0.5) ** 2) * 0.85, 0.45, 0.25)
    rnd = Rng(cv.seed)
    for th, ln in ((math.pi / 2, 0.96), (-math.pi / 2, 0.96), (0.6, 0.6), (0.6 + math.pi, 0.6), (-0.6, 0.55), (math.pi - 0.6, 0.55)):
        cv.stroke([(cx, cy), (cx + math.cos(th) * cy * ln, cy + math.sin(th) * cy * ln)], [2.6, 0.2], 1, 1)
    cv.over(1 - sstep(0.12, 0.24, r), 1.0)


def crackle(cv):
    """lightning along a blade (level)"""
    rnd = Rng(cv.seed)
    w, h = cv.w, cv.h
    for i in range(3):
        pts = jag((4, h / 2 + rnd(-6, 6)), (w - 5, h / 2 + rnd(-6, 6)), 0.075, rnd, 6)
        bolt(cv, pts, 1.35 - 0.3 * i, 0.6, rnd, 4, 24, 2.8, 1, tips=0.1)


def glint(cv):
    """one crackle of the super armour: a short hard bolt with side sparks, thick in the middle (a long thin thread looks like a stray hair)"""
    rnd = Rng(cv.seed)
    w, h = cv.w, cv.h
    pts = jag((w * rnd(0.36, 0.64), h - 4), (w * rnd(0.36, 0.64), 4), 0.21, rnd, 4)
    n, d = len(pts) - 1, 1 if rnd() < 0.5 else -1
    for i in (0.26, 0.62):                                  # one to each side, upwards or downwards: combed to one side they look like a fern
        x, y = pts[int(i * n)]
        d = -d
        q = jag((x, y), (x + d * rnd(0.2, 0.36) * w, y + rnd(-0.2, 0.2) * h), 0.16, rnd, 3)
        cv.stroke(q, [1.5 * (1 - k / (len(q) - 1)) + 0.2 for k in range(len(q))], 0.95, 0.9, 1.8, 0.26)
    cv.stroke(pts, [0.3 + 2.2 * math.sin(math.pi * i / n) ** 0.7 for i in range(n + 1)], 1.0, 1.0, 2.6, 0.3)


def dust(cv):
    """a low puff of ice-pale dust seen from the side"""
    w, h = cv.w, cv.h
    a = np.zeros((h, w))
    rnd = Rng(cv.seed)
    for i in range(30):
        t = rnd(-1, 1)
        x, y, rr = w / 2 + t * w * 0.40, h * (0.80 - 0.34 * rnd() * (1 - t * t)), h * rnd(0.10, 0.24) * (1 - 0.45 * abs(t))
        a = np.maximum(a, np.clip(1 - np.hypot(cv.x - x, (cv.y - y) * 1.15) / rr, 0, 1))
    n = value(cv.seed + 1, cv.x / 9.0, cv.y / 9.0)
    cv.grain(np.clip(a * 1.3, 0, 1) * (0.35 + 0.8 * n), 0.42 * np.clip(a * 1.6 + 0.3, 0, 1), 0.45 + 0.3 * n)


PAINT = {
    'arc_hot': lambda c: arc_hot(c), 'arc_brk': lambda c: arc_brk(c),
    'arc_head': lambda c: arc_head(c), 'arc_tail': lambda c: arc_tail(c),
    'arc_head_r': lambda c: arc_head(c, True), 'arc_tail_r': lambda c: arc_tail(c, True),
    'zap_0': lambda c: zap(c, 3, 2.6, 3.4, 3), 'zap_1': lambda c: zap(c, 3, 2.4, 3.4, 3), 'zap_2': lambda c: zap(c, 3, 2.0, 3.0, 3, 0.05),
    'zap_3': lambda c: zap(c, 2, 1.5, 2.6, 5, 0.065, 1.0, broken=9), 'zap_4': lambda c: zap(c, 2, 0.95, 2.0, 3, 0.08, 0.95, broken=6),
    'lance': lance, 'slit_0': lambda c: slit(c, 0), 'slit_1': lambda c: slit(c, 1), 'slit_2': lambda c: slit(c, 2), 'slit_3': lambda c: slit(c, 3),
    'star_0': lambda c: star(c, 0), 'star_1': lambda c: star(c, 1),
    'spray_0': lambda c: spray(c, 0), 'spray_1': lambda c: spray(c, 1),
    'burst_0': lambda c: burst(c, 0), 'burst_1': lambda c: burst(c, 1), 'burst_2': lambda c: burst(c, 2),
    'floor': floor_light, 'tend_0': lambda c: tendrils(c, 0), 'tend_1': lambda c: tendrils(c, 1), 'tend_2': lambda c: tendrils(c, 2),
    'flake_0': lambda c: flakes(c, 0), 'flake_1': lambda c: flakes(c, 1), 'shock': shock, 'ring': ring,
    'col_0': lambda c: column(c, 0), 'col_1': lambda c: column(c, 1), 'col_2': lambda c: column(c, 2),
    'wave_0': wave, 'wave_1': wave, 'flare': flare, 'crack_0': crackle, 'crack_1': crackle, 'glint_0': glint, 'glint_1': glint, 'dust': dust,
}


def paint(name, w, h, seed):
    """the picture `name` as an h x w x 4 array of bytes"""
    cv = Canvas(w, h, seed)
    PAINT[name](cv)
    return cv.rgba()
