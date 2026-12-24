"""The pictures of the golden burst (a9), the golden plunge (a10) and the blue dash (blue): glyph cards of the kit (tools/mboss_hr_fx_glyph.py finds
this file by itself). Lying pictures (disc, ring, nova, spray, petals, wisp) are seen from above, their top edge ahead of her; the others stand.

A soft edge is grain (G._rgba): fewer and fewer texels, never a smooth veil. All of it is light: white where it is hottest, pink and magenta where it thins."""
import math

import numpy as np

import skill_fx_paint as SP

CP0 = 0xEC80
WHITE, PALE, PINK, HOT, MAG, DEEP = (1.0, 0.985, 1.0), (0.995, 0.905, 0.965), (0.985, 0.745, 0.905), (0.960, 0.560, 0.880), (0.850, 0.350, 0.800), (0.560, 0.150, 0.560)
BLUE, RED = (0.42, 0.70, 1.0), (1.0, 0.40, 0.47)


def _grid(n):
    g = (np.arange(n) + 0.5) / n * 2 - 1
    x, y = np.meshgrid(g, -g)
    return x, y, np.hypot(x, y), np.arctan2(y, x)


def _turn(th):
    """the angle as 0 .. 1"""
    return np.mod(th / (2 * math.pi), 1.0)


def _grass(seed, d, th, wind=2.2, fine=1.0):
    """blades of light combed round the middle (a spiral): 0 .. 1; closes on itself"""
    u = _turn(th + wind * np.log(np.maximum(d, 0.03)))
    return 0.6 * SP.value(seed, u * 46, d * 13 * fine, 46) + 0.4 * SP.value(seed + 1, u * 110, d * 26 * fine, 110)


def _over(rgb, a, col, k):
    """light of colour col and strength k laid over the picture (rgb, a)"""
    k = np.clip(k, 0, 1)
    b = a + k * (1 - a)
    q = np.where(b > 0, k / np.maximum(b, 1e-6), 0)[..., None]
    return rgb * (1 - q) + np.asarray(col) * q, b


def _line(d, r, w):
    """a line round the middle at the radius r, w thick (soft over half a texel): 0 .. 1"""
    return np.clip(1.35 * (1 - np.abs(d - r) / np.maximum(w, 1e-5)), 0, 1)


def disc(k):
    """the ground bursts: a whole sheet of white pink; then it opens from the middle, along a spiral; then a torn arm of it is left"""
    def f(G, n):
        x, y, d, th = _grid(n)
        noise, seed = SP.blue(700 + k, n, n), 710
        g = _grass(seed, d, th)
        rim = 0.945 + 0.012 * SP.value(seed + 5, _turn(th) * 40, d * 0, 40)
        body = 1 - SP.sstep(rim - 0.015, rim + 0.01, d)
        torn = 0.30 * (g - 0.5) + 0.12 * (SP.value(seed + 7, x * 9 + 30, y * 9 + 30) - 0.5)
        ins = np.ones(d.shape)
        if k:                                              # an arm of the spiral: it starts as a point near the middle and fills the turn towards the rim
            t = _turn(th + (0.0, 1.55, 1.10)[k] * np.log(np.maximum(d, 0.02)) - (0, 0.4, 2.1)[k])
            thr = np.interp(d, *(((0, 1), (0, 0)), ((0.10, 0.26, 0.48, 0.70, 0.90), (1.05, 0.72, 0.34, 0.10, -0.10)),
                                 ((0.24, 0.45, 0.66, 0.86, 0.97), (1.05, 0.86, 0.62, 0.42, 0.36)))[k])
            ins = SP.sstep(thr - 0.03, thr + (0, 0.10, 0.16)[k], t + torn * np.clip(d * 1.6, 0.3, 1)) * SP.sstep(1.0, 0.93, t)
        hot = np.clip(1.15 - d * 0.75, 0, 1) if k == 0 else np.clip(1.15 - 1.5 * (1 - ins), 0, 1) * 0.9
        rgb = G._mix(G._mix(HOT, PALE, SP.sstep((0.20, 0.20, 0.28)[k], (0.58, 0.56, 0.68)[k], g)), WHITE, np.clip(hot * ((0.05 + 1.35 * SP.sstep(0.22, 0.66, g)) if k == 0 else (0.45 + 0.75 * g)), 0, 1) * (1.0, 0.95, 0.8)[k])
        a = body * ins * np.clip((1.06, 1.0, 0.94)[k] - (0.10, 0.20, 0.38)[k] * (1 - g), 0, 1)
        lit = 1.0 if k < 2 else SP.sstep(0.12, 0.42, np.maximum(ins, 0.5 + 0.5 * np.cos(th - 0.4)))
        rgb, a = _over(rgb, a, WHITE, _line(d, rim - 0.012, 0.024) * lit)
        rgb, a = _over(rgb, a, PINK, (d > rim) * (0.55, 0.40, 0.25)[k] * np.clip(1 - (d - rim) / 0.055, 0, 1) * (g > 0.45))
        if k:                                              # threads left lying in the hole
            rgb, a = _over(rgb, a, HOT, (g > (0, 0.74, 0.78)[k]) * SP.sstep(0.10, 0.30, d) * body * 0.62)
        return G._rgba(rgb, np.where(d > 0.998, 0, a), noise)
    return f


