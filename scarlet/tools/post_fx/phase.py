"""The phase change (cs1) from tick 604 on: the effects cs1_petal and cs1_cut, the petal's picture, and the petals that burst where she stands (glyphs of
the font rlk:phase, on a text display). Everything is painted here with numpy and Pillow; the same numbers give the same pictures every time.

The petal takes half a minute to paint, so its picture lies beside this file: `python3 tools/post_fx/phase.py [folder]` paints it anew (into the folder)."""
import json
import math
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter


HERE = Path(__file__).resolve().parent


# ==== helpers =======================================================================================================================================
def _hash(ix, iy, seed):
    h = (ix.astype(np.int64) * 374761393 + iy.astype(np.int64) * 668265263 + seed * 1442695041) & 0xffffffff
    h = ((h ^ (h >> 13)) * 1274126177) & 0xffffffff
    return ((h ^ (h >> 16)) & 0xffff) / 65535.0


def noise(x, y, seed=0):
    """value noise 0 .. 1, smooth"""
    ix, iy = np.floor(x), np.floor(y)
    fx, fy = x - ix, y - iy
    fx, fy = fx * fx * fx * (fx * (fx * 6 - 15) + 10), fy * fy * fy * (fy * (fy * 6 - 15) + 10)
    a, b, c, d = (_hash(ix + i, iy + j, seed) for i, j in ((0, 0), (1, 0), (0, 1), (1, 1)))
    return (a * (1 - fx) + b * fx) * (1 - fy) + (c * (1 - fx) + d * fx) * fy


def fbm(x, y, seed=0, n=4):
    s, a, t = 0.0, 0.5, 0.0
    for i in range(n):
        s, t = s + a * noise(x * 2 ** i + 3.7 * i, y * 2 ** i - 1.9 * i, seed + i), t + a
        a *= 0.5
    return s / t


def sstep(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def curve(pts, n=12):
    """a smooth line through the points (Catmull-Rom)"""
    p = np.array(pts, float)
    p = np.vstack([2 * p[0] - p[1], p, 2 * p[-1] - p[-2]])
    t = np.linspace(0, 1, n, endpoint=False)[:, None]
    out = [0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t ** 2 + (3 * b - a - 3 * c + d) * t ** 3) for a, b, c, d in zip(p, p[1:], p[2:], p[3:])]
    return np.vstack([*out, p[-2:-1]])


def dist(X, Y, line):
    """(distance to a line of points, how far along it 0 .. 1)"""
    best, at = np.full(X.shape, 1e9), np.zeros(X.shape)
    seg = np.hypot(*np.diff(line, axis=0).T)
    s0, whole = np.concatenate([[0], np.cumsum(seg)]), seg.sum()
    for (x0, y0), (x1, y1), s, l in zip(line, line[1:], s0, seg):
        if l < 1e-6:
            continue
        t = np.clip(((X - x0) * (x1 - x0) + (Y - y0) * (y1 - y0)) / l ** 2, 0, 1)
        d = np.hypot(X - x0 - t * (x1 - x0), Y - y0 - t * (y1 - y0))
        m = d < best
        best, at = np.where(m, d, best), np.where(m, (s + t * l) / whole, at)
    return best, at


def inside(X, Y, poly):
    r = np.zeros(X.shape, bool)
    for (x0, y0), (x1, y1) in zip(poly, np.roll(poly, -1, 0)):
        m = (y0 > Y) != (y1 > Y)
        r ^= m & (X < (x1 - x0) * (Y - y0) / (y1 - y0 if y1 != y0 else 1e-9) + x0)
    return r


def above(X, Y, line):
    """True where (X, Y) is over the line (y down), the line running left to right"""
    return Y < np.interp(X, line[:, 0], line[:, 1])


def wash(X, Y, dots, r):
    """colours between dots of colour (x, y, r, g, b), each reaching about r"""
    c, w = np.zeros((*X.shape, 3)), np.full(X.shape, 1e-9)
    for x, y, *rgb in dots:
        k = np.exp(-((X - x) ** 2 + (Y - y) ** 2) / (2 * r * r)) + 1e-7 / (1 + ((X - x) ** 2 + (Y - y) ** 2) / r ** 2)
        c, w = c + k[..., None] * np.array(rgb, float), w + k
    return c / w[..., None] / 255


