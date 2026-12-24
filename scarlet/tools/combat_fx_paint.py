#!/usr/bin/env python3
"""Painters of the large light pictures of the font rlk:cb (U+EE20 ..): the perfect parry's bar, star, sparks and lightning, and the
tells round 홍련 (gold, violet, blue). Imported by tools/build_combat_fx.py --resourcepack only.

Every picture is painted from formulas (numpy + Pillow, own hash noise), so the same source always gives the same picture. A picture is
built as light: planes of intensity are added up, `picture` turns the sum into colour (a ramp from the deep glow to the white-hot core)
and alpha. The client blends a glyph plainly over what is behind it and throws texels under alpha 0.1 away, so a fall-off that gets
fainter than LOW ends as grain: fewer and fewer texels of that alpha, none below EDGE. (Every texel that is drawn also hides what is
drawn later behind it: a wide faint glow would cut holes into the next card.)
"""
import math

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

from skill_fx_paint import Rng, blue, sstep, value

SS = 4                              # lines are drawn this much larger and brought down
LOW, EDGE = 0.17, 0.07              # the smallest alpha of a texel; where the grain of a fall-off ends
TAU = 2 * math.pi


def rgb(h):
    return tuple(int(h[i:i + 2], 16) / 255 for i in (1, 3, 5))


def ramp(*stops):
    return [p for p, _ in stops], np.array([rgb(c) for _, c in stops])


EMBER = ramp((0, '#A8481A'), (0.22, '#E38638'), (0.45, '#FCBA5A'), (0.7, '#FFE09C'), (1, '#FFF8E6'))        # the clash of blades
BOLT = ramp((0, '#A24A12'), (0.22, '#DE7E22'), (0.45, '#FBB03C'), (0.7, '#FFD56C'), (1, '#FFF2C2'))         # its lightning: golden, only the thick strands white-hot
GOLD = ramp((0, '#A06A00'), (0.25, '#E0A400'), (0.5, '#FFC90A'), (0.75, '#FFDC28'), (1, '#FFF07A'))         # the yellow tell: a full yellow, not cream (cream reads as steel or lightning)
GOLD_HOT = ramp((0, '#A8780E'), (0.25, '#E0AE1C'), (0.5, '#FFD93E'), (0.75, '#FFF08C'), (1, '#FFFCE2'))     # its star
VIOLET = ramp((0, '#4A2191'), (0.25, '#8A46DA'), (0.5, '#D08CFF'), (0.75, '#FBD0FF'), (1, '#FFFFFF'))       # the violet tell
MIST = ramp((0, '#34184F'), (0.4, '#5B2F8D'), (0.75, '#8A4FC8'), (1, '#D9A8F6'))
AZURE = ramp((0, '#083E9C'), (0.25, '#0F74E0'), (0.5, '#1F92F4'), (0.75, '#3AA8FF'), (1, '#86D0FF'))        # the blue tell: a full azure, pale only in its thickest strokes
ROSE = ramp((0, '#3A0716'), (0.4, '#9C2340'), (0.75, '#EC5C80'), (1, '#FFC4D2'))                               # the one who missed a perfect dodge
DEEP = ramp((0, '#07306E'), (0.4, '#0F4C9C'), (0.75, '#1C74C8'), (1, '#6FCBF6'))


# ------------------------------------------------------------------------------------------------- planes of light
def grid(w, h):
    y, x = np.mgrid[0:h, 0:w]
    return x + 0.5, y + 0.5


def soft(a, r):
    return np.asarray(Image.fromarray((np.clip(a, 0, 1) * 255).astype('uint8')).filter(ImageFilter.GaussianBlur(r))).astype(float) / 255