def ring(k):
    """a ring of light: broad with fine threads inside; thin with a blue outer and a red inner edge; a bundle of threads; the last of them"""
    def f(G, n):
        x, y, d, th = _grid(n)
        noise, seed, t = SP.blue(730 + k, n, n), 740, _turn(th)
        px = 2.0 / n
        g = _grass(seed, d, th, 0.35, 1.6)
        rgb, a = np.zeros(d.shape + (3,)) + np.asarray(HOT), np.zeros(d.shape)
        front = 0.5 + 0.5 * np.cos(th + 1.9)               # the side on which the band is broad
        blue, red = 0.45 + 0.55 * np.cos(th - 0.6), 0.45 + 0.55 * np.cos(th + 2.4)      # the colours part at its edges, blue outside, red inside: not everywhere the same
        if k == 0:
            r0 = 0.935
            w = 0.030 + 0.105 * front ** 1.6               # half of the white band
            ins = np.clip((r0 - d) / np.maximum(2.6 * w, 0.10), 0, 1)
            fill = np.where((d < r0) & (d > 0.42), np.clip(1 - ins, 0, 1) ** 1.3 * (0.40 + 0.75 * g), 0) * (0.35 + 0.65 * front)
            rgb, a = _over(rgb, a, HOT, fill * 0.95)
            for j, r in enumerate((0.60, 0.68, 0.755, 0.80)):       # the threads of what it has swept
                rgb, a = _over(rgb, a, PINK if j % 2 else HOT, _line(d + 0.012 * np.sin(th * 2 + j), r, 1.1 * px) * (0.75 - 0.10 * j) * SP.sstep(0.25, 0.6, SP.value(seed + 11 + j, t * 9, 0 * d, 9)))
            rgb, a = _over(rgb, a, MAG, _line(d, r0 + 0.030, 0.030) * 0.55 * (g > 0.35))
            band = np.clip(1.5 * (1 - np.abs(d - (r0 - w)) / (w + px)), 0, 1)
            rgb, a = _over(rgb, a, PALE, band)
            rgb, a = _over(rgb, a, WHITE, np.clip(1.6 * (1 - np.abs(d - (r0 - w)) / (0.62 * w + px)), 0, 1))
            rgb, a = _over(rgb, a, BLUE, _line(d, r0 + 0.006, 2.4 * px) * np.clip(0.35 + blue, 0, 1))
            rgb, a = _over(rgb, a, RED, _line(d, r0 - 2 * w - 0.004, 2.0 * px) * np.clip(red, 0, 0.85) * (front < 0.80))
        elif k == 1:
            r0 = 0.950
            w = (1.0 + 1.5 * front) * px
            for j, r in enumerate((0.885, 0.910)):
                rgb, a = _over(rgb, a, HOT, _line(d, r - 0.02 * front * j, 0.9 * px) * 0.62 * SP.sstep(0.30, 0.6, SP.value(seed + 21 + j, t * 13, 0 * d, 13)))
            rgb, a = _over(rgb, a, HOT, _line(d, r0, w + 3.2 * px) * 0.50)
            rgb, a = _over(rgb, a, RED, _line(d, r0 - w - 1.1 * px, 1.5 * px) * np.clip(0.10 + red, 0.0, 0.90))
            rgb, a = _over(rgb, a, BLUE, _line(d, r0 + w + 1.1 * px, 1.5 * px) * np.clip(0.10 + blue, 0.0, 0.90))
            rgb, a = _over(rgb, a, WHITE, np.clip(1.5 * (1 - np.abs(d - r0) / (w + 0.4 * px)), 0, 1))
        else:                                              # a bundle of threads that cross each other; then fewer of them, with gaps
            for j, (dr, col) in enumerate(((0.0, PALE), (-0.011, PINK), (0.013, HOT), (-0.027, HOT))[:(4, 3)[k - 2]]):
                on = SP.sstep((0.20, 0.40)[k - 2], (0.34, 0.52)[k - 2], SP.value(seed + 31 + 7 * k + j, t * 17, 0 * d, 17))
                rgb, a = _over(rgb, a, col, _line(d, 0.955 + dr + 0.006 * np.sin(th * (3 + j) + 1.7 * j), (1.0, 0.85)[k - 2] * px) * on * (0.95, 0.80)[k - 2])
        return G._rgba(rgb, np.where(d > 0.998, 0, a), noise)
    return f


