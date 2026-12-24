"""The pictures of the great attack (ult): glyph cards of the kit (tools/mboss_hr_fx_glyph.py finds this file by itself).

core: the ball of light her body comes together from, white and whole in the middle, long uneven sparks standing out of it. Two pictures: they take
turns, so the sparks flicker. flash: the white of a cut in the world, torn at its rim."""
import math

import numpy as np

import skill_fx_paint as SP

CP0 = 0xEC60
WHITE, PALE, PINK, MAG = (1.0, 0.985, 1.0), (0.995, 0.905, 0.985), (0.985, 0.680, 0.940), (0.900, 0.330, 0.860)


def core(k):
    def f(G, n):
        g = (np.arange(n) + 0.5) / n * 2 - 1
        x, y = np.meshgrid(g, -g)
        d, noise, R = np.hypot(x, y), SP.blue(960 + k, n, n), SP.Rng(77 + k)
        rays = []
        for i in range(30):                                # the sparks: a few long ones among many short ones, thin at both ends
            a, long_ = 2 * math.pi * (i + R(-0.42, 0.42)) / 30, R() ** 2.2
            rays.append((a, 0.10, 0.34 + 0.62 * long_, 0.012 + 0.016 * R()))

        def at(i, t):
            a, r0, r1, _w = rays[i]
            r = r0 + (r1 - r0) * t
            return r * math.cos(a), r * math.sin(a)
        spark = G._curves(at, len(rays), lambda i, t: rays[i][3] * (1 - t) ** 0.8, x, y, 12)
        ball = 1 - SP.sstep(0.17, 0.27, d * (1 + 0.10 * (SP.value(3 + k, np.arctan2(y, x) / (2 * math.pi) % 1 * 14, d * 0, 14) - 0.5)))
        halo = np.clip(1 - (d - 0.16) / 0.50, 0, 1) ** 2.1 * 0.85
        a = np.maximum(np.maximum(ball, spark), halo)
        hot = np.maximum(ball, spark * np.clip(1.25 - 0.55 * d, 0, 1))
        rgb = G._mix(G._mix(MAG, PINK, SP.sstep(0.15, 0.75, halo)), WHITE, SP.sstep(0.15, 0.7, hot))
        return G._rgba(rgb, a, noise)
    return f


def flash(G, n):
    g = (np.arange(n) + 0.5) / n * 2 - 1
    x, y = np.meshgrid(g, -g)
    d, a, noise = np.hypot(x, y), np.arctan2(y, x) / (2 * math.pi) % 1, SP.blue(970, n, n)
    tongue = 0.62 + 0.30 * SP.value(11, a * 19, d * 0, 19) + 0.16 * SP.value(12, a * 53, d * 3, 53)
    k = np.clip(1.22 - d / tongue, 0, 1)
    rgb = G._mix(G._mix(MAG, PINK, SP.sstep(0.05, 0.35, k)), WHITE, SP.sstep(0.25, 0.60, k))
    return G._rgba(rgb, SP.sstep(0, 0.62, k), noise)


PICS = {'ult_core_0': core(0), 'ult_core_1': core(1), 'ult_flash': flash}
RES = {'ult_core_0': 256, 'ult_core_1': 256, 'ult_flash': 256}
