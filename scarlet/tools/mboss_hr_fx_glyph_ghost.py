"""The glyph pictures of the two great ghost sequences, the grab and the double slash (tools/mboss_hr_fx_glyph.py finds this file by its name and
tells what CP0, RES and PICS mean; the presets that use them stand in tools/build_mboss_hr_fx.py).

ghburst  light bursting up from a spot on the ground (the spot lies at y -0.62 of the picture)      ghbolt  a thick bolt from the sky with arms along the ground
ghband   a broad band of silk threads        ghweb  a hollow ring of silk loops      ghdots  a cloud of grains drifting apart
ghcone   sparks driven out of a point        ghkick a ring of sparks round a kick    ghwind  two thin threads of wind
ghfire   a burst of fire and its smoke       ghspike  lightning standing up from the ground      ghring  a thin ring in flight      ghflame  a point of white fire
"""
import math

import numpy as np

import skill_fx_paint as SP

CP0 = 0xECE0
WHITE, PINK, VIOLET = (1.0, 0.985, 1.0), (1.0, 0.62, 0.90), (0.72, 0.52, 0.92)
HOT, GOLD, ORANGE = (1.0, 0.985, 0.86), (1.0, 0.80, 0.24), (0.96, 0.44, 0.10)


def _grid(n):
    g = (np.arange(n) + 0.5) / n * 2 - 1
    return np.meshgrid(g, -g)


def _near(x, y, strokes):
    """for every texel the least distance to the strokes [(xs, ys, half widths)], in half widths of the stroke (0 on its line, 1 at its edge)"""
    best = np.full(x.shape, 99.0)
    for px, py, w in strokes:
        px, py = np.asarray(px, float), np.asarray(py, float)
        w = np.maximum(np.broadcast_to(np.asarray(w, float), px.shape), 1e-4)
        ux, uy = np.diff(px), np.diff(py)
        dx, dy = x[..., None] - px[:-1], y[..., None] - py[:-1]
        k = np.clip((dx * ux + dy * uy) / np.maximum(ux * ux + uy * uy, 1e-9), 0, 1)
        best = np.minimum(best, (np.hypot(dx - k * ux, dy - k * uy) / (w[:-1] + k * np.diff(w))).min(-1))
    return best


def _core(u):
    return np.clip(1.15 * (1 - u), 0, 1)


def _needles(x, y, cx, cy, needles):
    """tapering needles of light round a point: [(angle deg, from, to, half width)]"""
    dx, dy = x - cx, y - cy
    r, th, best = np.hypot(dx, dy), np.degrees(np.arctan2(dy, dx)), np.zeros(x.shape)
    for a, r0, r1, w in needles:
        d = np.abs((th - a + 180) % 360 - 180)
        u = (r - r0) / (r1 - r0)
        half = np.maximum(w * np.clip(5 * u, 0, 1) * np.clip(1 - u, 0, 1) ** 0.75, 1e-4)
        v = 1.25 * (1 - r * np.sin(np.radians(np.minimum(d, 90))) / half)
        best = np.maximum(best, np.where((u > 0) & (u < 1) & (d < 60), np.clip(v, 0, 1), 0))
    return best


def _noise(seed, x, y, f, octaves=3):
    out, amp, total = np.zeros(x.shape), 1.0, 0.0
    for k in range(octaves):
        out += amp * SP.value(seed + k, x * f * 2 ** k + 40 + 7 * k, y * f * 2 ** k + 40 + 13 * k)
        total, amp = total + amp, amp * 0.55
    return out / total


def _jag(p, q, rough, R, depth=5):
    pts = [p, q]
    for _ in range(depth):
        out = [pts[0]]
        for a, b in zip(pts, pts[1:]):
            m = R(-1, 1) * rough
            out += [((a[0] + b[0]) / 2 - m * (b[1] - a[1]), (a[1] + b[1]) / 2 + m * (b[0] - a[0])), b]
        pts = out
    return np.array(pts).T