# ==== the petal =====================================================================================================================================
# A rose petal seen a little from above: the upper lobe is a deep pink cup with a pale rolled rim, bruised in two places; the lower lobe is pale and lies in
# fine wrinkles. Drawn on a sheet of about 1300 x 740 units (x to the right, y down) that is laid over the petal's own frame (the shaders: 1.6 wide, 1 high,
# the stem's end, the upper lobe's tip and the lower lobe's corner at PT, AT, BT).
PT, AT, BT = (-0.761, -0.038), (0.412, 0.128), (0.622, -0.444)
SP, SA, SB = (227, 481), (1255, 239), (1422, 748)
OUTLINE = [(225, 490), (232, 455), (231, 430), (240, 385), (262, 345), (300, 310), (345, 270), (390, 225), (420, 190), (450, 150), (490, 105), (525, 70), (560, 45), (592, 36), (640, 38), (700, 46),
           (760, 50), (830, 42), (880, 39), (915, 44), (950, 62), (1000, 88), (1060, 112), (1110, 135), (1160, 163), (1200, 195), (1235, 220), (1264, 240), (1266, 250), (1256, 266), (1246, 282), (1215, 303), (1180, 320),
           (1230, 309), (1268, 297), (1297, 291), (1330, 308), (1390, 330), (1440, 352), (1480, 382), (1510, 420), (1535, 465), (1550, 510), (1560, 560), (1557, 610), (1540, 645), (1505, 675), (1480, 690),
           (1450, 725), (1428, 750), (1405, 745), (1340, 758), (1290, 770), (1200, 774), (1110, 770), (1050, 762), (995, 752), (940, 760), (860, 766), (780, 767), (700, 758), (620, 742), (550, 718),
           (490, 690), (440, 665), (390, 632), (350, 600), (320, 570), (290, 532), (262, 520), (240, 506)]
CREASE = [(200, 478), (300, 498), (400, 508), (480, 531), (560, 553), (620, 555), (680, 541), (760, 510), (840, 482), (920, 455), (1000, 434), (1090, 410), (1180, 386), (1260, 352), (1330, 326), (1410, 334), (1600, 380)]
RIM = [(505, 90), (560, 66), (620, 60), (700, 74), (800, 92), (880, 118), (950, 140), (1010, 172), (1060, 208), (1110, 232), (1150, 266), (1180, 314), (1218, 305), (1250, 287), (1290, 262), (1360, 210)]
CUP = [(270, 400, 122, 34, 66), (330, 330, 122, 24, 56), (420, 230, 130, 28, 58), (500, 130, 180, 50, 84), (560, 95, 190, 56, 94), (480, 260, 142, 32, 72), (400, 340, 164, 42, 90), (330, 420, 158, 48, 96),
       (430, 440, 126, 22, 56), (560, 340, 156, 34, 78), (620, 200, 164, 44, 90), (720, 130, 174, 48, 98), (820, 150, 186, 56, 114), (900, 190, 200, 64, 124), (760, 260, 212, 72, 140), (880, 290, 212, 72, 138),
       (1000, 250, 224, 86, 158), (1090, 250, 218, 88, 152), (1130, 300, 200, 78, 140), (1000, 350, 200, 62, 126), (860, 360, 224, 92, 162), (720, 420, 198, 68, 122), (560, 480, 148, 28, 74), (620, 530, 150, 34, 78),
       (760, 480, 184, 58, 106), (900, 430, 196, 60, 118), (1050, 400, 182, 52, 110), (1150, 350, 186, 58, 112), (1250, 330, 172, 52, 106), (1310, 312, 160, 48, 100)]
ROLL = [(560, 50, 214, 90, 140), (610, 48, 226, 112, 164), (700, 60, 218, 110, 166), (800, 68, 228, 138, 198), (880, 80, 230, 138, 200), (950, 108, 234, 134, 198), (1010, 130, 216, 92, 164), (1080, 155, 228, 124, 194),
        (1130, 188, 238, 154, 210), (1180, 218, 236, 146, 204), (1232, 243, 200, 88, 156), (1205, 285, 220, 116, 180)]
LOBE = [(260, 490, 118, 42, 70), (320, 520, 142, 52, 86), (400, 535, 150, 44, 86), (400, 610, 138, 46, 90), (500, 575, 172, 52, 106), (500, 660, 138, 44, 92), (620, 600, 190, 62, 126), (620, 690, 148, 58, 108),
        (740, 620, 200, 80, 148), (720, 730, 128, 50, 94), (700, 565, 206, 94, 152), (800, 570, 208, 92, 154), (850, 700, 156, 58, 110), (880, 500, 214, 98, 156), (900, 600, 206, 90, 162), (980, 560, 218, 100, 172),
        (960, 700, 164, 74, 126), (1000, 465, 230, 118, 180), (1100, 440, 240, 162, 210), (1100, 560, 218, 108, 178), (1080, 640, 204, 96, 166), (1120, 740, 118, 40, 76), (1200, 405, 238, 158, 208), (1200, 480, 234, 152, 208),
        (1220, 580, 228, 132, 196), (1230, 680, 168, 68, 122), (1250, 750, 98, 30, 62), (1330, 350, 214, 118, 180), (1320, 420, 234, 154, 208), (1330, 500, 228, 142, 202), (1350, 600, 210, 122, 188), (1350, 700, 122, 44, 88),
        (1420, 400, 196, 104, 162), (1420, 470, 214, 130, 192), (1440, 560, 200, 124, 188), (1420, 660, 142, 68, 122), (1480, 440, 194, 122, 182), (1500, 520, 192, 116, 178), (1500, 620, 144, 70, 124), (1540, 560, 158, 80, 134)]