def nova(k):
    """the plunge strikes the ground: a white middle, the grass combed outwards by light, needles flung out of it; they fly on and the middle dies first"""
    def f(G, n):
        x, y, d, th = _grid(n)
        noise, R = SP.blue(760 + k, n, n), SP.Rng(761)
        rgb, a = np.zeros(d.shape + (3,)) + np.asarray(PINK), np.zeros(d.shape)
        u = _turn(th)
        comb = 0.55 * SP.value(764, u * 38, d * 3.2, 38) + 0.45 * SP.value(765, u * 120, d * 5.5, 120)       # rays of combed grass, each with its own reach
        reach = (0.50, 0.80, 0.97)[k] * (0.62 + 0.55 * SP.value(766, u * 52, d * 0, 52))
        rise = SP.sstep((-1, -1, 0.10)[k], (0, 0, 0.62)[k], d)
        sheet = np.clip(1.6 * (1 - d / reach), 0, 1) * (0.25 + 1.05 * comb) * (1.25, 1.10, 0.72)[k] * rise
        rgb, a = _over(rgb, a, HOT, np.where(comb > (0.0, 0.12, 0.38)[k], sheet, 0))
        rgb, a = _over(rgb, a, PALE, sheet * SP.sstep((0.36, 0.46, 0.58)[k], (0.62, 0.74, 0.85)[k], comb))
        for i in range(84):
            ang = 2 * math.pi * (i + R(-0.45, 0.45)) / 84
            r0, ln, w, hot = R(0.06, 0.42), R(0.14, 0.42), R(0.0055, 0.0135), R()
            r0, ln = r0 * (0.55, 1.15, 1.35)[k] + (0.0, 0.14, 0.36)[k], ln * (1.1, 1.0, 0.50)[k]
            r1 = min(0.99, r0 + ln)
            if r0 >= 0.95:
                continue
            c, q0 = math.cos(ang), math.sin(ang)
            v, q = np.abs(-x * q0 + y * c), (x * c + y * q0 - r0) / max(r1 - r0, 1e-3)
            wide = w * np.clip(q, 0, 1) ** 0.6 * np.clip((1 - q) * 5, 0, 1) + 0.6 / n      # a needle: thin at the middle, thickest near its head
            nd = np.where((q > 0) & (q < 1), np.clip(1.5 * (1 - v / wide), 0, 1), 0) * (1.0, 0.98, 0.9)[k]
            rgb, a = _over(rgb, a, WHITE if hot > 0.35 else HOT, nd)
        core = np.clip(1.45 * (1 - d / (0.34, 0.24, 0.001)[k] * (1.25 - 0.55 * comb)), 0, 1)
        rgb, a = _over(rgb, a, WHITE, core)
        return G._rgba(rgb, np.where(d > 0.998, 0, a), noise)
    return f