def burst(k):
    """0 a white heart with rays all the way up and out, 1 the heart torn open, the rays long and thin, 2 splinters"""
    def f(G, n):
        x, y = _grid(n)
        R, cy = SP.Rng(210 + k), -0.62
        rays = []
        for i in range((30, 34, 30)[k]):
            a = 90 + (i + R(-0.4, 0.4) - 15) * (7.4, 6.6, 7.4)[k]
            up = 0.55 + 0.45 * max(0.0, math.sin(math.radians(a)))
            rays.append((a, (0.02, 0.26, 0.55)[k] * R(0.7, 1.3), up * R(0.55, 1.62) * (0.92, 1.0, 1.0)[k] + (0, 0.05, 0.30)[k], R(0.020, 0.050) * (1.15, 0.72, 0.42)[k]))
        a = _needles(x, y, 0, cy, rays)
        d = np.hypot(x / 1.10, (y - cy) / np.where(y > cy, 0.95, 0.42))
        wob = _noise(300 + k, x, y, 4.2)
        if k:                                          # the heart torn open: a wreath round the spot
            heart = np.clip(1.6 * (1 - np.abs(d - (0, 0.33, 0.50)[k] * (0.8 + 0.4 * wob)) / (0, 0.17, 0.12)[k]), 0, 1) * SP.sstep((0, 0.30, 0.44)[k], (0, 0.52, 0.62)[k], _noise(320 + k, x, y, 5.5))
        else:
            heart = np.clip(1.9 * (1 - d / (0.50 * (0.75 + 0.6 * wob))), 0, 1)
        b = np.maximum(a, heart)
        return G._rgba(G._mix(PINK, WHITE, SP.sstep(0.25, 0.75, np.maximum(b, 1.3 - 1.6 * d))), b, SP.blue(600 + k, n, n))
    return f


def bolt(k):
    """a bolt of the sky as thick as an arm: 0 at its brightest, 1 another way, thinner, 2 a broken thread; its arms run out over the ground"""
    def f(G, n):
        x, y = _grid(n)
        R, foot = SP.Rng((431, 447, 458)[k]), -0.74
        px, py = _jag((R(0.02, 0.22), 1.02), (0, foot), 0.20, R, 5)
        w = (0.074, 0.046, 0.020)[k] * (0.72 + 0.5 * np.linspace(0, 1, len(px)))
        strokes = [(px, py, w)]
        for side, far, down in ((-1, 0.86, -0.13), (1, 0.78, -0.06), (-1, 0.42, -0.21), (1, 0.52, -0.20))[:(4, 3, 2)[k]]:
            qx, qy = _jag((0, foot), (side * far * R(0.85, 1.1), foot + down), 0.14, R, 5)
            strokes.append((qx, qy, (0.046, 0.028, 0.013)[k] * np.linspace(1, 0.12, len(qx))))
        for _ in range((4, 5, 2)[k]):                  # twigs in the air
            i = int(R(4, len(px) - 8))
            s, ln = R(0, 1) > 0.5 and 1 or -1, R(0.18, 0.46)
            tx, ty = _jag((px[i], py[i]), (px[i] + s * ln * 0.8, py[i] - ln), 0.18, R, 4)
            strokes.append((tx, ty, (0.024, 0.017, 0.010)[k] * np.linspace(1, 0.15, len(tx))))
        u = _near(x, y, strokes)
        a = _core(u)
        if k == 2:
            a = a * SP.sstep(0.30, 0.52, _noise(471, x, y, 4.0))
        flash = (0.95, 0.6, 0.0)[k] * np.clip(1 - np.hypot(x / 0.42, (y - foot) / 0.15), 0, 1) ** 0.6
        glow = (0.46, 0.34, 0.20)[k] * np.exp(-(u / (3.4, 4.0, 4.0)[k]) ** 2) * SP.sstep(foot - 0.02, foot + 0.16, y)      # (the ground would cut it)
        both = np.maximum(np.maximum(a, flash), glow)
        return G._rgba(G._mix(ORANGE, GOLD, SP.sstep(0.18, 0.40, both)) + (np.asarray(HOT) - GOLD) * SP.sstep(0.45, 0.95, np.maximum(a, flash))[..., None], both, SP.blue(470 + k, n, n))
    return f