def lines(w, h, strokes):
    """[(points, widths, strengths)] in texels: one plane, where lines cross the brighter one stays"""
    im = Image.new('L', (w * SS, h * SS))
    d = ImageDraw.Draw(im)
    segs = []
    for pts, wd, st in strokes:
        n = len(pts)
        wd = wd if isinstance(wd, (list, tuple, np.ndarray)) else [wd] * n
        st = st if isinstance(st, (list, tuple, np.ndarray)) else [st] * n
        for i in range(n - 1):
            segs.append(((st[i] + st[i + 1]) / 2 * min(1.0, (wd[i] + wd[i + 1]) / 2 * 1.6 + 0.1), pts[i], pts[i + 1], (wd[i] + wd[i + 1]) / 2))
    for s, (x0, y0), (x1, y1), wd in sorted(segs, key=lambda q: q[0]):
        v, k = int(255 * min(1.0, max(0.0, s))), max(1, round(wd * SS))
        d.line([(x0 * SS, y0 * SS), (x1 * SS, y1 * SS)], fill=v, width=k)
        if k > 4:
            for x, y in ((x0, y0), (x1, y1)):
                d.ellipse([x * SS - k / 2, y * SS - k / 2, x * SS + k / 2, y * SS + k / 2], fill=v)
    return np.asarray(im.resize((w, h), Image.BOX)).astype(float) / 255


def lit(core, *glows, k=1.5):
    """a plane of lines with the glow round them: glows = (radius, strength)"""
    out = core * k
    for r, s in glows:
        out = out + soft(core, r) * s
    return out


def picture(light, stops, seed, amax=1.0, gain=1.9, dens=None):
    """the sum of light -> an RGBA picture; dens: a plane of alpha of its own (mist), the light then only gives the colour"""
    h, w = light.shape
    a = np.clip((1 - np.exp(-gain * np.maximum(light, 0))) if dens is None else dens, 0, 1) * amax
    t = np.clip(light / 1.5, 0, 1)
    out = np.zeros((h, w, 4))
    for i in range(3):
        out[..., i] = np.interp(t, stops[0], stops[1][:, i])
    n = blue(seed, h, w)
    out[..., 3] = np.where(a >= LOW, a, np.where(n * (LOW - EDGE) < a - EDGE, LOW, 0.0))
    out[0, -1, 3] = max(out[0, -1, 3], 1 / 255)                 # the last column fixes the advance
    return (np.clip(out, 0, 1) * 255 + 0.5).astype('uint8')


# ------------------------------------------------------------------------------------------------- paths
def spline(ctrl, n):
    """n points of a smooth curve through the control points"""
    p = [ctrl[0], *ctrl, ctrl[-1]]
    out = []
    for i in range(n):
        u = i / (n - 1) * (len(ctrl) - 1)
        k = min(int(u), len(ctrl) - 2)
        f = u - k
        a, b, c, d = (np.array(q, float) for q in p[k:k + 4])
        out.append(0.5 * (2 * b + (c - a) * f + (2 * a - 5 * b + 4 * c - d) * f * f + (3 * b - a - 3 * c + d) * f ** 3))
    return out


def jag(pts, rnd, rough, depth):
    """every piece broken in the middle, `depth` times over"""
    for _ in range(depth):
        out = [pts[0]]
        for a, b in zip(pts, pts[1:]):
            v = b - a
            out += [(a + b) / 2 + np.array([-v[1], v[0]]) * rnd(-rough, rough), b]
        pts = out
    return pts