def veil(k, side=1):
    """a curtain of light that is thrown up: folds, a hot lower hem, torn and clear towards the top; it leans outwards (side 1: to the left)"""
    def f(G, n):
        x, y, _d, _th = _grid(n)
        x = x * -side
        noise, seed = SP.blue(780 + k, n, n), 781
        h = (y + 1) / 2                                    # 0 the ground .. 1 the top
        sway = 0.16 * np.sin(2.6 * h + 0.7 * k) + 0.05 * np.sin(7 * h + 1.3)
        u = x - sway + 0.12
        w = 0.62 - 0.24 * h + 0.07 * np.sin(5.5 * h + 0.5) + 0.05 * k
        fold = 0.5 + 0.5 * np.sin(9.5 * u / w + 2.2 * np.sin(3.1 * h + k) + 1.0)
        fine = 0.55 * SP.value(seed, u * 13 + 40, h * 3.2 + 20 - 0.8 * k) + 0.45 * SP.value(seed + 1, u * 34 + 40, h * 5 + 20 - 1.2 * k)
        top = (0.95, 0.98)[k] * (0.72 + 0.28 * SP.value(seed + 2, u * 5 + 30, 0 * h + k))
        hem = 0.03 + 0.10 * SP.value(seed + 3, u * 9 + 30, 0 * h + 2 * k)      # (torn at the ground: no straight edge)
        body = np.clip((1 - np.abs(u) / w) * 6, 0, 1) * (1 - SP.sstep(top - 0.42, top, h)) * SP.sstep(hem - 0.03, hem + 0.09, h)
        a = body * (0.30 + 0.45 * fold + 0.45 * fine) * (0.98 - 0.45 * h) * (1.05, 0.62)[k]
        if k:
            a = a * SP.sstep(0.26, 0.55, fine + 0.18)
        rgb = G._mix(G._mix(MAG, HOT, fold), PALE, np.clip(SP.sstep(0.62, 0.95, 0.6 * fold + 0.5 * fine) + 0.8 * np.clip(1 - np.abs(h - 0.14) * 7, 0, 1), 0, 1))
        edge = _line(np.abs(u), w - 0.012, 0.016) * (1 - SP.sstep(top - 0.45, top - 0.1, h)) * SP.sstep(0.06, 0.18, h) * (0.85, 0.5)[k]
        rgb, a = _over(rgb, a, PALE, edge)
        return G._rgba(rgb, a, noise)
    return f


def spray(k):
    """grains of light on their way out (a card that grows carries them): short strokes with a hot head; later single grains"""
    def f(G, n):
        x, y, d, th = _grid(n)
        noise, R = SP.blue(800 + k, n, n), SP.Rng(801 + k)
        rgb, a = np.zeros(d.shape + (3,)) + np.asarray(PINK), np.zeros(d.shape)
        for i in range((96, 72)[k]):
            ang, r = R(0, 2 * math.pi), math.sqrt(R(0.04, 0.94))
            ln, w = R(0.03, 0.10) * (1.0, 0.35)[k], R(0.008, 0.019)
            c, s = math.cos(ang), math.sin(ang)
            q, v = (x * c + y * s - r) / ln, np.abs(-x * s + y * c)
            m = np.where((q > -1) & (q < 0.35), np.clip(1.6 * (1 - v / (w * np.clip(1 + q, 0.15, 1))), 0, 1), 0)
            rgb, a = _over(rgb, a, (WHITE, PALE, HOT, PINK)[int(R(0, 3.99))], m)
        return G._rgba(rgb, np.where(d > 0.998, 0, a), noise)
    return f