def band(k):
    """threads side by side: one broad band that turns over twice on its way; 1 looser, 2 torn"""
    def f(G, n):
        x, y = _grid(n)
        t = np.linspace(0, 1, 54)
        cx, cy = -0.92 + 1.84 * t, 0.52 * np.sin(2 * math.pi * (0.92 * t + 0.06)) * (1 - 0.25 * t)
        turn = np.sin(2 * math.pi * (1.05 * t + 0.10 + 0.05 * k))
        tx, ty = np.gradient(cx), np.gradient(cy)
        ln = np.hypot(tx, ty)
        half = (0.32, 0.37, 0.40)[k] * np.sin(math.pi * np.clip(0.04 + 0.92 * t, 0, 1)) ** 0.7
        strokes, rim = [], []
        for i, s in enumerate(np.linspace(-1, 1, 11)):
            off = s * half * (0.25 + 0.75 * turn)
            q = (np.clip(cx - ty / ln * off, -0.97, 0.97), np.clip(cy + tx / ln * off, -0.97, 0.97))
            fat = (0.026, 0.020, 0.013)[k] * (2.0 if i in (0, 10) else 1.0) * np.sin(math.pi * np.clip(0.03 + 0.94 * t, 0, 1)) ** 0.5
            (rim if i in (0, 10) else strokes).append((*q, fat))
        a = np.maximum(_core(_near(x, y, rim)), (0.80, 0.70, 0.55)[k] * _core(_near(x, y, strokes)))
        cloth = _near(x, y, [(cx, cy, np.maximum(half * np.abs(0.25 + 0.75 * turn), 0.02))])
        veil = (0.55, 0.34, 0.0)[k] * np.clip(1.5 * (1 - cloth), 0, 1)
        if k:
            a = a * np.clip(1.35 - (0, 0.7, 1.3)[k] * SP.sstep(0.38, 0.72, _noise(500 + k, x, y, 4.5)), 0, 1)
        both = np.maximum(a, veil)
        return G._rgba(G._mix((0.93, 0.56, 0.90), WHITE, SP.sstep(0.35, 0.85, a)), both, SP.blue(510 + k, n, n))
    return f


