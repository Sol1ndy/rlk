"""The pictures of the story's effects: the glyphs of the font rlk:op. Everything is drawn from formulas (numpy, the hash noise of tools/skill_fx_paint.py), so the same source gives
the same bytes. Two facts of the client's text shader: a texel under alpha 0.1 is thrown away (a soft edge ends in grain, not in a ramp), and it lays pictures over each other,
it does not add them up (light has to be nearly opaque where it is bright).

PICS: picture -> (width, height in texels, painter(w, h) -> rows x columns x 4 bytes). 256 texels a side at most.
"""
import math

import numpy as np

import skill_fx_paint as SP
from . import card as C

CORE, FLESH, SHADE = (1.00, 0.96, 1.00), (0.72, 0.50, 1.00), (0.13, 0.08, 0.26)      # the only colours of the lightning
VIOLET = ((0.0, (0x7E, 0x52, 0xDC)), (0.35, (0xB0, 0x84, 0xFF)), (0.7, (0xE4, 0xD2, 0xFF)), (1.0, (0xFF, 0xF8, 0xFF)))
WATER = ((0.0, (0x4E, 0x8E, 0xAE)), (0.4, (0x9C, 0xCC, 0xDE)), (0.75, (0xDC, 0xF2, 0xF8)), (1.0, (0xFF, 0xFF, 0xFF)))
GRAIN = 0.34
PICS = {}
CP0 = 0xE000
AT = [None]                                                   # the next free character of a file of its own (block)


def block(first):
    """the pictures of the file that says this get the characters from `first` on (they are drawn after the table below is made)"""
    AT[0] = first


def keep(name, *p):
    PICS[name] = p
    if AT[0]:
        C.CP[name], C.CELLS[name] = chr(AT[0]), p[:2]
        AT[0] += 1


def pic(name, w, h=None):
    def deco(f):
        keep(name, w, h or w, f)
        return f
    return deco


def many(stem, n, w, h=None):
    """n pictures <stem>_0 ...: painter(k, w, h)"""
    def deco(f):
        for k in range(n):
            keep(f'{stem}_{k}', w, h or w, lambda w, h, k=k: f(k, w, h))
        return f
    return deco


def sides(stem, n, w, h=None):
    """n pictures for the right (<stem>r_0 ...) and the same mirrored for the left (<stem>l_0 ...)"""
    def deco(f):
        for k in range(n):
            keep(f'{stem}r_{k}', w, h or w, lambda w, h, k=k: f(k, w, h))
            keep(f'{stem}l_{k}', w, h or w, lambda w, h, k=k: f(k, w, h)[:, ::-1].copy())
        return f
    return deco


def grid(w, h, sx=1.0, sy=1.0):
    """x to the right and y up over the cell, from -sx to sx and from -sy to sy"""
    return np.meshgrid(((np.arange(w) + 0.5) / w * 2 - 1) * sx, -((np.arange(h) + 0.5) / h * 2 - 1) * sy)


def mix(a, b, t):
    return np.asarray(a) + (np.asarray(b) - np.asarray(a)) * np.asarray(t)[..., None]


def rgba(rgb, a, seed, grain=GRAIN):
    """colour (0 .. 1) and alpha -> bytes; what is fainter than `grain` thins out into fewer and fewer texels of that alpha"""
    a = np.clip(a, 0, 1)
    h, w = a.shape
    a = np.where(a >= grain, a, np.where(SP.blue(seed, h, w) < a / grain, grain, 0.0))
    out = np.zeros((h, w, 4), np.uint8)
    out[..., :3] = np.clip(np.round(np.broadcast_to(np.asarray(rgb, float), (h, w, 3)) * 51) * 5, 0, 255)
    out[..., 3] = np.round(np.round(a * 31) / 31 * 255)
    out[out[..., 3] == 0] = 0
    return out


def canvas(w, h, seed, ramp=VIOLET):
    cv = SP.Canvas(w, h, seed)
    cv.ramp = ramp
    return cv