def strand(rnd, ctrl, width, twigs=3, reach=45, rough=0.20, bright=1.0, n=13):
    """a flowing bolt with twigs: [(points, widths, strengths)]"""
    p = jag(spline(ctrl, n), rnd, rough, 3)
    m = len(p)
    seed = int(rnd(1, 9999))
    u = np.linspace(0, 1, m)
    wob = value(seed, u * 7, u * 0)
    taper = np.minimum(1, np.minimum(u, 1 - u) * 7 + 0.25)
    out = [(p, width * (0.55 + 0.9 * wob) * taper, bright * (0.72 + 0.4 * value(seed + 1, u * 9, u * 0)))]
    for _ in range(twigs):
        i = int(rnd(0.12, 0.88) * (m - 1))
        v = p[min(i + 3, m - 1)] - p[max(i - 3, 0)]
        a = math.atan2(v[1], v[0]) + rnd(0.45, 1.15) * (1 if rnd() < 0.5 else -1)
        ln = reach * rnd(0.45, 1.0)
        bend = rnd(-0.9, 0.9)
        c = [p[i], p[i] + ln * 0.5 * np.array([math.cos(a), math.sin(a)]), p[i] + ln * np.array([math.cos(a + bend * 0.6), math.sin(a + bend * 0.6)])]
        q = jag(spline(c, 7), rnd, rough, 2)
        w = np.linspace(width * 0.62, width * 0.12, len(q))
        out.append((q, w, np.linspace(0.85, 0.35, len(q)) * bright))
    return out


def pair(rnd, ctrl, width, twigs, reach, apart=7.0, **kw):
    """a bolt and a thinner one that winds round it"""
    ctrl = [np.array(q, float) for q in ctrl]
    side = [np.array([rnd(-apart, apart), rnd(-apart, apart)]) * (0.35 if i in (0, len(ctrl) - 1) else 1) for i in range(len(ctrl))]
    return strand(rnd, ctrl, width, twigs, reach, **kw) + strand(rnd, [q + s for q, s in zip(ctrl, side)], width * 0.5, max(1, twigs - 2), reach * 0.7, rough=0.26, bright=0.85)


# ------------------------------------------------------------------------------------------------- the perfect parry
def bar(stops, seed, hot=1.0):
    """the bar of light through the point of contact: a hair-thin core, white-hot in the middle and orange towards its ends, thinner ghosts above and below
    it, a warm glow; both ends run out in dashes"""
    def paint(w, h):
        x, y = grid(w, h)
        u, v = np.abs(x / w * 2 - 1), y - h / 2
        env = np.clip(1 - u, 0, 1)
        dash = 0.55 + 0.9 * value(seed, x / 5.0, y * 0) * sstep(0.45, 0.9, u) + 0.45 * (1 - sstep(0.45, 0.9, u))
        light = hot * (0.72 * env ** 0.35 + 1.1 * np.exp(-(u / 0.30) ** 2)) * np.exp(-(v / 1.25) ** 2) * dash
        light += (0.42 * env ** 0.8 + 0.30 * np.exp(-(u / 0.34) ** 2)) * np.exp(-np.abs(v) / 3.6) + 0.26 * np.exp(-np.abs(v) / 11.0) * env ** 2.2
        for off, ln, s in ((-6.5, 0.62, 0.34), (5.2, 0.78, 0.40), (10.5, 0.40, 0.20), (-12.5, 0.30, 0.16)):
            light += s * np.exp(-((v - off) / 0.9) ** 2) * np.clip(1 - u / ln, 0, 1) ** 0.6
        light *= np.clip((h / 2 - np.abs(v)) / 5, 0, 1)
        return picture(light, stops, seed)
    return paint


def star(stops, seed, rays=34, core=1.0, long_=1.0):
    """uneven needles round a white-hot heart"""
    def paint(w, h):
        rnd, c = Rng(seed), w / 2
        st = []
        for i in range(rays):
            a = (i + rnd(-0.42, 0.42)) * TAU / rays
            big = i % 4 == 0
            ln = c * (rnd(0.72, 0.97) if big else rnd(0.28, 0.66)) * long_
            wd = rnd(2.6, 4.0) if big else rnd(1.4, 2.6)
            r0 = c * 0.03
            d = np.array([math.cos(a), math.sin(a)])
            m = 9
            st.append(([np.array([c, c]) + d * (r0 + (ln - r0) * k / (m - 1)) for k in range(m)], np.linspace(wd, 0.25, m), np.linspace(1.0, 0.45, m)))
            if rnd() < 0.55:                                                     # a grain that has flown off the needle
                e = ln + c * rnd(0.03, 0.08)
                if e < c * 0.96:
                    st.append(([np.array([c, c]) + d * e, np.array([c, c]) + d * min(c * 0.98, e + c * rnd(0.02, 0.06))], 1.3, 0.9))
        needles = lines(w, h, st)
        x, y = grid(w, h)
        r = np.hypot(x - c, y - c) / c
        light = lit(needles, (1.6, 0.9), (5, 0.9), k=1.35) + core * (2.2 * np.exp(-(r / 0.062) ** 2) + 0.66 * np.exp(-(r / 0.17) ** 2) + 0.20 * np.exp(-(r / 0.36) ** 2))
        return picture(light * np.clip((1 - r) / 0.06, 0, 1), stops, seed)
    return paint