def _shade(c, k):
    """lighter (k > 0) toward a pale pink, darker toward a deep crimson"""
    k = np.clip(k, -1, 1)[..., None]
    return np.where(k > 0, c + (np.array([0.97, 0.72, 0.87]) - c) * k, c * (1 + k * np.array([0.72, 0.95, 0.85])))


def petal_open(w=512, h=320, up=2):
    """(colour, distance to the outline in units of the petal's frame, > 0 inside)"""
    W, H = w * up, h * up
    y, x = np.mgrid[0:H, 0:W]
    qx, qy = (x + .5) / W * 1.6 - .8, .5 - (y + .5) / H
    m = np.linalg.inv(np.array([[AT[0] - PT[0], BT[0] - PT[0]], [AT[1] - PT[1], BT[1] - PT[1]]]))
    a, b = m[0, 0] * (qx - PT[0]) + m[0, 1] * (qy - PT[1]), m[1, 0] * (qx - PT[0]) + m[1, 1] * (qy - PT[1])
    X, Y = SP[0] + a * (SA[0] - SP[0]) + b * (SB[0] - SP[0]), SP[1] + a * (SA[1] - SP[1]) + b * (SB[1] - SP[1])
    unit = math.dist(SP, SA) / math.dist(PT, AT)                              # sheet units in one unit of the petal's frame
    out = curve(OUTLINE + OUTLINE[:1], 6)
    out += 2.2 * np.stack([noise(out[:, 0] / 23, out[:, 1] / 23, 5) - .5, noise(out[:, 0] / 23, out[:, 1] / 23, 6) - .5], 1)
    d_out, _ = dist(X, Y, out)
    ins = inside(X, Y, out)
    crease, rim = curve(CREASE), curve(RIM)
    d_cr, _ = dist(X, Y, crease)
    d_cr = np.where(above(X, Y, crease), -d_cr, d_cr)                        # > 0 below: the lower lobe
    d_rim, s_rim = dist(X, Y, rim)
    top = above(X, Y, rim) & (X > 500)
    wob = 26 * (fbm(X / 70, Y / 70, 40) - .5)
    d_rim = np.where(top, d_rim, -d_rim) + wob * 1.5 + 16 * (fbm(X / 24, Y / 24, 41) - .5)
    # the light on the big shapes
    cup, roll, lobe = wash(X, Y, CUP, 42), wash(X, Y, ROLL, 34), wash(X, Y, LOBE, 40)
    # the cup: soft clouds in folds that run out from the stem, a net of fine veins
    ang, far = np.arctan2(Y - 485, X - 215), np.hypot(X - 215, Y - 485)
    wx, wy = 60 * (fbm(X / 150, Y / 150, 11) - .5), 60 * (fbm(X / 150, Y / 150, 12) - .5)
    ca, sa = math.cos(-.62), math.sin(-.62)
    fu, fv = ((X + wx) * ca + (Y + wy) * sa), (-(X + wx) * sa + (Y + wy) * ca)
    def cloud(ox, oy):
        return .62 * fbm((fu + ox) / 300, (fv + oy) / 105, 21, 3) + .38 * fbm((X + wx + ox) / 150, (Y + wy + oy) / 105, 25, 3)
    k = 1.7 * (cloud(0, 0) - cloud(-12, 17)) + .34 * (cloud(0, 0) - .5)
    vein = 1 - np.abs(2 * noise(ang * 34 + 2.2 * fbm(X / 60, Y / 60, 31), far / 210, 32) - 1)
    k += -.055 * vein ** 9 + .05 * (fbm(X / 11, Y / 11, 35, 3) - .5)
    ridge, _ = dist(X, Y, curve([(285, 452), (350, 398), (430, 336), (505, 298)]))
    k += .13 * np.exp(-(ridge / 24) ** 2)
    valley, _ = dist(X, Y, curve([(400, 480), (470, 410), (560, 352), (640, 318)]))
    k += -.07 * np.exp(-(valley / 34) ** 2)
    cup = np.clip(_shade(cup, .85 * k) * (1.13, 1.08, 1.05), 0, 1)
    # the lower lobe: long folds from the stem on the left, on the right wrinkles that bend round the corner, dark creases between them
    r, t = np.hypot(X - 1215, (Y - 715) * 1.05), np.arctan2(Y - 715, X - 1215)
    ww = 34 * (fbm(X / 130, Y / 130, 51) - .5)
    def wrinkle(o):
        a1 = noise((r + ww + o) / 23, t * 3.4 + 7, 52) * .46 + noise((r + ww * 1.4 + o) / 11, t * 6.4, 53) * .15 + noise((r + ww * 1.2 + o) / 52, t * 1.9, 54) * .85
        return a1
    fan = sstep(880, 1130, X) * sstep(-2.95, -2.3, np.where(t > 0, -math.pi, t)) * sstep(70, 190, r)
    k1 = 1.05 * (wrinkle(0) - wrinkle(6)) + .20 * (wrinkle(0) - .7) + .50 * (fbm(X / 95, Y / 60, 55) - .5)
    line = np.abs(2 * noise((r + ww) / 34, t * 2.1 + 3, 57) - 1)
    k1 += -.05 * np.exp(-(line / .16) ** 2) * sstep(.45, .7, noise(X / 85, Y / 60, 58)) * sstep(150, 240, r)
    w2 = Y - np.interp(X, [225, 420, 620, 820, 1020, 1300], [490, 535, 585, 612, 575, 560]) + 40 * (fbm(X / 170, Y / 120, 61) - .5)
    def fold(o):
        return noise((w2 + o) / 28, X / 230, 62) * .5 + noise((w2 + o) / 12, X / 130, 63) * .16 + noise((w2 + o) / 66, X / 380, 64) * .8
    k2 = .85 * (fold(0) - fold(6)) + .16 * (fold(0) - .7) + .40 * (fbm(X / 120, Y / 50, 65) - .5)
    k = k1 * fan + k2 * (1 - fan) + .06 * (fbm(X / 10, Y / 10, 66, 3) - .5)
    pocket, _ = dist(X, Y, curve([(455, 640), (560, 640), (680, 655), (800, 660)]))
    k += -.20 * np.exp(-(pocket / 17) ** 2) * sstep(430, 560, X)
    lip, _ = dist(X, Y, curve([(520, 566), (610, 588), (700, 602), (770, 634), (815, 655)]))
    k += .22 * np.exp(-(lip / 8) ** 2)
    shade, s = dist(X, Y, curve([(1262, 372), (1330, 372), (1400, 384), (1480, 402), (1530, 440)]))
    k += -.42 * np.exp(-((shade + 9 * (fbm(X / 40, Y / 40, 67) - .5)) / (9 + 9 * s)) ** 2) * sstep(0, .25, s) * sstep(1.0, .8, s)
    glow, s = dist(X, Y, curve([(1240, 352), (1310, 345), (1390, 356), (1460, 378)]))
    k += .26 * np.exp(-(glow / 8) ** 2) * sstep(0, .2, s) * sstep(1, .8, s)
    spot = sstep(.50, .72, fbm(X / 34, Y / 26, 68, 4)) * sstep(610, 690, Y + .12 * (X - 1250)) * sstep(1010, 1120, X)
    k += -.30 * spot
    lobe = np.clip(_shade(lobe, .58 * k) * (1.15, 1.13, 1.09), 0, 1)
    # the rolled rim: pale, wrinkled across, a soft shadow under it
    def across(o):
        return noise(s_rim * 24 + o + 1.8 * fbm(X / 46, Y / 46, 71), d_rim / 70, 72) * .7 + noise(s_rim * 58 + o * 2.2 + 1.5 * fbm(X / 30, Y / 30, 74), d_rim / 40, 73) * .25
    k = .42 * (across(0) - across(.35)) + .20 * (across(0) - .48) + .30 * np.exp(-((d_rim - 13) / 9) ** 2) * sstep(.12, .3, s_rim)
    roll = np.clip(_shade(roll, k) * (1.12, 1.10, 1.10), 0, 1)
    for bx, by, br in ((1006, 168, 20), (1040, 190, 13)):                        # the bruises
        q = np.hypot(X - bx, (Y - by) * 1.3) / br + 1.1 * (fbm(X / 34, Y / 34, 75) - .5)
        m_ = np.exp(-np.clip(q, 0, 9) ** 2)[..., None] * .55
        roll, cup = roll * (1 - m_) + np.array([.42, .06, .15]) * m_, cup * (1 - m_) + np.array([.42, .06, .15]) * m_
    cup = _shade(cup, -.20 * np.exp(-((d_rim + 16) / 18) ** 2) * sstep(.10, .3, s_rim) * (X > 520) * sstep(.30, .70, fbm(X / 90, Y / 90, 42)))
    # put together: the cup's shadow over the lobe's edge is hard on the left and soft on the right
    soft = np.interp(X, [300, 450, 560, 640, 760, 950, 1150, 1330], [16, 7, 5, 7, 16, 20, 11, 9])
    e = d_cr + 13 * (fbm(X / 55, Y / 55, 81) - .5) * sstep(620, 900, X)
    kl = sstep(-soft, soft, e)[..., None]
    c = cup * (1 - kl) + lobe * kl
    kr = (sstep(-11, 13, d_rim) * sstep(500, 560, X) * (d_cr < 0))[..., None]
    c = c * (1 - kr) + roll * kr
    c = _shade(c, .20 * np.exp(-((e - 10) / 8) ** 2) * sstep(540, 600, X) * sstep(1010, 860, X) - .22 * np.exp(-((e + 10) / 12) ** 2) * sstep(420, 540, X) * sstep(900, 700, X))
    # the edge: thin and lit through on the left, darker below, the pinched stem
    edge = np.where(ins, d_out, 0)
    left = sstep(620, 380, X) * (d_cr < 0)
    c = c * (1 - .5 * (left * np.exp(-(edge / 7) ** 2))[..., None]) + np.array([.80, .22, .34]) * .5 * (left * np.exp(-(edge / 7) ** 2))[..., None]
    c = _shade(c, .30 * np.exp(-(edge / 3.0) ** 2) * (1 - left) * (Y < 640) - .28 * np.exp(-(edge / 13) ** 2) * (Y > 600))
    stem = np.exp(-(np.hypot(X - 228, (Y - 462) * .7) / 34) ** 2)
    c = _shade(c, -.55 * stem * (.55 + .9 * fbm(ang * 9, far / 30, 85)))
    c = np.clip(c * (1 + .035 * (fbm(X / 4.2, Y / 4.2, 90, 2) - .5)[..., None]), 0, 1)
    return _pull(c, ins, up, w, h), _down(np.where(ins, d_out, -d_out) / unit, up)