def flesh(cv, halo=0.0):
    """lightning is violet: a rim of one texel round every white line of the canvas; halo: how strong a second one is"""
    line = np.where(cv.t > 0.55, cv.a, 0.0)

    def fat(m):
        q = np.pad(m, 1)
        return np.maximum.reduce([m, q[:-2, 1:-1], q[2:, 1:-1], q[1:-1, :-2], q[1:-1, 2:], 0.6 * q[:-2, :-2], 0.6 * q[2:, 2:], 0.6 * q[:-2, 2:], 0.6 * q[2:, :-2]])
    one = fat(line)
    rim = np.maximum(0.9 * one, halo * fat(one)) * (1 - line)
    a = 1 - (1 - cv.a) * (1 - rim)
    cv.t = np.where(rim > 0.02, (cv.t * cv.a * (1 - rim) + 0.32 * rim) / np.maximum(1e-6, a), cv.t)
    cv.a = a
    return cv


def fbm(seed, x, y, n=4, wrap=0):
    """soft noise 0 .. 1 of n octaves; wrap: periodic in x with that many lattice steps"""
    s, a, t = 0.0, 0.5, 0.0
    for i in range(n):
        s = s + a * SP.value(seed + i, x * 2 ** i + (0 if wrap else 50), y * 2 ** i + 50, wrap * 2 ** i)
        t += a
        a *= 0.5
    return s / t


# ---------------------------------------------------------------------------------------------------------------- lightning
@many('bolt', 4, 64, 256)
def _bolt(k, w, h):
    rnd = SP.Rng(700 + 13 * k)
    cv = canvas(w, h, 700 + k)
    pts = SP.jag((w * rnd(0.3, 0.7), 0), (w / 2, h - 1), 0.11, rnd, 6)
    pts = [(min(w - 7, max(7, x)), y) for x, y in pts]
    for _ in range(5):                                        # side strands: down and away
        i = int(rnd(0.12, 0.72) * len(pts))
        x, y = pts[i]
        g = 1 if rnd() < 0.5 else -1
        ln = rnd(26, 72)
        q = SP.jag((x, y), (min(w - 2, max(2, x + g * ln * rnd(0.3, 0.6))), y + ln), 0.18, rnd, 4)
        cv.stroke(q, [0.75 * (1 - j / (len(q) - 1)) + 0.18 for j in range(len(q))], 0.9, 0.8, 1.4, 0.2)
    cv.stroke(pts, [1.3 + 0.35 * math.sin(j * 0.7 + k) for j in range(len(pts))], 1, 1, 2.7, 0.34)
    flesh(cv)
    cv.a *= SP.sstep(0, 46, cv.y) * np.where(cv.n < SP.sstep(-6, 60, cv.y), 1, 0)
    return cv.rgba()


@sides('fork', 3, 96, 160)
def _fork(k, w, h):
    """from the top corner at the bolt down to the ground at the far lower corner"""
    rnd = SP.Rng(740 + 17 * k)
    cv = canvas(w, h, 740 + k)
    pts = SP.jag((3, 3), (w * rnd(0.6, 0.9), h - 2), 0.15, rnd, 5)
    SP.bolt(cv, pts, 0.85, 0.55, rnd, 3, 34, 1.7, 1, 0.98, 0.26)
    return flesh(cv).rgba()


@many('arc', 6, 96)
def _arc(k, w, h):
    rnd = SP.Rng(760 + 7 * k)
    cv = canvas(w, h, 760 + k)
    for i in range(2 + k % 2):
        a, r = rnd(0, 6.283), rnd(10, 26)
        b = a + rnd(1.0, 2.4)
        p, q = (w / 2 + r * math.cos(a), h / 2 + r * math.sin(a)), (w / 2 + r * 1.5 * math.cos(b), h / 2 + r * 1.5 * math.sin(b))
        SP.bolt(cv, SP.jag(p, q, 0.22, rnd, 4), 0.85, 0.45, rnd, 1, 14, 1.4, 1, 0.98, 0.24, tips=0.2)
    for i in range(5):
        a, r = rnd(0, 6.283), rnd(18, 44)
        cv.stroke([(w / 2 + r * math.cos(a), h / 2 + r * math.sin(a)), (w / 2 + (r + rnd(2, 7)) * math.cos(a + 0.1), h / 2 + (r + 5) * math.sin(a + 0.1))], [0.8, 0.3], 0.95, 0.9)
    return flesh(cv).rgba()