def petals(G, n):
    """petals and sparks strewn over a disc"""
    x, y, d, th = _grid(n)
    noise, R = SP.blue(820, n, n), SP.Rng(823)
    rgb, a = np.zeros(d.shape + (3,)) + np.asarray(PINK), np.zeros(d.shape)
    for i in range(46):
        ang, r, rot, z = R(0, 2 * math.pi), 0.10 + 0.84 * math.sqrt(R(0.0, 1.0)), R(0, math.pi), R(0.018, 0.032)
        cx, cy = r * math.cos(ang), r * math.sin(ang)
        u, v = (x - cx) * math.cos(rot) + (y - cy) * math.sin(rot), -(x - cx) * math.sin(rot) + (y - cy) * math.cos(rot)
        if i % 3:
            leaf = (np.hypot(u / z, v / (0.52 * z)) < 1) * 1.0
            rgb, a = _over(rgb, a, ((0.98, 0.72, 0.86), (0.93, 0.52, 0.74), (1.0, 0.86, 0.94))[i % 5 % 3], leaf)
            rgb, a = _over(rgb, a, WHITE, leaf * (v > 0.12 * z) * 0.45)
        else:
            rgb, a = _over(rgb, a, WHITE, np.clip(1.6 * (1 - np.hypot(u, v) / 0.0095), 0, 1))
    return G._rgba(rgb, np.where(d > 0.998, 0, a), noise)


def bands(k):
    """she falls: a silken band of many threads drawn down from the sky, close together at its lower end (her blade), spread and torn above"""
    def f(G, n):
        x, y, _d, _th = _grid(n)
        noise = SP.blue(840 + k, n, n)
        h = (y + 1) / 2                                    # 0 her .. 1 the sky
        rgb, a = np.zeros(x.shape + (3,)) + np.asarray(HOT), np.zeros(x.shape)
        mid = 0.30 * np.sin(2.5 * h + 0.2) * h ** 1.2 - 0.10 * h
        wide = 0.10 + 0.50 * h ** 0.8 * (1 - 0.35 * h)
        u = (x - mid) / wide                               # -1 .. 1 across the band
        twist = 0.55 + 0.45 * np.sin(5.2 * h + 2.4 * u + 0.6)
        cloth = np.where(np.abs(u) < 1, (1 - np.abs(u) ** 6) * (0.30 + 0.55 * twist), 0) * (1 - SP.sstep(0.55 + 0.38 * SP.value(846, u * 3.5 + 20, 0 * h), 0.99, h)) * SP.sstep(0.0, 0.03, h)
        comb = 0.5 * SP.value(847, u * 9 + 40, h * 2.6 + 9) + 0.5 * SP.value(848, u * 24 + 40, h * 4 + 9)
        rgb, a = _over(rgb, a, MAG, cloth * (0.55 + 0.7 * comb) * (1.0, 0.0)[k])
        rgb, a = _over(rgb, a, HOT, cloth * SP.sstep(0.45, 0.75, comb) * (0.95, 0.42)[k])
        R = SP.Rng(843)
        for i in range(11):
            u0, ph, w, top, low, hot = -0.96 + 1.92 * i / 10, R(0, 6.28), R(0.010, 0.026) * (1.0, 0.72)[k], R(0.72, 0.99), R(0.0, 0.05) + k * R(0.08, 0.36), R()
            cx = mid + wide * (u0 + 0.16 * np.sin(4.6 * h + ph) * h)
            ww = w * (0.55 + 0.45 * np.sin(6 * h + ph)) * np.clip((top - h) * 6, 0, 1) * np.clip((h - low) * 30 + 0.2, 0, 1)
            m = np.where(ww > 1e-3, np.clip(1.4 * (1 - np.abs(x - cx) / np.maximum(ww + 0.4 / n, 1e-4)), 0, 1), 0)
            rgb, a = _over(rgb, a, WHITE if hot > 0.5 else PALE if hot > 0.25 else HOT, m * (1.0, 0.8)[k])
        return G._rgba(rgb, a, noise)
    return f