def sparks(stops, seed, t, count=80, reach=1.0):
    """grains thrown off the clash, `t` ticks after it: short bright lines along their way, a few of them bursting like a sparkler"""
    def paint(w, h):
        rnd, c = Rng(seed), w / 2
        st, hot = [], []
        for _ in range(count):
            a = rnd(0, TAU)
            v = c * (0.10 + 0.34 * rnd() ** 1.6) * reach
            life = rnd(3.0, 9.0)
            if t > life:
                continue
            sag, drag = c * 0.0125, 0.16
            at = [np.array([c + math.cos(a) * v * (1 - math.exp(-drag * s)) / drag, c + math.sin(a) * v * (1 - math.exp(-drag * s)) / drag + sag * s * s])
                  for s in np.linspace(max(0.05, t - 0.75), t, 5)]
            if max(abs(at[-1] - c)) > c * 0.97:
                continue
            f = min(1.0, (life - t) / 1.5)
            wd = rnd(1.0, 2.3) * (0.55 + 0.45 * f)
            st.append((at, np.linspace(0.3, wd, 5), np.linspace(0.25, 1.0, 5) * f))
            if rnd() < 0.2:                                                      # bursts
                b = rnd(0, TAU)
                for k in range(5):
                    e = b + k * TAU / 5 + rnd(-0.3, 0.3)
                    ln = c * rnd(0.025, 0.06)
                    st.append(([at[-1], at[-1] + ln * np.array([math.cos(e), math.sin(e)])], [1.2, 0.4], [0.95 * f, 0.4 * f]))
                hot.append(at[-1])
        light = lit(lines(w, h, st), (1.3, 1.2), (4.5, 1.5), k=1.5)
        x, y = grid(w, h)
        for p in hot:
            light += 0.7 * np.exp(-((x - p[0]) ** 2 + (y - p[1]) ** 2) / 14.0)
        return picture(light, stops, seed)
    return paint