@many('wrist', 8, 128)
def _wrist(k, w, h):
    """threads that lie round a wrist: broken half turns seen a little from above, no two alike"""
    rnd = SP.Rng(800 + 11 * k)
    cv = canvas(w, h, 800 + k)
    tilt = rnd(-0.55, 0.55)
    c, s = math.cos(tilt), math.sin(tilt)
    for i in range(3 if k % 3 == 0 else 2):
        a0, n, span = rnd(0, 6.283), 8, rnd(2.0, 4.4)
        rx, ry, dy = rnd(24, 38), rnd(9, 17), rnd(-15, 15)
        ring = [(rx * rnd(0.86, 1.14) * math.cos(a0 + span * j / n), ry * rnd(0.7, 1.3) * math.sin(a0 + span * j / n) + dy) for j in range(n + 1)]
        ring = [(w / 2 + x * c - y * s, h / 2 + x * s + y * c) for x, y in ring]
        pts = [ring[0]]
        for a, b in zip(ring, ring[1:]):
            pts += SP.jag(a, b, 0.2, rnd, 2)[1:]
        SP.bolt(cv, pts, 1.0 - 0.2 * i, 0.55, rnd, 1 if i else 2, 16, 1.2, 1, 1.0 - 0.10 * i, 0.16, tips=0.22)
    return flesh(cv, 0.35).rgba()


@many('clash', 4, 160, 96)
def _clash(k, w, h):
    """to the right along the blade: sparks ground off in narrow bundles, most of them one way, each a thin line with a hot head; a short bent light where the two touch"""
    rnd = SP.Rng(820 + 5 * k)
    cv = canvas(w, h, 820 + k)
    ox, oy = w * 0.40, h / 2
    for i, (g, n, far) in enumerate(((1, 13, 92), (1, 8, 64), (-1, 7, 54))):
        base, wide = rnd(-0.34, 0.34), rnd(0.05, 0.13)
        for _ in range(n):
            a = base + (rnd() + rnd() + rnd() - 1.5) * wide * 1.6
            r1 = far * rnd(0.25, 1.0)
            r0 = max(3.0, r1 - rnd(6, 34))
            at = lambda r, a=a, g=g: (ox + g * r * math.cos(a), oy - r * math.sin(a) + r * r / 700)
            cv.stroke([at(r0), at((r0 + r1) / 2), at(r1)], [0.2, 0.55, rnd(0.7, 1.15)], 1, rnd(0.72, 1))
    for _ in range(9):
        a, r = rnd(0, 6.283), rnd(10, 46)
        cv.dot(ox + r * math.cos(a), oy + 0.7 * r * math.sin(a), rnd(1.2, 2.2), 1.2, a, 1, rnd(0.7, 1))
    SP.bolt(cv, SP.jag((ox - rnd(12, 26), oy + rnd(-4, 4)), (ox + rnd(14, 34), oy + rnd(-4, 4)), 0.16, rnd, 4), 1.7, 0.7, rnd, 2, 20, 2.0, 1, 1, 0.3, tips=0.25)
    return flesh(cv).rgba()


CRACKS = ((861, ((2.85, 0, 74, 2.1, 3), (3.75, 0, 40, 1.1, 1), (2.1, 0, 50, 1.5, 2), (0.25, 0, 30, 0.8, 0), (4.9, 0, 60, 1.2, 2))),       # seed, (angle, from, to, half its width, twigs) ...
          (865, ((3.3, 4, 70, 1.5, 3), (2.5, 0, 50, 1.1, 2), (4.4, 6, 36, 0.8, 1), (5.6, 0, 56, 0.9, 2))),
          (869, ((3.4, 30, 72, 0.9, 2), (2.2, 30, 58, 0.7, 1), (5.1, 20, 50, 0.8, 1))))


@many('crack', 3, 160)
def _crack(k, w, h):
    """lightning that breaks out of one point, three times, each time another way: far to the left and into the ground, little to the right (a star has arms all round); the last is only what is left of it"""
    seed, ways = CRACKS[k]
    rnd = SP.Rng(seed)
    cv = canvas(w, h, seed)
    for a, r0, r1, wide, twigs in ways:
        p, q = ((w / 2 + r * math.cos(a), h / 2 + r * math.sin(a)) for r in (r0, r1))
        SP.bolt(cv, SP.jag(p, q, 0.24, rnd, 5), wide, 0.3, rnd, twigs, r1 * 0.5, 1.8, 1, 0.98, 0.24, tips=0.12 if k == 2 else 0)
    return flesh(cv, 0.3 * (k == 0)).rgba()