def _down(a, up):
    h, w = a.shape[0] // up, a.shape[1] // up
    return a.reshape(h, up, w, up, *a.shape[2:]).mean((1, 3))


def _pull(c, ins, up, w, h):
    """the colour, carried out over the outline so that the edge never mixes with nothing"""
    c, k = _down(c * ins[..., None], up), _down(ins.astype(float), up)
    out, have = np.where(k[..., None] > 0.01, c / np.maximum(k, .01)[..., None], 0), k > .01
    for _ in range(40):
        s, n = np.zeros_like(out), np.zeros(have.shape)
        for dy, dx in ((0, 1), (1, 0), (0, -1), (-1, 0), (1, 1), (-1, -1), (1, -1), (-1, 1)):
            q = np.roll(have, (dy, dx), (0, 1))
            s, n = s + np.roll(out, (dy, dx), (0, 1)) * q[..., None], n + q
        new = ~have & (n > 0)
        out[new], have = s[new] / n[new][..., None], have | new
    return out


def petal_edge(w=512, h=160, up=2):
    """the same petal from its edge: crumpled, bent like a bow, its underside in the shade of the fold"""
    W, H = w * up, h * up
    y, x = np.mgrid[0:H, 0:W]
    X, Y = (x + .5) / W * 1.6 - .8, .25 - (y + .5) / H * .5
    s = np.clip((X + .76) / 1.52, 0, 1)
    mid = .050 * np.sin((s * 1.16 - .12) * math.pi * 2 - 1.1) + .03
    wave = lambda f, seed: fbm(s * f, s * 0, seed) - .5                                                              # noqa: E731
    env = np.sin(np.clip(s, 0, 1) * math.pi) ** .50
    up_ = mid + .066 * env * (1 + 1.7 * wave(4, 3) + .45 * wave(11, 13))
    lo = mid - .080 * env * (1 + 1.6 * wave(3.5, 4) + .45 * wave(10, 14))
    d = np.minimum(np.minimum(up_ - Y, Y - lo), .75 * np.minimum(X + .76, .76 - X))
    t = np.clip((Y - lo) / np.maximum(up_ - lo, 1e-4), 0, 1)
    a = wash(X * 500, t * 100, [(-380, 60, 150, 36, 76), (-250, 70, 196, 54, 106), (-60, 75, 220, 84, 148), (120, 75, 232, 126, 186), (300, 70, 226, 112, 176), (370, 60, 206, 92, 156),
                                 (-380, 20, 116, 30, 62), (-240, 22, 150, 44, 88), (-60, 20, 176, 66, 122), (120, 18, 190, 84, 142), (300, 22, 176, 74, 132)], 70)
    fold = .40 + .55 * wave(3.1, 21) + .08 * np.sin(s * 8)                                                          # where the petal bends over, from the lower edge (0) to the upper (1)
    crumple = lambda o: fbm(s * 5 + Y * 6 + o, Y * 9 - s * 3 + o * .6, 22, 2)                                     # noqa: E731
    k = .85 * (crumple(0) - crumple(.22)) + .30 * (crumple(0) - .5)
    vein = lambda o: noise((Y - mid + o) * 150 + 3 * fbm(X * 5, Y * 5, 7), X * 2.6, 8) * .6 + noise((Y - mid + o) * 330, X * 4, 9) * .3                       # noqa: E731
    k += .24 * (vein(0) - vein(.004)) + .10 * (vein(0) - .45) - .42 * np.exp(-((t - fold) / .035) ** 2) * sstep(.08, .25, s) * sstep(.94, .75, s)
    k += -.40 * sstep(fold + .10, fold - .12, t) + .34 * np.exp(-((t - fold - .15) / .11) ** 2) * sstep(.04, .2, s) * sstep(.99, .8, s)
    k += .22 * np.exp(-(d / .007) ** 2) * (t > fold) - .22 * np.exp(-(d / .014) ** 2) * (t < fold)
    c = np.clip(_shade(a, k), 0, 1)
    return _pull(c, d > 0, up, w, h), _down(d, up)