def arcs(stops, seed, sky=1, loops=2, width=2.3):
    """lightning that stands in the air (the picture is 6 blocks wide, the point of contact in its middle, the ground at 0.82 of its height): a
    strand from above through the contact down to the ground (or a hoop round the body), loops that swing out beside it"""
    def paint(w, h):
        rnd, c = Rng(seed), w / 2
        g = h * 0.82
        st = []
        for i in range(sky):
            x0, x1 = c + rnd(-70, 70), c + rnd(-45, 45)
            st += pair(rnd, [(x0, 2), (x0 + rnd(-34, 34), h * 0.2), (c + rnd(-12, 12), c * 0.86), (c + rnd(-30, 30), h * 0.66), (x1, g + rnd(0, 14))], width, 4, 48)
        side = 1 if rnd() < 0.5 else -1
        for i in range(loops):                                                   # each of another size; every second one stays low
            s = side * (1 if i % 2 == 0 else -1)
            far, top = rnd(84, 112) * (1 if i % 2 == 0 else rnd(0.55, 0.8)), (c - rnd(38, 96)) if i % 2 == 0 else c + rnd(0, 34)
            st += pair(rnd, [(c + s * rnd(12, 44), c + rnd(-4, 60)), (c + s * far * rnd(0.36, 0.5), top), (c + s * far * 0.92, top + rnd(16, 40)),
                               (c + s * far, g - rnd(10, 34)), (c + s * far * rnd(0.5, 0.85), g + rnd(2, 20))], width * rnd(0.6, 0.85), 3, 36)
        s = -side                                                                # one that runs along the ground
        st += strand(rnd, [(c + s * rnd(4, 22), g - rnd(18, 40)), (c + s * 42, g + rnd(-10, 8)), (c + s * 78, g - rnd(4, 26)), (c + s * rnd(98, 118), g + rnd(-6, 10))],
                     width * rnd(0.55, 0.8), 3, 30)
        if not sky:                                                              # one that swings round the body like a leaning hoop, open behind it
            a0, lean, rx, ry, cy = rnd(-0.5, 0.3), rnd(-0.30, 0.30), rnd(52, 74), rnd(15, 24), c + rnd(26, 50)
            hoop = [(math.cos(a0 + math.pi * 1.45 * k / 8) * rx, math.sin(a0 + math.pi * 1.45 * k / 8) * ry) for k in range(9)]
            st += pair(rnd, [(c + x * math.cos(lean) - y * math.sin(lean), cy + x * math.sin(lean) + y * math.cos(lean)) for x, y in hoop], width * 0.7, 3, 26, apart=4.0, n=21)
        core = lines(w, h, st)
        x, y = grid(w, h)
        rim = np.clip(np.minimum(np.minimum(x, w - x), h - y) / 10, 0, 1)
        return picture(lit(core, (1.5, 1.1), (4, 1.3), (11, 1.5), k=1.5) * rim, stops, seed)
    return paint


def crawl(stops, seed, arms=5, width=2.1):
    """lightning that runs over the ground, seen from above (8 blocks wide): curling arms out of the middle"""
    def paint(w, h):
        rnd, c = Rng(seed), w / 2
        st = []
        turn = rnd(0, TAU)
        for i in range(arms):                                                    # they do not meet in one point: some start further out, some run round
            a = turn + i * TAU / arms + rnd(-0.45, 0.45)
            bend, r0, far = rnd(0.35, 1.0) * (1 if rnd() < 0.5 else -1), rnd(0.05, 0.42), rnd(0.62, 0.96) * c
            st += strand(rnd, [np.array([c + math.cos(a + bend * k * k * 1.7) * (r0 + (1 - r0) * r) * far, c + math.sin(a + bend * k * k * 1.7) * (r0 + (1 - r0) * r) * far])
                               for k, r in ((0, 0.0), (0.35, 0.33), (0.7, 0.68), (1, 1.0))], width * rnd(0.7, 1.05), 4, 40)
        core = lines(w, h, st)
        x, y = grid(w, h)
        r = np.hypot(x - c, y - c) / c
        return picture(lit(core, (1.5, 1.1), (4.5, 1.4), (12, 1.7), k=1.5) * np.clip((1 - r) / 0.08, 0, 1), stops, seed)
    return paint