# ---------------------------------------------------------------------------------------------------------------- light and haze
@pic('pillar', 48, 256)
def _pillar(w, h):
    """uneven shafts side by side, not one smooth tube; thinner towards the sky"""
    x, y = grid(w, h)
    n = 0.55 * SP.value(860, x * 5 + 30, y * 1.3 + 30) + 0.45 * SP.value(861, x * 13 + 30, y * 2.6 + 30)
    side = 0.62 + 0.38 * SP.value(862, np.sign(x) * 3 + 30, y * 4 + 30)
    a = np.clip(1.0 - np.abs(x) / side, 0, 1) ** 0.9 * (0.30 + 0.95 * SP.sstep(0.25, 0.75, n)) * SP.sstep(1.0, 0.1, y)
    return rgba(mix((0.66, 0.50, 0.98), (0.95, 0.90, 1.0), SP.sstep(0.35, 0.95, a)), a, 860, 0.3)


@many('pool', 2, 128)
def _pool(k, w, h):
    """light on water: patches torn by the ripples, brightest in the middle"""
    x, y = grid(w, h)
    u, v = np.cos(np.arctan2(y, x)), np.sin(np.arctan2(y, x))
    n = fbm(866 + 9 * k, x * 4.5, y * 4.5, 4)
    d = np.hypot(x, y) / (0.55 + 0.45 * SP.value(870 + k, u * 2.2 + 30, v * 2.2 + 30))
    a = np.clip(1.05 - d, 0, 1) ** 0.6 * SP.sstep(0.40, 0.56, n + 0.24 * (1 - d))
    return rgba(mix((0.66, 0.50, 1.0), CORE, SP.sstep(0.62, 0.1, d + 0.5 * (0.5 - n))), a, 866 + k, 0.45)


@pic('spot', 64)
def _spot(w, h):
    """a burst of light with a torn edge"""
    x, y = grid(w, h)
    th = np.arctan2(y, x)
    d = np.hypot(x, y) / (0.50 + 0.50 * (0.55 * SP.value(876, np.cos(th) * 1.6 + 20, np.sin(th) * 1.6 + 20) + 0.45 * SP.value(878, np.cos(th) * 7 + 20, np.sin(th) * 7 + 20)))
    return rgba(mix(FLESH, CORE, SP.sstep(1.0, 0.75, d)), np.clip(3.2 * (1 - d), 0, 1), 876, 0.4)


@many('creep', 2, 192)
def _creep(k, w, h):
    """seen from above: mist that crawls outwards over the water, drawn out into curling shreds, fewer and fewer of them the farther out"""
    x, y = grid(w, h)
    r = np.hypot(x, y)
    px, py = x + 0.55 * (fbm(880 + k, x * 1.9, y * 1.9, 3) - 0.5), y + 0.55 * (fbm(884 + k, x * 1.9, y * 1.9, 3) - 0.5)
    n = fbm(888 + 7 * k, px * 3.4, py * 3.4, 4)
    shred = np.clip(1 - np.abs(fbm(892 + 7 * k, px * 2.6, py * 2.6, 3) - 0.5) / 0.13, 0, 1)
    t = 0.20 + 0.36 * np.clip(r + 0.6 * (fbm(896 + k, x * 1.7, y * 1.7, 2) - 0.5), 0, 1.5) ** 1.2
    a = SP.sstep(t, t + 0.34, 0.55 * n + 0.45 * shred) * SP.sstep(1.0, 0.86, r)
    return rgba(mix((0.58, 0.50, 0.90), (0.95, 0.93, 1.0), SP.sstep(0.3, 0.9, a)), 0.9 * a, 880 + k, 0.36)


@many('wisp', 3, 224, 40)
def _wisp(k, w, h):
    """low mist from the side: a long flat bank that lies on the ground, its upper edge drawn out"""
    x, y = grid(w, h)
    top = -0.75 + 1.7 * fbm(904 + 9 * k, x * 2.6, 0 * x + 5, 3) * np.clip(1.1 - x * x, 0, 1)
    n = fbm(900 + 9 * k, x * 3.0 + 0.8 * y, y * 0.8, 4)
    a = SP.sstep(0.55, -0.35, y - top) * SP.sstep(1.0, 0.55, np.abs(x)) * (0.45 + 0.75 * SP.sstep(0.25, 0.70, n))
    return rgba(mix((0.60, 0.54, 0.88), (0.95, 0.93, 1.0), SP.sstep(0.35, 0.75, n)), a, 900 + k, 0.42)