def petal():
    im = np.zeros((512, 512, 4))
    for f, y in ((petal_open, 0), (petal_edge, 320)):
        c, d = f()
        im[y:y + len(c), :, :3], im[y:y + len(c), :, 3] = c, np.clip(.5 + d / .1, 0, 1)
    return Image.fromarray((np.clip(im, 0, 1) * 255 + .5).astype('u1'), 'RGBA')


# ==== the petals that burst where she stands ========================================================================================================
# 12 pictures, one a tick (6.5 .. 17.5 ticks after the cut): a dome of petals thrown up and out from her, first few, large and white, most of them at 11, then small,
# magenta, falling; a thin column of them over her head; needles of light. 512 px = 8 x 8 blocks a picture, her feet half a block over the lower edge.
B_PX, B_SIZE, B_N = 512, 8.0, 12
R_W, R_H = 512, 256                                                           # the ring: 3 pictures of 16 x 8 blocks, her feet in the middle of the lower edge
INKS = np.array([(255, 246, 251), (253, 214, 236), (247, 164, 212), (246, 146, 158), (214, 176, 240), (232, 96, 188)], float)
LATE = np.array([(246, 150, 200), (240, 96, 170), (232, 52, 132), (226, 44, 78), (190, 70, 190), (176, 26, 96)], float)