# ------------------------------------------------------------------------------------------------- the tells
def brush_ring(stops, seed, r0=0.84, layers=3, wd=0.055, veil=0.34, torn=0.0, thin=False, amax=1.0):
    """a hollow ring drawn with a dry brush: strokes laid over each other, a rough outer edge, inside only a breath of light that dies towards the
    middle. torn: how much of it has already broken away"""
    def paint(w, h):
        rnd, c = Rng(seed), w / 2
        x, y = grid(w, h)
        r, a = np.hypot(x - c, y - c) / c, np.arctan2(y - c, x - c) / TAU + 0.5
        light = np.zeros((h, w))
        for i in range(layers):
            off, wide = rnd(-0.030, 0.030), wd * rnd(0.55, 1.15)
            start, span = rnd(), rnd(0.55, 0.9) if i else 1.0
            sway = rnd(0.010, 0.026)
            rr = r0 + off + sway * np.sin(a * TAU + rnd(0, TAU)) + 0.013 * (value(seed + 11 * i, a * 9, a * 0, 9) - 0.5)
            p = np.mod(a - start, 1.0) / span
            along = np.where(p <= 1, np.minimum(1, np.minimum(p, 1 - p) * 9), 0) if i else 1.0
            d = (r - rr) / wide
            hairs = 0.42 + 0.95 * value(seed + 31 * i, a * 26, r * 74, 26) * (0.55 + 0.9 * value(seed + 77 * i, a * 7, r * 40, 7))
            body = np.where(d > 0, np.exp(-(d * 1.5) ** 2), np.exp(-(d * 0.95) ** 2))
            light = np.maximum(light, body * along * hairs * (1.05 if thin else 1.25))
            light += 0.55 * np.exp(-((r - rr) / 0.012) ** 2) * along * (0.35 + 0.65 * value(seed + 5 * i, a * 17, a * 0, 17))
        light += 0.30 * np.exp(-np.abs(r - r0) / 0.045)
        # dry bristles that stick out of the rim, and the breath of light inside, uneven as a soap bubble
        out = np.clip((r - r0) / 0.15, 0, 1)
        light += np.where(r > r0, 0.62 * (1 - out) ** 1.6 * sstep(0.52, 0.86, value(seed + 211, a * 64 + r * 3, r * 7, 64)), 0) * (0 if thin else 1)
        inner = np.where(r < r0, np.clip(r / r0, 0, 1) ** 4.2, 0) * veil * (0.6 + 0.8 * value(seed + 223, a * 5, r * 3, 5))
        if torn:
            m = value(seed + 501, a * 15, r * 44, 15) * 0.5 + value(seed + 502, a * 9 + r * 1.5, r * 9, 9) * 0.5         # it breaks along its strokes
            light *= sstep(torn - 0.14, torn + 0.16, m)
            inner *= 1 - torn
        light = (light + inner) * np.clip((1 - r) / 0.05, 0, 1)
        return picture(light, stops, seed, amax)
    return paint


def wave(stops, seed, phase, strands=6, amp=1.0, thin=1.0):
    """threads of light that swing across each other from end to end, smooth and close together (the picture is stretched to about 7 x 1 blocks)"""
    def paint(w, h):
        rnd, st = Rng(seed), []
        for i in range(strands):
            k, ph, am = rnd(1.3, 2.6), rnd(0, TAU) + phase * rnd(0.7, 1.3) * (1 if i % 2 else -1), rnd(0.30, 0.86) * amp
            l0, l1 = rnd(0.0, 0.12), rnd(0.88, 1.0)
            n = 60
            pts, ws, ss = [], [], []
            for j in range(n):
                u = l0 + (l1 - l0) * j / (n - 1)
                e = math.sin(math.pi * (u - l0) / (l1 - l0))
                yy = 0.5 + 0.46 * am * e ** 0.8 * math.sin(k * TAU * u + ph) * (0.75 + 0.25 * math.sin(3.1 * u * TAU + ph * 2)) 
                pts.append(np.array([u * w, yy * h]))
                ws.append((0.35 + 1.5 * e * (0.6 + 0.4 * math.sin(5 * u * TAU + i))) * thin)
                ss.append(0.35 + 0.65 * e)
            st.append((pts, ws, ss))
        core = lines(w, h, st)
        x, y = grid(w, h)
        u, v = np.abs(x / w * 2 - 1), np.abs(y / h * 2 - 1)
        mid = 0.55 * np.exp(-(v / 0.13) ** 2) * np.clip(1 - u, 0, 1) ** 1.2 + 0.9 * np.exp(-(v / 0.045) ** 2) * np.clip(1 - u, 0, 1) ** 0.7
        return picture((lit(core, (1.3, 0.8), (4, 0.8), k=1.35) + mid) * np.clip((1 - v) / 0.12, 0, 1), stops, seed)
    return paint