def wisp(k):
    """what is left lying on the ground: threads of light like thin smoke that wind outwards, two or three twisted into one another"""
    def f(G, n):
        x, y, d, _th = _grid(n)
        noise, R = SP.blue(860 + k, n, n), SP.Rng(874)
        way = []
        for i in range(7):
            a0, r0, r1, bend, ph = 2 * math.pi * (i + R(-0.22, 0.22)) / 7, R(0.20, 0.46), R(0.72, 0.93), R(0.7, 1.5), R(0, 6.28)
            way += [(a0 + R(-0.04, 0.04), r0 + R(-0.02, 0.05), r1 + R(-0.12, 0.04), bend * R(0.85, 1.12), ph + 2.1 * j, (1.0, 0.62, 0.45)[j] * R(0.8, 1.1)) for j in range(2 + i % 2)]

        def at(i, t):
            a0, r0, r1, bend, ph, _w = way[i]
            ang = a0 + bend * t ** 1.2 + 0.05 * np.sin(8.5 * t + ph)
            r = r0 + (r1 - r0) * t ** 0.9 + 0.040 * np.sin(6.5 * t + ph) * np.sin(np.pi * np.clip(t * 1.1, 0, 1)) - 0.10 * np.clip(t - 0.7, 0, 1)
            return r * np.cos(ang), r * np.sin(ang)
        lines = G._curves(at, len(way), lambda i, t: (0.028, 0.016)[k] * way[i][5] * (0.15 + 0.85 * np.sin(np.pi * np.clip(0.02 + 0.94 * t, 0, 1)) * (0.75 + 0.25 * np.sin(9 * t + i))), x, y, 64)
        if k:
            lines = lines * SP.sstep(0.28, 0.50, SP.value(866, x * 6 + 30, y * 6 + 30))
        return G._rgba(G._mix(MAG, PALE, SP.sstep(0.45, 0.95, lines)), np.where(d > 0.998, 0, lines) * (0.95, 0.75)[k], noise)
    return f


def star(G, n):
    """the star at the hilt of her raised blade: four long thin rays, no ring"""
    x, y, d, th = _grid(n)
    noise = SP.blue(880, n, n)

    def ray(u, v, ln, w):
        q = np.clip(1 - np.abs(u) / ln, 0, 1)
        return np.where(q > 0, np.clip(1.4 * (1 - np.abs(v) / np.maximum(w * q ** 1.6, 0.35 / n)), 0, 1), 0) * np.clip(q * 3, 0, 1)
    wide = np.maximum(ray(x, y, 0.95, 0.075), ray(y, x, 0.95, 0.075))
    thin = np.maximum(ray(x, y, 0.98, 0.036), ray(y, x, 0.98, 0.036))
    q = math.sqrt(0.5)
    small = np.maximum(ray((x + y) * q, (x - y) * q, 0.36, 0.05), ray((x - y) * q, (x + y) * q, 0.36, 0.05))
    rgb, a = np.zeros(d.shape + (3,)) + np.asarray(HOT), np.zeros(d.shape)
    rgb, a = _over(rgb, a, MAG, 0.55 * np.clip(1 - d / 0.42, 0, 1) ** 1.2)
    rgb, a = _over(rgb, a, HOT, np.maximum(wide, small) * 0.95)
    rgb, a = _over(rgb, a, WHITE, np.maximum(thin, np.clip(1.7 * (1 - d / 0.15), 0, 1)))
    return G._rgba(rgb, a, noise)