def leaf(n=9):
    """the outline of a small petal, x along it from -1 (its stem) to 1 (a shallow notch), y across"""
    x = np.concatenate([np.linspace(-1, .97, n), np.linspace(.97, -1, n)])
    y = np.sqrt(np.maximum(0, 1 - x ** 2)) * (.60 + .22 * x)
    y[n:] *= -1
    return np.vstack([np.stack([x, y], 1)[:n], [(.80, 0)], np.stack([x, y], 1)[n:]])


def burst():
    rng, up = np.random.default_rng(12), 2
    S, n = B_PX * up, 760
    px, cx, y0 = S / B_SIZE, S / 2, S - .5 * S / B_SIZE
    col = np.arange(n) < 90                                                  # the column over her head
    born = np.where(col, 4.2 + 4.5 * rng.random(n), 4.6 + 4.6 * rng.random(n) ** .8)
    az = rng.random(n) * 2 * math.pi
    el = np.where(col, np.radians(76 + 14 * rng.random(n)), np.arcsin(.02 + .97 * rng.random(n) ** 1.15))
    far = np.where(col, 3.6 + 3.8 * rng.random(n), 2.05 + .85 * rng.random(n) ** 1.4 + (rng.random(n) < .14) * 1.3 * rng.random(n))
    far *= np.where(col, 1, .90 + .50 * np.sin(el) ** 2)                     # higher than wide
    size = np.where(col, .13 + .14 * rng.random(n), .17 + .21 * rng.random(n) ** 1.7) * np.where(born < 5.9, 1.8, 1)
    ink, life = rng.choice(6, n, p=(.24, .26, .22, .11, .09, .08)), 4.8 + 3.8 * rng.random(n)
    spin, ph, sq, h0 = rng.normal(0, .22, n), rng.random(n) * 6.28, rng.random(n) * 6.28, .15 + .75 * rng.random(n)
    shape = leaf()
    sheet = Image.new('RGBA', (B_PX * 4, B_PX * 3))
    for k in range(B_N):
        u = 6.5 + k
        im = Image.new('RGBA', (S, S), (236, 120, 190, 0))
        d = ImageDraw.Draw(im)
        for i in np.argsort(np.sin(az)):
            dt = u - born[i]
            if dt <= 0 or dt > life[i]:
                continue
            r = far[i] * (1 - .82 * math.exp(-dt / 1.05))
            x, y = math.cos(az[i]) * math.cos(el[i]) * r, h0[i] + math.sin(el[i]) * r - .032 * max(0, dt - 2) ** 2
            if y < .03 + .55 * (ph[i] % 1) ** 2 * min(1, dt):                 # the reeds hide the lowest ones, not all along one line
                continue
            out = math.atan2(math.sin(el[i]), math.cos(az[i]) * math.cos(el[i]))
            an = out + (ph[i] % 1 - .5) * 1.1 + spin[i] * dt
            ln = size[i] * (1.12 - .05 * dt) * min(1, max(.25, (life[i] - dt) / 1.5)) * (1 + 1.1 * math.exp(-dt / .8))
            wd = size[i] * (.30 + .70 * abs(math.cos(sq[i] + .5 * dt))) * min(1, max(.3, (life[i] - dt) / 1.5))
            ax, ay = np.array([math.cos(an), math.sin(an)]), np.array([-math.sin(an), math.cos(an)])
            pts = np.array([x, y]) + (shape[:, :1] * ax * ln + shape[:, 1:] * ay * wd) * .5
            pts = np.stack([cx + pts[:, 0] * px, y0 - pts[:, 1] * px], 1)
            f = float(np.clip((u - 9.5) / 3.5, 0, 1))
            c = (INKS[ink[i]] * (1 - f) + LATE[ink[i]] * f) * (.86 + .20 * (ph[i] % 1)) * (1 - .30 * max(0, (u - 13) / 5))
            if math.sin(az[i]) < -.2:
                c = c * .80                                                   # the far side of the dome
            fill = lambda k: tuple(int(v) for v in np.clip(c * k + (k > 1) * 10, 0, 255)) + (255,)                     # noqa: E731
            d.polygon([tuple(p) for p in pts], fill=fill(.93))
            d.polygon([tuple(p) for p in pts[:len(shape) // 2 + 1]], fill=fill(1.07))
        q = np.random.default_rng(900)
        for i in range(20):                                                   # needles of light
            b, t, r1, ln = 6.6 + 3.6 * q.random(), q.random() * math.pi, 2.1 + 1.7 * q.random(), .30 + .55 * q.random()
            dt = u - b
            if 0 < dt < 2.4:
                r2, a, w = r1 + .55 * dt, int(255 * (1 - dt / 2.4)), .028 * px
                c0, s0 = math.cos(t), math.sin(t)
                p = [(r2, 0), (r2 + ln * .4, w), (r2 + ln, 0), (r2 + ln * .4, -w)]
                d.polygon([(cx + c0 * m * px - s0 * v, y0 - (.8 + s0 * m) * px - c0 * v) for m, v in p], fill=(255, 232, 246, a))
        im = _flung(im.resize((B_PX, B_PX), Image.LANCZOS), .16 * math.exp(-(u - 6.5) / 2.4), (B_PX / 2, B_PX - 80))
        light = float(np.interp(u, [6.5, 9, 12, 15], [.8, 1, .75, 0]))
        for blur, k_ in ((24, .55), (7, .60)):                                # a soft light of the petals themselves
            g = np.asarray(im.filter(ImageFilter.GaussianBlur(blur))).astype(float)
            g[..., 3] *= k_ * light
            g[..., 3] *= g[..., 3] > 6
            im = Image.alpha_composite(Image.fromarray(g.astype('u1'), 'RGBA'), im)
        sheet.paste(im, ((k % 4) * B_PX, k // 4 * B_PX))
    a = np.asarray(sheet).copy()
    a[a[..., 3] < 4] = 0
    q = Image.fromarray(a, 'RGBA').quantize(255, method=Image.Quantize.FASTOCTREE)                                         # a palette: a fifth of the size
    q.putpalette((q.palette.getdata()[1] + bytes(1020))[:1020] + bytes((255, 255, 255, 1)), 'RGBA')
    i = np.asarray(q).copy()
    i[255::256, 255::256] = 255                                                                                            # every glyph is as wide as its cell
    q2 = Image.fromarray(i, 'P')
    q2.putpalette(q.palette.getdata()[1], 'RGBA')
    return q2


def _flung(im, by, at, n=15):
    """the picture drawn along its way out from a point: what flies fast is a streak"""
    if by < .012:
        return im
    a = np.asarray(im).astype(float)
    a[..., :3] *= a[..., 3:] / 255
    im, s = [Image.fromarray(a[..., c].astype('f4'), 'F') for c in range(4)], np.zeros(a.shape)
    for i in range(n):
        z = 1 / (1 + by * (i / (n - 1) - .5))
        s += np.stack([c.transform(c.size, Image.Transform.AFFINE, (z, 0, at[0] * (1 - z), 0, z, at[1] * (1 - z)), Image.Resampling.BILINEAR) for c in im], -1) / n
    s[..., :3] *= 255 / np.maximum(s[..., 3:], 1)
    s[..., 3] = np.minimum(255, s[..., 3] * 1.25)                             # still thick enough to be seen
    return Image.fromarray(np.clip(s, 0, 255).astype('u1'), 'RGBA')


def ring():
    """violet lightning round her, closing in (the light outside of it is in cs1_cut: a glyph covers what is behind it, haze would show its outline)"""
    out = Image.new('RGBA', (R_W, R_H * 3))
    y, x = np.mgrid[0:R_H, 0:R_W]
    X, Y = (x + .5) / R_W * 16 - 8, 8 - (y + .5) / R_H * 8
    for k, (rad, amp) in enumerate(((5.6, .85), (4.9, 1.0), (3.5, .60))):
        t, r = np.arctan2(Y, X), np.hypot(X, Y)
        q = np.random.default_rng(31 + k)
        m = 40
        a = np.linspace(-.05, math.pi + .05, m)
        jag = rad * (1 + .05 * np.cumsum(q.normal(0, .35, m)) / 3 + q.normal(0, .022, m))
        edge = np.interp(t, a, jag)
        d = np.abs(r - edge) / 1.1
        thin = .6 + .4 * noise(t * 9, t * 0 + k, 91)
        line = np.exp(-(d / .045) ** 2) * thin
        soft = np.exp(-(d / .13) ** 1.2)
        al = np.clip(.95 * line + .42 * soft * thin, 0, 1) * amp
        w = np.clip(line * 1.3, 0, 1)[..., None]
        c = np.array([150, 104, 196.]) * (1 - w) + np.array([236, 206, 252.]) * w
        a4 = np.concatenate([c, (al * 255)[..., None]], 2)
        a4[a4[..., 3] < 3] = 0
        a4[255, 255::256] = np.where(a4[255, 255::256, 3:] == 0, (255, 255, 255, 1), a4[255, 255::256])
        out.paste(Image.fromarray(a4.astype('u1'), 'RGBA'), (0, k * R_H))
    return out


def phase_font():
    """the glyphs: E000 + 4 k .. = picture k of the burst (two over the line, two under it), E100 + 2 k .. = picture k of the ring (over the line);
    E0FE steps one unit back (the gap a glyph leaves), E0FF goes back to the start of the row"""
    top, low = [], []
    for row in range(3):
        ks = [row * 4 + c for c in range(4)]
        a, b = (''.join(chr(0xE000 + 4 * k + j) + chr(0xE001 + 4 * k + j) for k in ks) for j in (0, 2))
        top += [a, '\0' * 8]
        low += ['\0' * 8, b]
    u = lambda name, h, asc, chars: {'type': 'bitmap', 'file': f'rlk:font/phase/{name}.png', 'height': h, 'ascent': asc, 'chars': chars}      # noqa: E731
    return json.dumps({'providers': [{'type': 'space', 'advances': {'\ue0fe': -1, '\ue0ff': -321}}, u('burst', 160, 160, top), u('burst', 160, 0, low),
                                     u('ring', 320, 320, [chr(0xE100 + 2 * k) + chr(0xE101 + 2 * k) for k in range(3)])]}, indent=1) + '\n'


BACK = dict(size=(480, 270))
EFFECTS = {
    'cs1_petal': dict(clock=40, catch=40, tex={'Petal': 'petal'}, more={'Back': 'back'}, note='cs1 604 .. 650: the petal before the picture', pre=[
        dict(frag='cs1_back_a', out='half', **BACK), dict(frag='cs1_back_b', out='back', keep='back_old', more={'Half': 'half', 'Old': 'back_old'}, **BACK)]),
    'cs1_cut': dict(depth=True, clock=40, catch=40, tex={'Petal': 'petal'}, note='cs1 650 .. 698: the cut, the two halves, the red wave'),
}
TEXTURES = {'petal': 'petal.png'}                                                # painted by petal() above: run this file after a change
FILES = {'font/phase.json': phase_font, 'textures/font/phase/burst.png': burst, 'textures/font/phase/ring.png': ring}


if __name__ == '__main__':
    petal().save((sys.argv[1] if len(sys.argv) > 1 else str(HERE)) + '/petal.png', optimize=True)