def star4(stops, seed, slim=1.0, side=0.34, glow=1.0, heart=0.10):
    """four long rays that thin out in a hollow curve, four short ones between them, a white-hot heart"""
    def paint(w, h):
        c = w / 2
        x, y = grid(w, h)
        dx, dy = (x - c) / c, (y - c) / c
        r = np.hypot(dx, dy)
        light = np.zeros((h, w))
        for a, ln, s in ((0.0, 0.97, 1.0), (math.pi / 4, side, 0.8)):
            u, v = np.abs(dx * math.cos(a) + dy * math.sin(a)), np.abs(-dx * math.sin(a) + dy * math.cos(a))
            for p, q in ((u, v), (v, u)):
                half = 0.062 * slim * s * np.clip(1 - p / ln, 0, 1) ** 1.7 + 1e-4
                body = np.clip((half - q) / 0.010 + 0.5, 0, 1) * (p < ln)
                light = np.maximum(light, body * (0.95 + 0.9 * np.exp(-p / 0.22)))
                light += 0.42 * glow * np.exp(-q / (0.035 * slim)) * np.clip(1 - p / ln, 0, 1) ** 1.2 * s
        light += 2.2 * np.exp(-(r / heart) ** 2) + glow * (0.55 * np.exp(-(r / (heart * 2.2)) ** 2) + 0.20 * np.exp(-(r / (heart * 4.6)) ** 2))
        n = value(seed, np.arctan2(dy, dx) / TAU * 40 + 20, r * 9)
        light *= 0.88 + 0.24 * n
        return picture(light * np.clip((1 - r) / 0.03, 0, 1), stops, seed)
    return paint


def mist(stops, seed, r0=0.62, wd=0.26, torn=0.35, amax=0.62, fill=0.25):
    """a torn wreath of smoke, its wisps drawn out round the middle; torn grows as it breaks up"""
    def paint(w, h):
        c = w / 2
        x, y = grid(w, h)
        r, a = np.hypot(x - c, y - c) / c, np.arctan2(y - c, x - c) / TAU + 0.5

        def fbm(k0, u, v, period, octaves=4):
            return sum(value(seed + k0 + k, u * 2 ** k, v * 2 ** k, period * 2 ** k if period else 0) / 2 ** k for k in range(octaves)) / (2 - 2 ** (1 - octaves))
        warp = fbm(60, a * 5, r * 3, 5) - 0.5
        spin = a + 0.30 * r + 0.10 * warp                                             # the wisps lean the way the smoke turns
        n = fbm(0, spin * 5, (r + 0.35 * warp) * 5, 5)
        wisp = 1 - np.abs(2 * fbm(20, spin * 4, (r + 0.5 * warp) * 9, 4, 5) - 1)       # thin bright folds
        rr = r0 + 0.30 * warp
        body = np.exp(-((r - rr) / wd) ** 2) + fill * np.exp(-(r / 0.5) ** 2)
        d = body * sstep(torn, torn + 0.42, 0.62 * n + 0.38 * wisp ** 2 + 0.08 * body) * (0.45 + 0.75 * wisp ** 3)
        d *= np.clip((1 - r) / 0.16, 0, 1) ** 1.5
        return picture(0.10 + 0.95 * body * wisp ** 3 * (0.4 + 0.8 * n), stops, seed, dens=np.clip(d, 0, 1) * amax * 1.25)
    return paint


