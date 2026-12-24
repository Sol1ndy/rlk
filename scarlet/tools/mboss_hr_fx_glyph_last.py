"""The pictures of the scene before the ending (last): glyph cards of the kit (tools/mboss_hr_fx_glyph.py finds this file by itself).

last_cres_a/b/c: the one cut, seen from the side: a crescent of blue-white light along the way of the actor's blade (behind him and low, along the ground, up
through her, over his head). It is cut in quarters round its middle (a low behind, b low ahead, c high ahead), each at the full size of a font cell: the
picture stands still for five ticks in two flat colours (tools/post_fx/last_ink.fsh), so its edges have to be fine."""
import numpy as np

import skill_fx_paint as SP

CP0 = 0xEC70
TAIL, HEAD = -142.0, 74.0                              # where it begins and ends (degrees round its middle: 0 ahead, 90 up)
RIM, THICK = 0.94, 0.30                                # its outer edge and its greatest thickness, of half the whole picture
WHITE, PALE, BLUE = (1.0, 1.0, 1.0), (0.72, 0.86, 1.0), (0.36, 0.62, 1.0)


def quarter(qx, qy):
    def f(G, n):
        g = (np.arange(n) + 0.5) / n
        x, y = np.meshgrid(g if qx > 0 else g - 1, (1 - g) if qy > 0 else -g)
        r, noise = np.hypot(x, y), SP.blue(980 + qx + 2 * qy, n, n)
        deg = (np.degrees(np.arctan2(y, x)) - TAIL) % 360 + TAIL
        t = np.clip((deg - TAIL) / (HEAD - TAIL), 0, 1)
        on = (deg > TAIL) & (deg < HEAD)
        # thin where the blade came from, widest where it has gone through her, closed to a point over his head
        k = t ** 1.15 * (1 - t) ** 0.42
        w = THICK * k / (1.15 / 1.57) ** 1.15 / (0.42 / 1.57) ** 0.42
        rim = RIM - 0.050 * t ** 3                    # (the point turns in a little)
        d = (rim - r) / np.maximum(w, 1e-4)            # 0 at the outer edge, 1 at the inner one
        # its inner side is torn into long strands that lag behind the edge
        strand = 0.55 * SP.value(31, (deg - TAIL) / 19 + 2 * r, r * 46, 4096) + 0.45 * SP.value(32, (deg - TAIL) / 8 + 2 * r, r * 104, 4096)
        strand = SP.sstep(0.18, 0.82, strand)
        inner = 1 - SP.sstep(0.50 + 0.50 * strand, 0.60 + 0.58 * strand, d)          # (whole up to half its width)
        edge = SP.sstep(0.0, 0.030, rim - r)
        body = np.where(on, inner * edge, 0.0)
        # two hair-thin lines run on outside it, broken
        for off, wd, seed, t0, t1 in ((0.026, 0.0042, 41, 0.30, 0.93), (0.049, 0.0030, 42, 0.46, 0.85)):
            line = np.clip(1.4 - np.abs(r - rim - off) / wd, 0, 1) * SP.sstep(t0, t0 + 0.12, t) * (1 - SP.sstep(t1 - 0.10, t1, t))
            body = np.maximum(body, np.where(on, line * SP.sstep(0.36, 0.52, SP.value(seed, (deg - TAIL) / 7.0, deg * 0, 4096)), 0.0))
        hot = np.where(on, (1 - SP.sstep(0.36, 0.86, d + 0.25 * (strand - 0.5))) * SP.sstep(0.0, 0.05, rim - r), 0.0)
        return G._rgba(G._mix(G._mix(BLUE, PALE, SP.sstep(0.15, 0.55, body)), WHITE, SP.sstep(0.25, 0.70, hot)), body, noise)
    return f


PICS = {'last_cres_a': quarter(-1, -1), 'last_cres_b': quarter(1, -1), 'last_cres_c': quarter(1, 1)}
RES = {n: 256 for n in PICS}