def streak(k, back=False):
    """the blue dash: a tongue of light behind her, its head at the right edge (back: at the left), combed along its way; then only threads"""
    def f(G, n):
        x, y, _d, _th = _grid(n)
        noise = SP.blue(890 + k, n, n)
        q = (x + 1) / 2                                    # 0 the tail .. 1 the head
        comb = 0.55 * SP.value(891, q * 5 + 10, y * 15 + 30) + 0.45 * SP.value(892, q * 9 + 10, y * 38 + 30)
        w = 0.80 * np.clip(q, 0, 1) ** 0.55 * np.clip((1 - q) * 9, 0, 1) ** 0.5
        lick = 0.16 * np.sin(q * 9 + 5 * y) * (1 - q)
        m = np.clip(1.25 * (1 - np.abs(y + lick) / np.maximum(w, 1e-4)), 0, 1) * (w > 0.004)
        deep, sky, ice = (0.10, 0.34, 0.86), (0.30, 0.68, 1.0), (0.90, 0.97, 1.0)
        a = m ** (0.8, 1.0)[k] * (0.45 + 0.85 * comb) * (0.35 + 0.65 * q) * (1.1, 0.75)[k]
        if k:
            a = a * SP.sstep(0.40, 0.62, comb)
        heat = np.clip(m * (0.35 + 0.8 * q) + 0.7 * (comb - 0.5), 0, 1)
        rgb = G._mix(G._mix(deep, sky, SP.sstep(0.15, 0.55, heat)), ice, SP.sstep(0.55, 0.95, heat))
        rgb, a = _over(rgb, a, ice, np.clip(1.4 * (1 - np.abs(y + 0.3 * lick) / np.maximum(0.13 * w, 1e-4)), 0, 1) * (w > 0.02) * (1.0, 0.7)[k] * SP.sstep(0.05, 0.45, q))
        return G._rgba(rgb[:, ::-1] if back else rgb, a[:, ::-1] if back else a, noise)
    return f


PICS = {'ye_disc_0': disc(0), 'ye_disc_1': disc(1), 'ye_disc_2': disc(2), 'ye_ring_0': ring(0), 'ye_ring_1': ring(1), 'ye_ring_2': ring(2), 'ye_ring_3': ring(3),
        'ye_nova_0': nova(0), 'ye_nova_1': nova(1), 'ye_nova_2': nova(2), 'ye_veil_0l': veil(0), 'ye_veil_1l': veil(1), 'ye_veil_0r': veil(0, -1), 'ye_veil_1r': veil(1, -1), 'ye_spray_0': spray(0), 'ye_spray_1': spray(1),
        'ye_petals': petals, 'ye_bands_0': bands(0), 'ye_bands_1': bands(1), 'ye_wisp_0': wisp(0), 'ye_wisp_1': wisp(1), 'ye_star': star,
        'ye_streak_0': streak(0), 'ye_streak_1': streak(1), 'ye_streak_0m': streak(0, True), 'ye_streak_1m': streak(1, True)}
RES = dict.fromkeys(('ye_disc_0', 'ye_disc_1', 'ye_disc_2', 'ye_ring_0', 'ye_ring_1', 'ye_ring_2', 'ye_ring_3', 'ye_nova_0', 'ye_nova_1', 'ye_nova_2', 'ye_spray_0', 'ye_spray_1',
                     'ye_petals', 'ye_wisp_0', 'ye_wisp_1', 'ye_bands_0', 'ye_bands_1', 'ye_veil_0l', 'ye_veil_1l', 'ye_veil_0r', 'ye_veil_1r'), 256)