def disc(stops, seed, amax=0.78):
    """what fills the blue ring: deep colour with strokes that go round, a lighter rim"""
    def paint(w, h):
        c = w / 2
        x, y = grid(w, h)
        r, a = np.hypot(x - c, y - c) / c, np.arctan2(y - c, x - c) / TAU + 0.5
        n = value(seed, a * 13 + r * 2, r * 22, 13) * 0.6 + value(seed + 9, a * 5, r * 9, 5) * 0.4
        edge = 0.93 + 0.035 * (value(seed + 3, a * 21, a * 0, 21) - 0.5)
        d = np.clip((edge - r) / 0.03, 0, 1) * (0.62 + 0.30 * n + 0.25 * r ** 3)
        light = 0.42 + 0.55 * n + 0.75 * sstep(0.72, 0.95, r) * (0.5 + n) + 0.35 * np.exp(-(r / 0.35) ** 2)
        return picture(light, stops, seed, dens=d * amax)
    return paint


PICTURES = {
    # name: (width, height, painter)
    'p_bar': (256, 64, bar(EMBER, 3)),
    'p_star_0': (256, 256, star(EMBER, 5)),
    'p_star_1': (256, 256, star(EMBER, 17, rays=30, core=0.72, long_=0.94)),
    'p_sparks_0': (256, 256, sparks(EMBER, 21, 1.1)),
    'p_sparks_1': (256, 256, sparks(EMBER, 21, 2.6)),
    'p_sparks_2': (256, 256, sparks(EMBER, 21, 4.4)),
    'p_sparks_3': (256, 256, sparks(EMBER, 21, 6.4)),
    **{f'p_arc_{k}': (256, 256, arcs(BOLT, seed, sky, loops)) for k, (seed, sky, loops) in enumerate(((308, 1, 1), (321, 0, 2), (302, 1, 1), (315, 0, 2), (301, 1, 2)))},     # shapes that
    # look like no letter
    **{f'p_crawl_{k}': (256, 256, crawl(BOLT, 81 + 5 * k, arms=(6, 5, 5)[k])) for k in range(3)},
    'y_ring_0': (256, 256, brush_ring(GOLD, 101, layers=2, wd=0.034, veil=0.30, thin=True)),
    'y_ring_1': (256, 256, brush_ring(GOLD, 103)),
    'y_ring_2': (256, 256, brush_ring(GOLD, 103, torn=0.46, veil=0.20)),
    **{f'y_wave_{k}': (256, 64, wave(GOLD, 111, 1.5 * k, amp=(1.0, 0.92, 0.72)[k], thin=(1.5, 1.4, 1.1)[k])) for k in range(3)},
    'y_star': (256, 256, star4(GOLD_HOT, 121, slim=0.8, side=0.42)),
    'v_star': (256, 256, star4(VIOLET, 131, slim=0.66, side=0.20, glow=1.0, heart=0.060)),
    'v_ring_0': (256, 256, brush_ring(VIOLET, 133, layers=3, wd=0.050, veil=0.26)),
    'v_ring_1': (256, 256, brush_ring(VIOLET, 137, layers=2, wd=0.022, veil=0.05, thin=True, torn=0.30)),
    **{f'v_mist_{k}': (256, 256, mist(MIST, 141, r0=(0.52, 0.60, 0.68)[k], torn=(0.24, 0.34, 0.46)[k], fill=(0.10, 0.04, 0.0)[k], amax=0.85)) for k in range(3)},
    'b_ring_0': (256, 256, brush_ring(AZURE, 151, layers=2, wd=0.034, veil=0.30, thin=True)),
    'b_ring_1': (256, 256, brush_ring(AZURE, 153, layers=4, wd=0.060, veil=0.36)),
    'b_ring_2': (256, 256, brush_ring(AZURE, 157, layers=4, wd=0.066, veil=0.40)),
    'b_disc': (256, 256, disc(DEEP, 161)),
    'b_wave': (256, 64, wave(AZURE, 171, 0.6, strands=4, amp=0.55, thin=0.9)),
    'r_mist': (256, 256, mist(ROSE, 181, r0=0.46, wd=0.36, torn=0.20, amax=0.66, fill=0.35)),
}


def paint(name):
    w, h, p = PICTURES[name]
    return p(w, h)