def web(k):
    """a hollow ring of loose loops with grains in it; 1 flung apart"""
    def f(G, n):
        x, y = _grid(n)
        R, t = SP.Rng(530), np.linspace(0, 1, 60)
        strokes = []
        for _ in range(11):
            a0, span, r, w1, w2 = R(0, 2 * math.pi), R(2.2, 5.0), R(0.58, 0.82), R(0.05, 0.16), R(0, 6.28)
            a = a0 + span * t
            q = (r + w1 * (1, 1.6)[k] * np.sin(3 * a + w2)) * (1 - 0.10 * np.sin(2 * a + w2)) * (1, 0.90)[k]
            strokes.append((np.clip(q * np.cos(a), -0.97, 0.97), np.clip(q * np.sin(a), -0.97, 0.97), R(0.016, 0.034) * (1.0, 0.62)[k] * np.sin(math.pi * np.clip(0.04 + 0.92 * t, 0, 1)) ** 0.5))
        a = _core(_near(x, y, strokes))
        d = np.hypot(x, y)
        if k:
            a = a * np.clip(1.3 - 1.0 * SP.sstep(0.38, 0.70, _noise(531, x, y, 5)), 0, 1)
        m = 2
        q = (np.arange(n // m) + 0.5) / (n // m) * 2 - 1
        u, v = np.meshgrid(q, -q)
        dens = (0.12, 0.16)[k] * SP.sstep(0.95, 0.35, np.hypot(u, v)) * SP.sstep(0.35, 0.65, _noise(533, u, v, 3))
        grain = np.kron(np.where(SP.blue(534 + k, n // m, n // m) < dens, 0.9, 0.0), np.ones((m, m)))
        glow = (0.40, 0.18)[k] * np.exp(-((d - 0.70) / 0.17) ** 2)
        both = np.maximum(np.maximum(a, glow), grain)
        return G._rgba(G._mix((0.80, 0.58, 0.96), WHITE, SP.sstep(0.25, 0.75, a)), both, SP.blue(536 + k, n, n))
    return f


def dots(k):
    """a cloud of grains: 0 thick, 1 .. 2 drifting apart"""
    def f(G, n):
        m = 2
        x, y = _grid(n // m)
        d = np.hypot(x / 0.95, y / 0.80)
        puff = _noise(540, x * (1 - 0.12 * k), y * (1 - 0.12 * k), 2.6)
        dens = SP.sstep((0.36, 0.34, 0.34)[k], (0.62, 0.68, 0.80)[k], puff + (0.42, 0.24, 0.06)[k] * (1 - d)) * SP.sstep(1.0, (0.55, 0.60, 0.70)[k], d) * (0.95, 0.78, 0.55)[k]
        lit = np.where(SP.blue(541 + k, n // m, n // m) < dens, (0.96, 0.90, 0.80)[k], 0.0)
        shade = SP.sstep(0.30, 0.75, _noise(545, x, y, 7, 2))
        big = np.ones((m, m))
        return G._rgba(np.kron(G._mix((0.80, 0.62, 0.92), WHITE, shade), big[..., None]), np.kron(lit, big), SP.blue(547, n, n))
    return f


def cone(k):
    """gold sparks driven out of the middle to all sides, longer below; a haze of gold in the first picture"""
    def f(G, n):
        x, y = _grid(n)
        R = SP.Rng(560 + k)
        rs = []
        for _ in range((58, 62)[k]):
            a = R(0, 360)
            far = R(0.35, 1.0) * (1.0 + 0.12 * math.cos(math.radians(a + 90)))
            ln = R(0.16, 0.42) * (1.0, 0.72)[k]
            r0 = max(0.10, far - ln) * (1.0, 1.12)[k]
            rs.append((a, r0, r0 + ln, R(0.010, 0.021) * (1.0, 0.8)[k]))
        a = _needles(x, y, 0, 0, rs)
        d = np.hypot(x, y)
        haze = (0.62, 0.22)[k] * np.clip(1.25 * (1 - d / 0.80), 0, 1) * SP.sstep(0.25, 0.65, _noise(565 + k, x, y, 4))
        both = np.maximum(a, haze)
        return G._rgba(G._mix(ORANGE, GOLD, SP.sstep(0.10, 0.45, both)) + (np.asarray(HOT) - GOLD) * SP.sstep(0.5, 0.95, a)[..., None], both, SP.blue(567 + k, n, n))
    return f


def kick(k):
    """a ring of fire torn off a turning heel, seen from a little above: 0 whole and hot, 1 open, 2 sparks flying on along it"""
    def f(G, n):
        x, y = _grid(n)
        c, s = math.cos(0.26), math.sin(0.26)
        u, v = (x * c + y * s) / (0.70, 0.80, 0.88)[k], (y * c - x * s) / (0.27, 0.31, 0.34)[k]
        r, th = np.hypot(u, v), np.arctan2(v, u)
        lick = _noise(580, th * 3.2 + 9, r * 2.4 - 1.3 * k, 1.4)
        edge = np.where(r > 1, (0.34, 0.30, 0.24)[k], (0.16, 0.12, 0.08)[k]) * (0.45 + 1.1 * lick)
        ring = np.clip(1.4 * (1 - np.abs(r - 1) / edge), 0, 1)
        if k:
            ring *= SP.sstep((0, 0.36, 0.56)[k], (0, 0.56, 0.70)[k], _noise(583, np.cos(th) * 1.4, np.sin(th) * 1.4 + 0.4 * k, 2.4))
        R, t = SP.Rng(585 + k), np.linspace(0, 1, 5)
        sp = []
        for _ in range((26, 34, 40)[k]):
            a0, q, ln = R(0, 2 * math.pi), R(1.0, 1.16 + 0.1 * k), R(0.10, 0.30)
            a = a0 + ln * t
            rr = q + (0.10 + 0.10 * k) * t
            px, py = rr * np.cos(a) * (0.70, 0.80, 0.86)[k], rr * np.sin(a) * (0.27, 0.31, 0.40)[k]
            sp.append((px * c - py * s, px * s + py * c, R(0.007, 0.015) * np.linspace(0.3, 1, 5)))
        a = np.maximum(ring, _core(_near(x, y, sp)))
        return G._rgba(G._mix(ORANGE, GOLD, SP.sstep(0.15, 0.55, a)) + (np.asarray(HOT) - GOLD) * SP.sstep(0.6, 0.98, a)[..., None], a, SP.blue(588 + k, n, n))
    return f


def wind(k):
    """two long threads that wind round a rising body, 1 further round"""
    def f(G, n):
        x, y = _grid(n)
        t = np.linspace(0, 1, 60)
        strokes = []
        for i, (r, ph) in enumerate(((0.66, 0.0), (0.50, 2.5))):
            a = 2 * math.pi * (0.80 * t + 0.16 * k) + ph
            strokes.append(((r + 0.12 * t) * np.sin(a), -0.94 + 1.84 * t, (0.040, 0.027)[i] * np.sin(math.pi * np.clip(0.03 + 0.94 * t, 0, 1)) ** 0.6 * (0.62 + 0.38 * np.cos(a))))
        u = _near(x, y, strokes)
        return G._rgba(G._mix((0.84, 0.76, 0.96), WHITE, SP.sstep(0.2, 0.7, _core(u))), np.maximum(_core(u), 0.24 * np.exp(-(u / 3) ** 2)), SP.blue(600 + k, n, n))
    return f


def fire(k):
    """0 a white-gold ball with billows, 1 .. 2 it swells and darkens from outside, 3 smoke"""
    def f(G, n):
        x, y = _grid(n)
        rise = 0.05 * k
        d = np.hypot(x / 0.98, (y - rise + 0.06) / 0.90)
        big, fine = _noise(620, x, y - 0.18 * k, 2.3), _noise(624, x, y - 0.26 * k, 6.5, 2)
        rim = (0.62, 0.78, 0.88, 0.94)[k] * (0.62 + 0.72 * big)
        body = np.clip((3.2, 2.6, 2.0, 1.5)[k] * (1 - d / rim), 0, 1)
        if k > 1:
            body *= SP.sstep((0.30, 0.42)[k - 2], (0.52, 0.66)[k - 2], 0.5 * big + 0.5 * fine)
        heat = (1.30, 0.98, 0.62, 0.24)[k] * (1 - 0.62 * d) + 0.55 * (fine - 0.5) + 0.35 * (big - 0.5)
        col = np.zeros(x.shape + (3,)) + (0.20, 0.05, 0.07)
        for lo, hi, c in ((0.10, 0.34, (0.62, 0.10, 0.05)), (0.30, 0.56, (0.98, 0.42, 0.08)), (0.52, 0.78, (1.0, 0.78, 0.26)), (0.78, 1.05, (1.0, 0.98, 0.86))):
            col = col + (np.asarray(c) - col) * SP.sstep(lo, hi, heat)[..., None]
        a = body * (0.97, 0.94, 0.80, 0.55)[k]
        return G._rgba(col, a, SP.blue(628 + k, n, n))
    return f


def spike(k):
    """lightning that stands up from a point of the ground (y -0.9), forked; 1 thinner and broken"""
    def f(G, n):
        x, y = _grid(n)
        R = SP.Rng((652, 660)[k])
        px, py = _jag((0, -0.94), (R(-0.12, 0.12), 0.92), 0.20, R, 5)
        strokes = [(px, py, (0.052, 0.030)[k] * np.linspace(1, 0.10, len(px)) ** 0.8)]
        for _ in range(5):
            i = int(R(3, 20))
            s, ln = (1 if R(0, 1) > 0.5 else -1), R(0.30, 0.62)
            qx, qy = _jag((px[i], py[i]), (px[i] + s * ln * 0.75, py[i] + ln), 0.20, R, 4)
            strokes.append((qx, qy, (0.026, 0.016)[k] * np.linspace(1, 0.10, len(qx))))
        u = _near(x, y, strokes)
        a = _core(u)
        if k:
            a = a * SP.sstep(0.26, 0.46, _noise(661, x, y, 4))
        both = np.maximum(a, (0.42, 0.24)[k] * np.exp(-(u / 3.2) ** 2))
        return G._rgba(G._mix((0.66, 0.26, 0.98), (1.0, 0.93, 1.0), SP.sstep(0.35, 0.90, a)), both, SP.blue(664 + k, n, n))
    return f


def ring(k):
    """a thin ring in flight: two lines close together, brighter on one side; 1 broken"""
    def f(G, n):
        x, y = _grid(n)
        r, th = np.hypot(x, y), np.arctan2(y, x)
        lead = 0.62 + 0.38 * np.cos(th - 0.9)
        a = np.zeros(x.shape)
        for r0, w, b in ((0.86, 0.060, 1.0), (0.74, 0.030, 0.85)):
            a = np.maximum(a, b * np.clip(1.25 * (1 - np.abs(r - r0 - 0.012 * np.sin(5 * th + 9 * r0)) / (w * lead)), 0, 1))
        glow = 0.30 * np.exp(-((r - 0.82) / 0.15) ** 2)
        if k:
            gap = SP.sstep(0.34, 0.54, _noise(680, np.cos(th) * 1.5, np.sin(th) * 1.5, 2.2))
            a, glow = a * gap, glow * gap * 0.6
        return G._rgba(G._mix((0.98, 0.48, 0.86), WHITE, SP.sstep(0.30, 0.85, a)), np.maximum(a, glow), SP.blue(682 + k, n, n))
    return f


def flame(G, n):
    """a point of white fire: a round heart, tongues up and to the sides, a violet hem"""
    x, y = _grid(n)
    d = np.hypot(x, y * (1.0 - 0.22 * np.sign(y)) + 0.16)
    th = np.arctan2(y + 0.16, x)
    tongue = 0.46 + 0.40 * _noise(700, th * 2.6 + 6, d * 1.6, 1.7) + 0.20 * np.clip(np.sin(th), 0, 1)
    a = np.clip(2.6 * (1 - d / tongue), 0, 1)
    rays = _needles(x, y, 0, -0.16, [(90, 0.1, 1.05, 0.05), (18, 0.1, 0.92, 0.035), (162, 0.1, 0.92, 0.035), (236, 0.1, 0.62, 0.03), (304, 0.1, 0.62, 0.03)])
    b = np.maximum(a, rays)
    return G._rgba(G._mix((0.86, 0.50, 0.98), WHITE, SP.sstep(0.30, 0.80, b)), b, SP.blue(705, n, n))


PICS = {**{f'ghburst_{k}': burst(k) for k in range(3)}, **{f'ghbolt_{k}': bolt(k) for k in range(3)}, **{f'ghband_{k}': band(k) for k in range(3)},
        **{f'ghweb_{k}': web(k) for k in range(2)}, **{f'ghdots_{k}': dots(k) for k in range(3)}, **{f'ghcone_{k}': cone(k) for k in range(2)},
        **{f'ghkick_{k}': kick(k) for k in range(3)}, **{f'ghwind_{k}': wind(k) for k in range(2)}, **{f'ghfire_{k}': fire(k) for k in range(4)},
        **{f'ghspike_{k}': spike(k) for k in range(2)}, **{f'ghring_{k}': ring(k) for k in range(2)}, 'ghflame': flame}
RES = {p: 256 for p in PICS if p != 'ghflame'}