@many('far', 2, 256, 128)
def _far(k, w, h):
    """violet in the haze over far hills, low and wide, lying in uneven banks; its colour goes over into that of the day sky before it ends, so that it has no edge. 1: something flares up inside it"""
    x, y = grid(w, h)
    v = (y + 1) / 2
    n = fbm(910, x * 2.2, y * 2.6, 4)
    bank = fbm(915, x * 1.1, y * 4.2, 3)
    d = np.hypot(x * (0.92 + 0.3 * (n - 0.5)), np.maximum(0, v - 0.40) * 1.60)                        # (the hills hide the lower part, and what stands before them shall not turn violet)
    a = np.clip(1.0 - d, 0, 1) ** 1.15 * (0.82 + 0.66 * (bank - 0.35)) * (0.76 + 0.56 * n) * (0.62 + 0.38 * SP.sstep(0.18, 0.42, v))
    rgb = mix((0.56, 0.61, 0.98), (0.70, 0.45, 0.97), SP.sstep(0.05, 0.55, a))
    if k:
        q = np.hypot((x + 0.04 - 0.25 * (n - 0.5)) / 0.46, (v - 0.48) / 0.32)
        f = np.clip(1.15 - q, 0, 1) * SP.sstep(0.30, 0.60, fbm(918, x * 4, y * 3.0, 4))
        a, rgb = np.maximum(a, 0.95 * f), mix(rgb, (0.93, 0.85, 1.0), np.clip(1.1 * f, 0, 1))
    return rgba(rgb, a, 910, 0.02)


# ---------------------------------------------------------------------------------------------------------------- water
@many('ring', 3, 128)
def _ring(k, w, h):
    """a ring on water: a pale crest, a dark trough inside it, broken where the light does not catch it"""
    x, y = grid(w, h)
    d, th = np.hypot(x, y), np.arctan2(y, x)
    u, v = np.cos(th), np.sin(th)
    rad = 0.86 + 0.055 * (SP.value(920, u * 1.6 + 10, v * 1.6 + 10) - 0.5) + 0.02 * (SP.value(921, u * 5 + 10, v * 5 + 10) - 0.5)
    thick = (0.034, 0.022, 0.016)[k] * (0.6 + 0.8 * SP.value(922, u * 2.4 + 20, v * 2.4 + 20))
    lit = SP.sstep((0.06, 0.24, 0.42)[k], (0.34, 0.56, 0.74)[k], SP.value(925 + k, u * 2.6 + 30, v * 2.6 + 30))
    crest = np.clip(1.5 - np.abs(d - rad) / thick, 0, 1) * lit
    trough = np.clip(1.4 - np.abs(d - rad + 2.4 * thick) / (1.3 * thick), 0, 1) * (0.35 + 0.65 * lit)
    a = np.maximum((0.95, 0.85, 0.7)[k] * crest, (0.5, 0.42, 0.34)[k] * trough)
    return rgba(np.where((crest > 0.3)[..., None], (0.93, 0.985, 1.0), (0.10, 0.30, 0.42)), a, 920 + k, 0.34)


def water(w, h, seed, jets, grow, holes, fall):
    """water thrown up from the lower edge of the cell. jets: [(x, lean, height, half width in texels)]: bent tongues with a heavy head that melt into one sheet below;
    grow: how much of its height a tongue has reached; holes 0 .. 1: how far the sheet is torn; fall 0 .. 1: how far the drops at its lip have flown on and down again"""
    x, y = np.meshgrid(np.arange(w) + 0.5, h - np.arange(h) - 0.5)
    rnd = SP.Rng(seed)
    x = x + 7 * (fbm(seed + 40, x * 0.05, y * 0.06, 3) - 0.5) * SP.sstep(0, 30, y)                      # nothing in it is straight
    n = fbm(seed, x * 0.085, y * 0.05 - 1.4 * fall, 4)
    d = 3.0 + 10 * SP.value(seed + 9, x * 0.11, 0 * x + 5) * (1 - 0.6 * fall) - y                      # how deep in the water a texel lies: first the foam at the foot
    d = np.where(np.minimum(x, w - x) < 4, -1, d)
    sheet = np.zeros((h, w))
    mid = lambda x0, lean, hj, v: x0 + lean * hj * (0.55 * v + 0.75 * v * v)
    for x0, lean, hj, half in jets:
        hj = hj * grow
        u = np.clip(y / hj, 0, 1)
        far = np.abs(x - mid(x0, lean, hj, u))
        body = half * (0.45 + 0.55 * grow) * (0.30 + 0.70 * (1 - u) ** 1.3 + 0.34 * np.exp(-((u - 0.86) / 0.09) ** 2)) * np.clip((1 - u) / 0.07, 0, 1) ** 0.5
        d = np.maximum(d, np.where(y < hj, body * (0.45 + 1.1 * n) - far, -9))
        sheet = np.maximum(sheet, hj * np.exp(-(far / (1.9 * half + 3)) ** 2))
    d = np.maximum(d, (0.30 + 0.62 * SP.value(seed + 11, x * 0.13, y * 0.02 + 7)) * sheet * (1 - 0.35 * fall) - y)
    u = y / np.maximum(sheet.max(axis=0), 8)[None, :]
    k = 0.60 * holes + 0.26 * holes * u
    torn = SP.sstep(k - 0.08, k + 0.02, fbm(seed + 20, x * 0.15, y * 0.09 - 2 * fall, 3)) if holes else 1.0
    lit = np.exp(-(np.maximum(d, 0) / 2.0) ** 2)                                                      # the rims are white, the thick of it shows the colour of the water
    tone = np.clip(0.10 + 0.80 * fbm(seed + 30, x * 0.22, y * 0.05 + 3, 2) * (0.7 + 0.5 * np.clip(u, 0, 1)) + 0.60 * lit + 0.35 * SP.sstep(12, 0, y), 0, 1)
    cv = canvas(w, h, seed, WATER)
    cv.over(np.clip(d + 0.5, 0, 1) * torn * (0.96 - 0.25 * fall), tone)
    for x0, lean, hj, half in jets:                           # the drops: from the lip on, each its own way
        for _ in range(4):
            v = rnd(0.70, 1.0) * grow + rnd(0.04, 0.20) + 0.14 * fall
            q = rnd(1.2, 3.8) * (1 - 0.35 * fall)
            cv.dot(mid(x0, lean, hj, min(v, 1.15)) + rnd(-1, 1) * (4 + 12 * fall), h - v * hj + (0.40 * fall * fall + 0.1 * fall) * hj, q, q * rnd(0.7, 1.2), rnd(0, 3), 0.95 - 0.2 * fall, rnd(0.55, 1))
    return cv.rgba()


def tongues(seed, n, x0, x1, high, lean, half):
    """n tongues between x0 and x1, the highest in the middle; lean: how far the outer ones bend outwards"""
    rnd = SP.Rng(seed)
    out = []
    for i in range(n):
        u = (i + rnd(0.1, 0.9)) / n * 2 - 1
        out.append((x0 + (x1 - x0) * (u + 1) / 2, lean * u + rnd(-0.09, 0.09), high * rnd(0.42, 1.0) * (1 - 0.45 * u * u), half * rnd(0.55, 1.25)))
    return out


GROW, TORN, FALL = (0.42, 0.84, 1.0, 0.98, 0.86), (0.0, 0.20, 0.44, 0.68, 0.88), (0.0, 0.08, 0.3, 0.65, 1.0)


@sides('splash', 5, 144)
def _splash(k, w, h):
    """a burst from the side: tongues out of one foot, highest at 2, torn and falling at 3 and 4"""
    return water(w, h, 930, tongues(931, 15, w * 0.34, w * 0.66, 132, 0.42, 8.5), GROW[k], TORN[k], FALL[k])


@sides('wall', 4, 192, 112)
def _wall(k, w, h):
    """a stretch of the wall of water beside something that flies past (r: to the right); its ends run out, so that the next stretch joins"""
    j = [(x, -0.30 + 0.12 * math.sin(i), hj * math.sin(math.pi * min(1, max(0.12, x / w))) ** 0.5, hw) for i, (x, _l, hj, hw) in enumerate(tongues(951, 19, 14, w - 6, 100, 0, 7.5))]
    return water(w, h, 950, j, GROW[k + 1] if k else 0.5, TORN[k + 1] if k else 0.05, FALL[k + 1] if k else 0.0)


def lace(seed, x, y, f):
    """foam as it lies on water: bubbles of every size pressed together, 1 where they meet, 0 in the middle of one"""
    px, py = x + 0.9 / f * (fbm(seed, x * f * 0.5, y * f * 0.5, 3) - 0.5), y + 0.9 / f * (fbm(seed + 3, x * f * 0.5, y * f * 0.5, 3) - 0.5)

    def net(s, g):
        u, v = px * g + 50, py * g + 50
        near, next_ = np.full(x.shape, 9.0), np.full(x.shape, 9.0)
        for i in (-1, 0, 1):
            for j in (-1, 0, 1):
                a, b = np.floor(u) + i, np.floor(v) + j
                d = np.hypot(a + SP.value(s, a, b) - u, b + SP.value(s + 1, a, b) - v)
                near, next_ = np.minimum(near, d), np.where(d < near, near, np.minimum(next_, d))
        return np.clip(1 - (next_ - near) / 0.55, 0, 1)
    return np.maximum(net(seed + 6, f), 0.85 * net(seed + 8, 2.3 * f))


@pic('trail', 160, 128)
def _trail(w, h):
    """seen from above: the water where the thing has passed: a torn band of foam on either side, lumpy outside, running out into threads inside, a few long shreds between them; its two ends run out"""
    x, y = grid(w, h)
    m = np.abs(x) + 0.16 * (fbm(964, x + 5, y * 2.5, 3) - 0.5) + 0.20 * (fbm(965, x * 6, y * 5, 3) - 0.5)
    much = 0.86 * SP.sstep(0.42, 0.80, m) + 0.42 * SP.sstep(0.9, 0.4, m) * SP.sstep(0.46, 0.66, fbm(961, x * 3.4, y * 0.9, 3))
    n = lace(960, x, y * 0.42, 5.0)
    a = SP.sstep(1.0 - much, 1.20 - much, n) * SP.sstep(0.92, 0.86, m) * SP.sstep(1.0, 0.7, np.abs(y))
    return rgba(mix((0.62, 0.84, 0.93), (1, 1, 1), SP.sstep(0.25, 0.8, a * much + 0.2 * n)), 0.9 * a, 960, 0.4)


@many('foam', 2, 144)
def _foam(k, w, h):
    """seen from above: foam where something heavy went in: thick, with holes; then a wreath that thins out inwards"""
    x, y = grid(w, h)
    th = np.arctan2(y, x)
    d = np.hypot(x, y) / (0.66 + 0.34 * SP.value(975, np.cos(th) * 1.6 + 9, np.sin(th) * 1.6 + 9)) + 0.34 * (fbm(976, x * 4.5, y * 4.5, 4) - 0.5)
    much = (0.93 - 0.25 * fbm(978, x * 2.6, y * 2.6, 3)) if k == 0 else 0.14 + 0.68 * SP.sstep(0.35, 0.80, d) - 0.30 * SP.sstep(0.42, 0.66, fbm(979, x * 2.2, y * 2.2, 3))
    n = lace(970 + 9 * k, x, y, (3.6, 4.4)[k])
    a = SP.sstep(1.0 - much, 1.20 - much, n) * SP.sstep(0.92, 0.84, d)
    return rgba(mix((0.66, 0.87, 0.95), (1, 1, 1), SP.sstep(0.2, 0.8, a * much + 0.2 * n)), (0.94, 0.85)[k] * a, 970 + k, 0.4)


# ---------------------------------------------------------------------------------------------------------------- dust and smoke
def billow(w, h, seed, balls, dark, pale, relief, dens, torn):
    """a rolling cloud: balls [(x, y, radius)] in cell units (-1 .. 1, y scaled like x) of soft stuff, eaten into by lumps of every size, lit from above (relief: how hard); torn 0 .. 1: how
    far it has come apart"""
    q = h / w
    X, Y = grid(w, h, 1, q)

    def thick(x, y):
        px, py = x + 0.30 * (fbm(seed, x * 2.6, y * 2.6, 3) - 0.5), y + 0.30 * (fbm(seed + 5, x * 2.6, y * 2.6, 3) - 0.5)
        m = np.zeros(x.shape)
        for bx, by, r in balls:
            m = np.maximum(m, np.clip(1 - np.hypot(px - bx, py - by) / (1.25 * r), 0, 1))
        return m + 0.95 * (fbm(seed + 10, x * 3.6, y * 3.6, 5) - 0.5) * SP.sstep(0, 0.3, m)
    m = thick(X, Y)
    lit = m - thick(X - 0.03, Y + 0.075)                                                              # what lies above it, towards the light
    a = SP.sstep(0.10 + 0.42 * torn, 0.52 + 0.34 * torn, m)
    return rgba(mix(dark, pale, np.clip(0.42 + relief * lit + 0.22 * Y / q, 0, 1) ** 1.15), dens * a, seed)


def cluster(seed, n, spread, r0, r1, flat=1.0):
    """balls round the middle, the big ones inside"""
    rnd = SP.Rng(seed)
    out = []
    for i in range(n):
        u = (i + 0.5) / n
        a, d = rnd(0, 6.283), u ** 0.6
        out.append((spread * d * math.cos(a), spread * d * math.sin(a) * flat, r1 + (r0 - r1) * (1 - u) * rnd(0.7, 1.1)))
    return out


def grown(balls, out, r, turn_=0.0, up=0.0):
    c, s = math.cos(turn_), math.sin(turn_)
    return [((x * c - y * s) * out, (x * s + y * c) * out + up, b * r) for x, y, b in balls]


EARTHY, SOOTY = ((0.36, 0.30, 0.22), (0.76, 0.69, 0.56)), ((0.030, 0.024, 0.045), (0.27, 0.23, 0.33))
OPEN = ((0.62, 1.10), (0.86, 1.06), (1.02, 0.98), (1.14, 0.86))                                         # picture by picture: how far the balls have moved out, how big they are


@sides('smoke', 4, 144)
def _smoke(k, w, h):
    return billow(w, h, 980, grown(cluster(981, 16, 0.66, 0.56, 0.26), *OPEN[k], -0.22 * k), *SOOTY, 1.45, (1.0, 0.98, 0.92, 0.8)[k], (0.0, 0.16, 0.36, 0.56)[k])


@sides('dust', 4, 144)
def _dust(k, w, h):
    return billow(w, h, 990, grown(cluster(993, 16, 0.66, 0.54, 0.26), *OPEN[k], 0.2 * k), *EARTHY, 0.75, (0.80, 0.72, 0.60, 0.50)[k], (0.0, 0.12, 0.30, 0.50)[k])


# ---------------------------------------------------------------------------------------------------------------- splinters
@many('shard', 3, 48)
def _shard(k, w, h):
    """a splinter of the broken air: a three-cornered pane, clear, with one bright and one dark edge"""
    x, y = grid(w, h)
    P3 = (((-0.8, -0.5), (0.9, -0.7), (0.1, 0.9)), ((-0.5, -0.9), (0.6, -0.2), (-0.2, 0.9)), ((-0.9, 0.1), (0.8, -0.5), (0.5, 0.6)))[k]
    e = []
    for (x0, y0), (x1, y1) in zip(P3, P3[1:] + P3[:1]):
        dx, dy = x1 - x0, y1 - y0
        e.append(((x - x0) * -dy + (y - y0) * dx) / math.hypot(dx, dy))
    d = np.minimum(np.minimum(e[0], e[1]), e[2])
    edge = d < 0.055
    rgb = np.where(edge[..., None], np.where((e[k % 3] < 0.055)[..., None], (0.10, 0.10, 0.20), (0.95, 0.98, 1.0)), mix((0.55, 0.68, 0.84), (0.86, 0.93, 1.0), 0.5 + 0.5 * x))
    return rgba(rgb, np.where(d < 0, 0, np.where(edge, 0.80, 0.34)), 1060, 0.2)


# ----------------------------------------------------------------------------------------------------------------
for _i, _n in enumerate(PICS):
    C.CP[_n], C.CELLS[_n] = chr(CP0 + _i if _n[:5] != 'wrist' else 0xE7F0 + int(_n[6:])), PICS[_n][:2]              # (those of a wrist differ in their last digit only: one macro line for all)


def draw(name):
    w, h, f = PICS[name]
    a = f(w, h)
    assert a.shape == (h, w, 4) and a.dtype == np.uint8 and max(w, h) <= 256, name
    if a[:, -1, 3].max() == 0:                                # the client measures a glyph by its last drawn column: the cell stays full
        a[0, -1] = (255, 255, 255, 1)
    return a


def providers():
    return [{'type': 'bitmap', 'file': f'rlk:font/op/{n}.png', 'ascent': C.UP // 2 - 2, 'height': C.UP, 'chars': [C.CP[n]]} for n in PICS]
