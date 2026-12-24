"""Painted sprites and HUD glyphs of the 홍련 (Scarlet) fx kit (tools/build_mboss_hr_fx.py). Stdlib only, deterministic
(fixed seeds).

Her effects (scratchpad hr/PLAN.md §1.3, §4.1): lilac sword-qi (#C97EDD body, a white-pink #FFE6FA cutting rim, fading
0.3-0.8 s): crescents, rings, bands, the X, the dome; the lilac ghost form, its mist and ribbons; the yellow tell
(#FFE14A sphere + flare line); the white / pink glints; the A7 moon disc; the pale blue-white back-blink bubble; the red
slash line and the petal burst of 홍련일섬; the gold clash bursts (blade on blade only) and the cyan-gold kick flash (CS2
R8 only). The player's own effects (orange / gold parry streaks, white-cyan crescents) are not painted here.

Card coordinates follow the fg / Apep / Tachy / Arlecchino kits: every painter takes (a, b) inside its kind's painter box
(a = texture left -> right, b = texture bottom -> top) and returns straight-alpha (r, g, b, alpha) floats. Sprites the kit
tints per colour (`c` 1 lilac .. 5 white) are painted neutral (white / grey: the item tint multiplies them); the
sword-qi sprites are painted lilac with a white-pink rim and tinted only for the other colours.

The helpers (noise, polylines, ramps) are copies of the Arlecchino painter's, so the kits can change apart.
"""
import math
import random


def hexc(h):
    return tuple(int(h[i:i + 2], 16) / 255 for i in (1, 3, 5))


def clamp01(x):
    return 0.0 if x < 0 else 1.0 if x > 1 else x


def mix(a, b, t):
    t = clamp01(t)
    if isinstance(a, str):
        a = hexc(a)
    if isinstance(b, str):
        b = hexc(b)
    return tuple(x + (y - x) * t for x, y in zip(a, b))


def ramp(stops, t):
    """Piecewise-linear colour ramp; stops = [(t, rgb), ...] ascending."""
    if t <= stops[0][0]:
        return stops[0][1]
    for (t0, c0), (t1, c1) in zip(stops, stops[1:]):
        if t <= t1:
            return mix(c0, c1, (t - t0) / (t1 - t0))
    return stops[-1][1]


def smooth(e0, e1, x):
    t = (x - e0) / (e1 - e0)
    t = 0.0 if t < 0 else 1.0 if t > 1 else t
    return t * t * (3 - 2 * t)


def rmp(*pairs):
    return [(t, hexc(h)) for t, h in pairs]


CLEAR = (0.0, 0.0, 0.0, 0.0)
WHITE = (1.0, 1.0, 1.0)

_R = random.Random(20261105)
_H = [_R.random() for _ in range(256)]
_P = list(range(256))
_R.shuffle(_P)


def _lat(ix, iy):
    return _H[_P[(_P[ix & 255] + iy) & 255]]


def vnoise(x, y):
    ix, iy = math.floor(x), math.floor(y)
    fx, fy = x - ix, y - iy
    ux, uy = fx * fx * (3 - 2 * fx), fy * fy * (3 - 2 * fy)
    a, b = _lat(ix, iy), _lat(ix + 1, iy)
    c, d = _lat(ix, iy + 1), _lat(ix + 1, iy + 1)
    return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy


def fbm(x, y, octaves=3):
    s, amp, f, tot = 0.0, 0.5, 1.0, 0.0
    for _ in range(octaves):
        s += amp * vnoise(x * f, y * f)
        tot += amp
        amp *= 0.5
        f *= 2.03
    return s / tot


def seg_dist(px, py, ax, ay, bx, by):
    vx, vy = bx - ax, by - ay
    t = clamp01(((px - ax) * vx + (py - ay) * vy) / (vx * vx + vy * vy + 1e-12))
    return math.hypot(px - ax - vx * t, py - ay - vy * t)


def poly_dist(px, py, pts):
    return min(seg_dist(px, py, ax, ay, bx, by) for (ax, ay), (bx, by) in zip(pts, pts[1:]))


def jag(rnd, x0, y0, x1, y1, n, amp):
    """jagged polyline from (x0, y0) to (x1, y1): n segments, lateral jitter amp (fraction of the length)"""
    dx, dy = x1 - x0, y1 - y0
    ln = math.hypot(dx, dy) + 1e-9
    nx, ny = -dy / ln, dx / ln
    pts = [(x0, y0)]
    for k in range(1, n):
        t = k / n
        j = rnd.uniform(-amp, amp) * ln
        pts.append((x0 + dx * t + nx * j, y0 + dy * t + ny * j))
    pts.append((x1, y1))
    return pts


def over(top, bot):
    """straight-alpha 'top over bot'"""
    ta, ba = top[3], bot[3]
    a = ta + ba * (1 - ta)
    if a <= 1e-6:
        return CLEAR
    return tuple((top[i] * ta + bot[i] * ba * (1 - ta)) / a for i in range(3)) + (a,)


def glow(d, w, peak=1.0):
    """a soft falloff 1 at d = 0 -> 0 at d >= w"""
    if d >= w:
        return 0.0
    t = 1 - d / w
    return peak * t * t


# ----------------------------------------------------------------------------- the palette (PLAN §4.1)
LILAC = hexc('#C97EDD')
LILAC_DEEP = hexc('#8C52B8')
LILAC_PALE = hexc('#EBCBF6')
RIM = hexc('#FFE6FA')
MAGENTA = hexc('#E040A0')
YELLOW = hexc('#FFE14A')
CRIMSON = hexc('#E0203E')
GOLD = hexc('#FFC84A')
QI = rmp((0.0, '#FFF4FD'), (0.18, '#FFE6FA'), (0.42, '#E2A8F0'), (0.7, '#C97EDD'), (1.0, '#8C52B8'))
GREYS = rmp((0.0, '#FFFFFF'), (0.5, '#E6E6E6'), (1.0, '#B4B4B4'))      # neutral (tinted) sprites


def _qi(d, alpha):
    """colour + alpha at the normalised distance d (0 = the cutting rim, 1 = the far body edge) of a sword-qi band"""
    if d >= 1.3 or alpha <= 0:
        return CLEAR
    return ramp(QI, min(1.0, d)) + (alpha * (1 - smooth(0.78, 1.28, d)),)


# ----------------------------------------------------------------------------- qi_arc: the crescent sweep (flat, a -1..1, b 0..1)
ARC_T0, ARC_T1 = -78.0, 78.0          # sweep bearings (degrees from +b toward +a); the kit's floor clamp uses +-80
ARC_RC = 0.80                         # the rim radius (unit radius = the reach at scale r)
ARC_F = (0.36, 0.62, 0.86, 1.0)       # head position of frames 0..3 (fraction of the sweep)


def make_arc(k):
    """qi_arc sweep frame k: a lilac sword-qi crescent whose outer edge (the cutting rim, white-pink) sits on radius ARC_RC,
    the body thinning inward; from the start bearing up to the head of frame k (thick white-hot head, thin fading
    tail); frame 3 = the whole crescent, the tail faded."""
    th = ARC_T0 + (ARC_T1 - ARC_T0) * ARC_F[k]

    def paint(a, b):
        r = math.hypot(a, b)
        if r < 0.40 or r > 1.0:
            return CLEAR
        ph = math.degrees(math.atan2(a, b))
        if ph < ARC_T0 - 3 or ph > th + 4:
            return CLEAR
        u = clamp01((ph - ARC_T0) / (th - ARC_T0))
        fac = (0.25 + 0.75 * u) if k < 3 else smooth(0.0, 0.6, u) * (1 - 0.35 * smooth(0.7, 1.0, u))
        tip = clamp01((th + 4 - ph) / 9.0)
        width = (0.06 + 0.17 * math.sin(math.pi * min(1.0, 0.15 + 0.85 * u)) ** 0.7) * (0.35 + 0.65 * tip)
        n = fbm(ph * 0.08 + 5.1 * k, r * 6.0)
        dr = ARC_RC + 0.012 - r                    # 0 at the rim, growing inward
        if dr < -0.03:
            return (RIM + (glow(-dr - 0.03, 0.05, 0.55 * fac),)) if fac > 0 else CLEAR
        d = max(0.0, dr) / (width * (0.75 + 0.5 * n) + 1e-6)
        col = _qi(d, fac * (0.95 if d < 0.25 else 0.85))
        if col[3] <= 0:
            return CLEAR
        streak = 0.18 * smooth(0.55, 0.9, fbm(ph * 0.35, r * 18.0 + k)) * (1 - d)
        return (min(1.0, col[0] + streak), min(1.0, col[1] + streak), min(1.0, col[2] + streak), col[3])
    return paint


# ----------------------------------------------------------------------------- qi_ring (flat, unit radius)
def paint_ring(a, b):
    """qi_ring frame 0: the flat lilac sword-qi ring (the rim at r 0.93, the body inward to ~0.66), streaked."""
    r = math.hypot(a, b)
    if r > 1.0 or r < 0.55:
        return CLEAR
    ph = math.atan2(a, b)
    n = fbm(math.cos(ph) * 3 + 7, math.sin(ph) * 3 + r * 5)
    dr = 0.935 - r
    if dr < 0:
        return RIM + (glow(-dr, 0.06, 0.8),)
    d = dr / (0.20 + 0.10 * n)
    return _qi(d, 0.9)


def paint_ring_rim(a, b):
    """qi_ring frame 1: the thin white-pink rim (r 0.95) with three swirl arcs inside (the dome's rim, the spin's
    outline)."""
    r = math.hypot(a, b)
    if r > 1.0 or r < 0.5:
        return CLEAR
    al = glow(abs(r - 0.95), 0.045, 1.0)
    ph = math.atan2(a, b)
    for k in range(3):
        c = 0.80 - 0.07 * k
        s = (ph + 2.1 * k) % (2 * math.pi)
        if s < 2.2:
            al = max(al, glow(abs(r - c), 0.02, 0.55 * (1 - s / 2.2)))
    if al <= 0.02:
        return CLEAR
    return mix(RIM, LILAC_PALE, smooth(0.9, 0.7, r)) + (al,)


# ----------------------------------------------------------------------------- bands, ribbons, trails (long along a)
def paint_band(a, b):
    """qi_band frame 0: a broad lilac sword-qi band (a -1..1 the length, b -0.25..0.25 the height): tapered at both
    ends, the upper edge the bright white-pink rim, the body lilac, wispy at the lower edge."""
    u = (a + 1) / 2
    half = 0.25 * math.sin(math.pi * clamp01(u)) ** 0.55
    if half <= 0.005:
        return CLEAR
    top = half * (0.92 + 0.06 * math.sin(a * 7.0))
    n = fbm(a * 6.0 + 2.0, b * 9.0)
    lo = -half * (0.55 + 0.45 * n)
    if b > top + 0.03 or b < lo:
        return CLEAR
    if b > top:
        return RIM + (glow(b - top, 0.03, 0.7),)
    d = (top - b) / (top - lo + 1e-6)
    return _qi(d * 1.05, 0.92 * smooth(0.0, 0.08, u) * smooth(1.0, 0.92, u))


def paint_band_edge(a, b):
    """qi_band frame 1: the leading streak of the band: a thin bright white-pink line with a lilac glow, tapered."""
    u = (a + 1) / 2
    w = 0.05 * math.sin(math.pi * clamp01(u)) ** 0.4
    d = abs(b - 0.06 * math.sin(a * 2.2))
    al = glow(d, w + 0.06, 1.0) * smooth(0.0, 0.1, u) * smooth(1.0, 0.85, u)
    if al <= 0.02:
        return CLEAR
    return mix(RIM, LILAC, smooth(w * 0.5, w + 0.05, d)) + (al,)


def make_ribbon(k):
    """qi_ribbon frame k: a flowing lilac ribbon (a -1..1 the length, b -0.25..0.25), a sine strip with a white edge;
    frame 1 thinner and broken (the ribbon's fading end)."""
    def paint(a, b):
        u = (a + 1) / 2
        c = 0.11 * math.sin(a * 3.4 + 0.9 * k)
        half = (0.085 if k == 0 else 0.055) * (0.5 + 0.5 * math.sin(math.pi * clamp01(u)))
        d = abs(b - c)
        if d > half + 0.03:
            return CLEAR
        if k == 1 and fbm(a * 4.0 + 9.0, 1.3) < 0.42:
            return CLEAR
        fade = smooth(0.0, 0.15, u) * smooth(1.0, 0.8, u)
        if d > half:
            return RIM + (glow(d - half, 0.03, 0.6 * fade),)
        return _qi(0.15 + 0.8 * d / half, 0.9 * fade)
    return paint


def paint_trail(a, b):
    """ghost_trail frame 0 (a 0..1 from the tail to the head, b -0.125..0.125): the lilac flame trail of a ghost dash:
    wide and bright at the head (a 1), licking flames thinning back to the tail."""
    half = 0.11 * (0.25 + 0.75 * a ** 0.7)
    n = fbm(a * 9.0 + 3.0, b * 30.0)
    edge = half * (0.6 + 0.6 * n)
    d = abs(b) / (edge + 1e-6)
    if d > 1.25:
        return CLEAR
    al = 0.9 * smooth(0.0, 0.25, a) * smooth(1.0, 0.86, a) * (1 - smooth(0.85, 1.25, d))    # (12-22g: the head fades out too: it ended in a straight cut)
    col = mix(mix(RIM, LILAC, d), LILAC_DEEP, smooth(0.6, 1.2, d) * (1 - a))
    return col + (al,)


def paint_speedlines(a, b):
    """ghost_trail frame 1: white speed lines (five thin streaks of different lengths)."""
    al = 0.0
    for k, (y, s, e) in enumerate(((-0.08, 0.2, 0.95), (-0.035, 0.45, 1.0), (0.0, 0.1, 0.85), (0.04, 0.35, 0.98),
                                   (0.085, 0.55, 1.0))):
        if s <= a <= e:
            f = smooth(s, s + 0.2, a) * smooth(e, e - 0.05, a)
            al = max(al, glow(abs(b - y), 0.012, f))
    if al <= 0.03:
        return CLEAR
    return mix(WHITE, LILAC_PALE, 0.25) + (al,)


# ----------------------------------------------------------------------------- dome, wedge
def paint_dome(a, b):
    """qi_dome (face, a -1..1, b 0..1): a translucent lilac dome silhouette with a thin white outline (the spin dome)."""
    r = math.hypot(a, b)
    if r > 1.0:
        return CLEAR
    edge = glow(abs(r - 0.965), 0.035, 1.0)
    base = glow(b, 0.03, 0.6)
    fill = 0.18 + 0.22 * smooth(0.55, 0.95, r) + 0.08 * fbm(a * 4, b * 4)
    top = (WHITE + (edge,)) if edge > 0.05 else CLEAR
    body = mix(LILAC_PALE, LILAC, 0.4) + (min(1.0, fill + base),)
    return over(top, body)


def paint_wedge(a, b):
    """qi_wedge (flat, a -0.25..0.25 the width, b 0..1 the length): a lilac sword-qi spearhead, the point at b 1, the
    wide base at b ~0.12 fading back to b 0, white edges."""
    half = 0.24 * clamp01((1.0 - b) / 0.88) * smooth(0.0, 0.12, b)
    if half <= 0.002 or abs(a) > half + 0.02:
        return CLEAR
    d = abs(a) / (half + 1e-6)
    if d > 1.0:
        return RIM + (glow((abs(a) - half), 0.02, 0.7),)
    col = _qi((1 - d) * 0.9, 0.9)
    return col[:3] + (col[3] * smooth(0.0, 0.25, b),)


# ----------------------------------------------------------------------------- glints, shards (neutral: tinted)
def paint_glint(a, b):
    """glint frame 0: a four-ray sparkle with a soft core (neutral white; the card tints it)."""
    r = math.hypot(a, b)
    core = glow(r, 0.35, 1.0)
    ray = max(glow(abs(a), 0.07 * (1 - min(1, abs(b))), 1.0) * (1 - abs(b)) ** 1.5,
              glow(abs(b), 0.07 * (1 - min(1, abs(a))), 1.0) * (1 - abs(a)) ** 1.5)
    diag = 0.5 * max(glow(abs(a - b) / 1.414, 0.04, 1.0), glow(abs(a + b) / 1.414, 0.04, 1.0)) * (1 - r) ** 2
    al = max(core, ray, diag)
    if al < 0.05:
        return CLEAR
    return ramp(GREYS, 0.6 * smooth(0.0, 0.8, r)) + (al,)


CUE_GOLD = hexc('#FFC95C')
CUE_ROSE = hexc('#C2184E')


def paint_cue(a, b):
    """cue frame 0 (HA-07: the parry cue at her blade; repainted 12-22f): a sparkle of light, painted in colour: a white-hot core,
    four long tapering rays to the card's edge (white, gold at their sides), four short diagonal ones, and round it all a soft
    crimson glow. The glow is what sets it off from her white hat and the pale straw field (review v C2): round V's hard black
    outline did that too, but it read as a paper cut-out."""
    r = math.hypot(a, b)

    def ray(u, v, reach, w0):
        t = abs(u) / reach
        if t >= 1:
            return 0.0
        w = w0 * (1 - t) ** 1.25 + 0.012
        return clamp01(1.25 * (1 - abs(v) / w)) * (1 - t ** 3) if abs(v) < w else 0.0
    d1, d2 = (a + b) / 1.4142, (a - b) / 1.4142
    core = clamp01(1.5 * (1 - r / 0.2)) if r < 0.2 else 0.0
    star = max(core, ray(a, b, 1.0, 0.115), ray(b, a, 1.0, 0.115), 0.92 * ray(d1, d2, 0.56, 0.075), 0.92 * ray(d2, d1, 0.56, 0.075))
    fat = max(ray(a, b, 1.0, 0.24), ray(b, a, 1.0, 0.24), 0.8 * ray(d1, d2, 0.62, 0.17), 0.8 * ray(d2, d1, 0.62, 0.17), glow(r, 0.36, 1.2))
    out = CUE_ROSE + (clamp01(max(0.8 * glow(r, 0.8, 0.95), 0.0)),)                       # the crimson glow
    out = over(mix(CUE_ROSE, CUE_GOLD, smooth(0.1, 0.55, fat)) + (clamp01(0.95 * fat),), out)      # gold sides
    out = over(mix(CUE_GOLD, WHITE, smooth(0.0, 0.5, star)) + (star,), out)
    return out if out[3] >= 0.06 else CLEAR


# ---- the blade's trail ----------------------------------------------------------------------------------------------------------------
# What the blade leaves behind it in a cut is a broad sheet of light: a full magenta fill in long strands along the way it went, a thin
# white-hot rim a little beyond the way of its tip with a pink glow round it. The front is whole; behind it the fill empties from the hilt
# outward, rows of short white grains come up inside the rim, the rim thins, splits into two or three hairs and those break up. A piece
# goes through that in SW_N ticks, so a whole cut reads as one crescent, full at the blade and dissolving at its tail.
# The fill is magenta whatever the hit is; the RIM tells the kind (SW_SIG): p a parryable hit's white, y the yellow flash's gold, v the
# purple one's pale violet. b, the blue one's, is blue altogether; the light of the player's stand-in in the scenes takes it too.
SW_SIG = {'p': hexc('#FFF7FD'), 'y': hexc('#FFE98A'), 'v': hexc('#E9C6FF'), 'b': hexc('#F2FAFF')}
#          the rim's edge       a bright strand      the fill             a dark strand        the fill, dying      a grain              a hair               the glow
SW_FILL = {'m': (hexc('#FDBDF5'), hexc('#FBAFF2'), hexc('#EC70E0'), hexc('#C246C4'), hexc('#A75CB6'), hexc('#FFF0FD'), hexc('#F9CBF3'), hexc('#EE6FDC')),
           'b': (hexc('#CFE8FF'), hexc('#9CD0FF'), hexc('#4FA8FF'), hexc('#2458D0'), hexc('#3B66B4'), hexc('#F2FAFF'), hexc('#C4E2FF'), hexc('#4FA8FF'))}
SW_OF = {'p': 'm', 'y': 'm', 'v': 'm', 'b': 'b'}       # colour letter -> its fill
SW_RAMP = {c: (SW_SIG[c], SW_FILL[f][2], SW_FILL[f][3]) for c, f in SW_OF.items()}      # core, body and edge of a beam of that light
SW_COLS = tuple(SW_RAMP)               # the order of the colour columns of a sheet
SW_N = 8                               # the frames of a swept piece: one a tick, 0 = just opened
SW_FILLED = 4                          # its frames that have a fill (painted in half ticks: a tick's way is laid in two halves, blade.kind_of)
SW_IN = (0.42, 0.44, 0.52, 0.64, 0.80, 0.86, 0.88, 0.90)       # the fill's inner edge (share of the rim's radius / the strip's length)
SW_FA = (0.94, 0.90, 0.74, 0.46, 0.0, 0.0, 0.0, 0.0)           # its strength
SW_MID = 0.945                         # where the rim runs
SW_CORE = (0.050, 0.047, 0.041, 0.034, 0.025, 0.0, 0.0, 0.0)   # half the rim's width
SW_CA = (1.0, 1.0, 1.0, 0.96, 0.88, 0.0, 0.0, 0.0)             # its strength
SW_GW = (0.17, 0.17, 0.16, 0.13, 0.09, 0.06, 0.045, 0.035)     # the glow round it: its width
SW_GA = (0.80, 0.76, 0.70, 0.60, 0.44, 0.26, 0.16, 0.08)       # ... its strength
SW_GR = (0.0, 0.45, 0.88, 0.84, 0.70, 0.48, 0.28, 0.12)        # how many of the grains are there
SW_GR_BOX = (4, 11, 0.842, 0.978)                              # the grains lie scattered: cells along the way, rows, from this radius to that
SW_HAIR = {5: ((0.976, 0.85), (0.944, 0.75)), 6: ((0.982, 0.70), (0.952, 0.62), (0.918, 0.46)), 7: ((0.978, 0.46), (0.940, 0.36))}      # what the rim splits into
SW_A = (0.94, 0.88, 0.80, 0.68, 0.54, 0.38, 0.26, 0.16)        # the rim wall's strength
SW_ARC_TAN = 0.46                      # the sector's edges: a = +-SW_ARC_TAN b (blade.ARC_TAN)
SW_IN0, SW_SPLIT = 0.4, 0.84           # the radius a piece's sprite begins at; the one its rim's own sprite begins at (finer: hairs and grains)
SW_PX = (32, 32)                       # the pixels of each of the two


def _at(tab, k):
    """the value of a frame table at the frame k (a half: between two)"""
    i = int(k)
    return tab[i] if i == k else (tab[i] + tab[i + 1]) / 2


def _swept(r, a, k, c, cells=3):
    """the swept piece's look at r (0 the pivot of the cut .. 1 its outer end) and a (-0.5 .. 0.5 along the way of the blade), frame k (its fill
    also at halves), colour c; cells: how many grains of a row lie on one piece"""
    lo, body = _at(SW_IN, k), _at(SW_FA, k)
    if r >= 1.0 or r <= lo and r < SW_SPLIT:
        return CLEAR
    inner, hi, fill, dark, film, grain, hair, halo = SW_FILL[SW_OF[c]]
    out = CLEAR
    if body and lo < r < 0.985:
        st = 0.6 * vnoise(r * 26.0, 3.7) + 0.4 * vnoise(r * 70.0, 9.1)              # strands along the way of the blade
        u = clamp01((r - lo) / (0.96 - lo))
        col = mix(mix(dark, fill, smooth(0.25, 0.60, st + 0.25 * u)), hi, 0.8 * smooth(0.55, 0.85, st))
        col = mix(col, inner, _at((0.55, 0.45, 0.25, 0.1, 0.0), min(4, k)) * smooth(0.62, 0.92, r))      # (white-hot toward the rim)
        col = mix(col, film, _at((0.0, 0.0, 0.22, 0.45, 0.6), min(4, k)))
        # (it does not fade evenly: it comes apart into its strands, the dark ones first)
        cut = _at((0.0, 0.06, 0.32, 0.55, 0.7), min(4, k))
        out = col + (body * smooth(lo, lo + 0.12, r) * (0.25 + 0.75 * smooth(cut - 0.12, cut + 0.12, st + 0.1 * u)),)
    if r < SW_SPLIT and k != int(k):
        return out[:3] + (clamp01(out[3]),)                                          # (the rim has whole frames only)
    k = int(k)
    d = abs(r - SW_MID)
    end = 1 - smooth(0.968, 0.998, r)                                                # (nothing of it reaches the piece's straight outer side)
    g = SW_GA[k] * clamp01(1 - d / SW_GW[k]) ** 1.8 * (end if r > SW_MID else 1.0)
    if g > 0:
        out = over(halo + (g,), out)
    if SW_CORE[k]:
        t = clamp01(1 - d / SW_CORE[k])
        if t > 0:
            out = over(mix(inner, SW_SIG[c], smooth(0.30, 0.70, t)) + (SW_CA[k] * smooth(0.0, 0.5, t),), out)
    for i, (at, q) in enumerate(SW_HAIR.get(k, ())):
        t = clamp01(1 - abs(r - at) / 0.009)
        if t > 0:
            br = 1.0 if k == 5 else 0.35 + 0.65 * smooth(0.25, 0.6, vnoise(a * 3.0 + i * 3.1, 8.8))      # (threads, not dashes)
            out = over(mix(hair, SW_SIG[c], 0.5 if i == 0 else 0.0) + (q * smooth(0.0, 1.0, t) * br,), out)
    nc, nr, r0, r1 = SW_GR_BOX
    if SW_GR[k] and r0 <= r < r1:                                                     # the grains: short bright chips along the way, no two alike
        row = int((r - r0) / (r1 - r0) * nr)
        ph = (a + 0.5) * nc * cells / 3 + 0.61 * row
        cell = math.floor(ph)
        u = (row + 0.5) / nr                                                          # (few far inside, most of them near the rim)
        if _lat(cell + 5 * row, 3 * row + 1) < SW_GR[k] * (0.10 + 0.34 * u):
            w = 0.07 + 0.25 * _lat(cell + 2 * row, 40 + row) ** 2
            if abs(ph - cell - 0.5 + 0.3 * (_lat(cell, 60 + row) - 0.5)) < w:
                t = clamp01(1.25 - abs((r - r0) / (r1 - r0) * nr - row - 0.5) / 0.42)
                out = over(grain + ((0.55 + 0.45 * _lat(cell, 80 + row)) * smooth(0.0, 0.5, t),), out)
    return out[:3] + (clamp01(out[3]),)


def _sector(a, b, px, b0, b1=1.0):
    """Is the pixel of the point (a, b) part of a sector's sprite (px pixels, its rows from b0 to b1)? Whole pixels, and one more on each
    side than the straight sides have: neighbouring pieces overlap by it, the nearer one hides under the farther (blade.lay)."""
    ca = (math.floor((a + 0.5) * px[0]) + 0.5) / px[0] - 0.5
    cb = b0 + (math.floor((b - b0) / (b1 - b0) * px[1]) + 0.5) / px[1] * (b1 - b0)
    return abs(ca) <= SW_ARC_TAN * cb + 1.0 / px[0]


def _arc(c, k, b0, b1):
    return lambda a, b: _swept(b, a / (2 * SW_ARC_TAN * b), k, c) if _sector(a, b, SW_PX, b0, b1) else CLEAR


def make_sw_arc(f, k):
    """sw_arc_<f><2k> (the inner part of sw_fan's swept wedge, SW_IN0 .. SW_SPLIT, of the fill f at the frame k, in halves: a flat card, the apex at a 0 b 0, the axis
    along b; the chord b = 1 between its corners is the way of the tip: the card is squeezed across to each piece's angle, and a circle
    would bulge past it)"""
    return _arc({'m': 'p', 'b': 'b'}[f], k, SW_IN0, SW_SPLIT)


def make_sw_rim(c, k):
    """sw_rim_<c><k> (its outer part, SW_SPLIT .. 1: the rim in the colour of the hit's kind, its glow, its hairs and grains)"""
    return _arc(c, k, SW_SPLIT, 1.0)


def _sheet(a, look):
    """a sheet of the four colours side by side (a -0.5 .. 0.5): look(colour, x across its own column -1 .. 1)"""
    i = min(3, max(0, int((a + 0.5) * 4)))
    return look(SW_COLS[i], ((a + 0.5) * 4 - i) * 2 - 1)


def make_sw_quad(k):
    """sw_quad_<k> (sw_quad's strip between two blade lines), the four colours side by side: the same look as the sector; its upper half is
    the rim's part, its lower half the inner one (quads(): two faces)"""
    def r_of(b):
        return SW_SPLIT + (2 * b - 1) * (1 - SW_SPLIT) if b >= 0.5 else SW_IN0 + 2 * b * (SW_SPLIT - SW_IN0)
    return lambda a, b: _sheet(a, lambda c, x: _swept(r_of(b), x / 2, k, c, 2))


def make_sw_wall(k):
    """sw_wall_<k> (the rim of a piece, standing on the way of the tip: what is seen of a flat cut from its own height), b across its
    height: a line of light in the kind's colour, soft to both sides, its glow the fill's; the four colours side by side"""
    def look(c, y):
        inner, _hi, _fill, _dark, _film, _grain, hair, halo = SW_FILL[SW_OF[c]]
        d = abs(y)
        t = clamp01(1 - d)
        if k >= 5:                                                                    # (split into hairs like the rim itself)
            t2 = max(clamp01(1 - abs(d - 0.16) / 0.13), 0.0)
            return over(hair + (SW_A[k] * smooth(0.0, 0.9, t2),), halo + (0.5 * SW_A[k] * t ** 2.2,))
        core = smooth(0.62 + 0.04 * k, 0.94, t)
        return over(mix(inner, SW_SIG[c], smooth(0.35, 0.9, core)) + (SW_A[k] * core,), halo + (0.8 * SW_A[k] * t ** 1.7,))
    return lambda a, b: _sheet(a, lambda c, _x: look(c, 2 * b - 1))


SW_TIP_A = (0.42, 0.26, 0.13)          # the three frames of the line the tip leaves when the blade is only being moved


def _tipline(r, k):
    t = 1 - abs(r - 0.955) / 0.045
    return WHITE + (SW_TIP_A[k] * smooth(0.0, 0.8, t),) if t > 0 else CLEAR


def make_sw_tip(k):
    """sw_tip_<k> (neutral, tinted): the blade raised, lowered, carried round: only a thin faint line along the way of its tip (a
    wind-up must not look like a cut); the sector's shape"""
    return lambda a, b: _tipline(b, k) if _sector(a, b, (16, 16), 0.8) else CLEAR


def paint_sw_tipq(a, b):
    """sw_tipq (neutral, tinted): the same for a strip, its three frames side by side (columns 0 - 2)"""
    k = int((a + 0.5) * 4)
    return _tipline(b, k) if k < 3 else CLEAR


def make_sw_band(c):
    """sw_band_<c> (the light on her blade in a cut, from the wind-up on where it is unparriable; a lance card, a across it, b from the guard 0 to the tip 1): a soft glow round the
    blade, brighter toward the tip, that lets the steel show; c None = neutral (tinted) and faint: the blade between two cuts"""
    def paint(a, b):
        d = abs(a) * 2
        if d >= 1:
            return CLEAR
        t = 1 - d
        along = smooth(0.0, 0.22, b) * (0.62 + 0.38 * b) * (1 - 0.6 * smooth(0.94, 1.0, b))
        if c is None:
            return WHITE + (0.30 * t ** 1.7 * along,)
        white, main, deep = SW_RAMP[c]
        return mix(mix(deep, main, smooth(0.0, 0.32, t)), white, smooth(0.52, 0.9, t)) + (0.95 * t ** 1.25 * along,)
    return paint


SW_RIB_A = (0.92, 0.6, 0.3)


def _beam(c, x, k, heat=1.0):
    """a beam of light across its width x -1 .. 1"""
    white, main, deep = SW_RAMP[c]
    t = clamp01(1 - abs(x))
    return mix(mix(deep, main, smooth(0.08, 0.5, t)), white, heat * smooth(0.5, 0.9, t)) + (SW_RIB_A[k] * t ** 1.35,)


def make_sw_rib(k):
    """sw_rib_<k> (a lance card: the ribbon behind her where her body carries the blade; b 0 where the move began .. 1 at her hand; the
    four colours side by side): a comet's tail, thin and dim where it began, broad and bright at her hand, in long strands"""
    def look(c, x, b):
        w = 0.25 + 0.75 * smooth(0.0, 0.85, b)
        if abs(x) >= w:
            return CLEAR
        r, g, bl, al = _beam(c, x / w, k)
        n = vnoise(x * 5.0 + 11.0, b * 2.2 + 4.0)
        return (r, g, bl, al * (0.18 + 0.82 * smooth(0.0, 0.7, b)) * (0.62 + 0.38 * n))
    return lambda a, b: _sheet(a, lambda c, x: look(c, x, b))


def make_sw_wave(k):
    """sw_wave_<k> (a lance card: the struck line of a hit beyond her blade's reach; the four colours side by side): a slash of light
    tapering to both ends"""
    def look(c, x, b):
        w = max(1e-6, (4 * b * (1 - b))) ** 0.55 * (1.0, 0.75, 0.5)[k]
        return _beam(c, x / w, k) if abs(x) < w else CLEAR
    return lambda a, b: _sheet(a, lambda c, x: look(c, x, b))


def paint_sw_head(a, b):
    """sw_head (the star in the middle of the flashes; neutral, tinted): a bright four-ray star with a soft halo. (Until 12-22e it had a
    black outline.)"""
    r = math.hypot(a, b)

    def ray(u, v):
        t = abs(u)
        w = 0.2 * (1 - t) ** 1.3 + 0.01
        return clamp01(1.4 * (1 - abs(v) / w)) * (1 - t ** 3) if abs(v) < w and t < 1 else 0.0
    star = max(ray(a, b), ray(b, a), clamp01(1.4 * (1 - r / 0.3)) if r < 0.3 else 0.0)
    out = over(WHITE + (star,), hexc('#C8C8C8') + (0.62 * glow(r, 0.85, 1.0),))
    return out if out[3] >= 0.06 else CLEAR


def paint_star4(a, b):
    """glint frame 1 (star4: the purple flash; neutral, tinted): a bold four-ray star in a thin circle. It stands behind her, so what is
    seen of it is the outer half of its rays: they stay broad that far and run to a point at the edge of the card. (Until 12-22e they
    kept their breadth to the end: a bar cross in a ring.)"""
    r = math.hypot(a, b)

    def ray(u, v):
        t = abs(u)
        w = 0.17 * (1 - t ** 2.4) + 0.01
        return clamp01(1.9 * (1 - abs(v) / w)) * (1 - t ** 6) if t < 1 and abs(v) < w else 0.0
    star = max(ray(a, b), ray(b, a), clamp01(1.4 * (1 - r / 0.3)) if r < 0.3 else 0.0)
    out = over(ramp(GREYS, 0.35 * r) + (star,), hexc('#C8C8C8') + (max(0.5 * glow(r, 0.7, 1.0), glow(abs(r - 0.8), 0.045, 0.8)),))
    return out if out[3] >= 0.06 else CLEAR


def make_shard(k):
    """shards frame 0 (shield_refill): an elongated crystal shard with a bright facet; frame 1 (pip_break): a broken
    splinter. Neutral (tinted lilac)."""
    rnd = random.Random(70 + k)
    if k == 0:
        pts = [(0.0, 0.95), (0.32, 0.1), (0.0, -0.95), (-0.28, 0.0)]
    else:
        pts = [(-0.1, 0.9), (0.45, 0.35), (0.15, -0.2), (0.3, -0.85), (-0.35, -0.3), (-0.2, 0.2)]
    pts = [(x + rnd.uniform(-0.03, 0.03), y + rnd.uniform(-0.03, 0.03)) for x, y in pts]

    def inside(px, py):
        c = False
        for (x0, y0), (x1, y1) in zip(pts, pts[1:] + pts[:1]):
            if (y0 > py) != (y1 > py) and px < x0 + (py - y0) * (x1 - x0) / (y1 - y0):
                c = not c
        return c

    def paint(a, b):
        dist = poly_dist(a, b, pts + pts[:1])
        if inside(a, b):
            facet = 0.85 + 0.15 * (1 if a * 0.6 + b * 0.4 > 0 else 0)
            return ramp(GREYS, 0.5 * (1 - facet) + 0.2 * smooth(0.0, 0.2, dist)) + (0.95,)
        al = glow(dist, 0.12, 0.55)
        return (WHITE + (al,)) if al > 0.04 else CLEAR
    return paint


# ----------------------------------------------------------------------------- lotus (bud / bloom), face, b -1 = the base
def paint_lotus_bud(a, b):
    """lotus frame 0: a closed lotus bud standing on two small pads (pale pink, darker tips), base at b -1."""
    pad = glow(math.hypot(a / 1.0, (b + 0.85) / 0.16), 1.0, 1.0) if b < -0.6 else 0.0
    y = (b + 0.75) / 1.55                 # 0 .. 1 up the bud
    half = 0.42 * math.sin(math.pi * clamp01(y) ** 0.85) * (1 - 0.25 * y)
    if 0 <= y <= 1 and abs(a) <= half:
        t = abs(a) / (half + 1e-6)
        col = mix(hexc('#FFF0F6'), hexc('#F2A6C4'), 0.4 * t + 0.6 * smooth(0.55, 1.0, y))
        if abs(a) < 0.03 * (1 - y):
            col = mix(col, hexc('#E07AA6'), 0.5)
        return col + (0.97,)
    if pad > 0.3:
        return mix(hexc('#2E5A36'), hexc('#5E8A4E'), clamp01(a * 0.5 + 0.5)) + (0.95,)
    return CLEAR


def paint_lotus_bloom(a, b):
    """lotus frame 1: an open crimson lotus (P2): fanned petals, a golden seed head, pads at the base."""
    pad = glow(math.hypot(a / 1.0, (b + 0.85) / 0.16), 1.0, 1.0) if b < -0.6 else 0.0
    cx, cy = 0.0, -0.35
    dx, dy = a - cx, b - cy
    r = math.hypot(dx, dy)
    ang = math.degrees(math.atan2(dx, dy))
    if dy > -0.15 and r < 0.92:
        best = 0.0
        for k in range(-3, 4):
            ca = k * 24.0
            da = abs(ang - ca)
            w = 11.0 * (1 - 0.35 * abs(k) / 3)
            ln = 0.9 - 0.12 * abs(k)
            if da < w and r < ln:
                best = max(best, (1 - da / w) * (1 - r / ln * 0.3))
        if best > 0:
            tip = smooth(0.3, 0.85, r)
            col = mix(hexc('#FF7A92'), hexc('#B0102E'), 0.5 * tip + 0.3 * (1 - best))
            if r < 0.2:
                col = mix(hexc('#FFD45A'), col, smooth(0.08, 0.2, r))
            return col + (0.97,)
    if r < 0.18:
        return hexc('#FFD45A') + (0.97,)
    if pad > 0.3:
        return mix(hexc('#2E3A2A'), hexc('#4E5A3A'), clamp01(a * 0.5 + 0.5)) + (0.95,)
    return CLEAR


# ----------------------------------------------------------------------------- the yellow tell
def paint_tell_sphere(a, b):
    """yellow_tell frame 0: the yellow tell sphere (white core, #FFE14A, a soft halo)."""
    r = math.hypot(a, b)
    if r > 1.0:
        return CLEAR
    if r < 0.55:
        return mix(WHITE, YELLOW, smooth(0.0, 0.5, r)) + (1.0,)
    return YELLOW + (glow(r - 0.55, 0.45, 0.85),)


def paint_tell_flare(a, b):
    """yellow_tell frame 1 (a -1..1, b -0.125..0.125): the horizontal flare line through the sphere."""
    w = 0.03 + 0.06 * (1 - abs(a)) ** 2
    al = glow(abs(b), w + 0.03, 1.0) * (1 - abs(a)) ** 0.7
    if al < 0.04:
        return CLEAR
    return mix(WHITE, YELLOW, smooth(0.0, 0.6, abs(a)) * 0.8 + smooth(w * 0.4, w, abs(b)) * 0.4) + (al,)


# ----------------------------------------------------------------------------- the ghost: mist, ribbons, sparkles, flash, bubble
PUFF_N = 4
_PUFF = ((0.02, -0.10, 0.54), (-0.40, -0.20, 0.42), (0.42, -0.22, 0.40), (-0.20, 0.20, 0.42), (0.26, 0.16, 0.40), (-0.64, -0.06, 0.31), (0.66, -0.08, 0.29),
         (0.04, 0.42, 0.33), (-0.44, 0.30, 0.27), (0.50, 0.26, 0.26))


def make_puff(k):
    """puff frame k (neutral: the lilac mist of the ghost and the dust of the ground, by its tint; fx/e/age_out steps through them): lumps
    of a small cloud, thin toward the rim and nowhere solid, lighter where they swell up. From frame to frame the lumps go apart, thin
    out and tear open at their thin places: it does not shrink. (One picture that shrank away looked like a pebble; until 12-22e it was a
    disc of lilac with a hard bright rim: a landing threw up purple balls.)"""
    top, cut, wide = (0.62, 0.50, 0.38, 0.29)[k], (0.10, 0.27, 0.46, 0.66)[k], 1 + 0.06 * k
    rnd = random.Random(31)
    lumps = [(x * wide, y * wide, r * rnd.uniform(0.92, 1.08)) for x, y, r in _PUFF]

    def paint(a, b):
        d, hi = 0.0, 0.0
        for x, y, r in lumps:
            q = 1 - ((a - x) ** 2 + (b - y) ** 2) / (r * r)
            if q > 0:
                d += q * q
                hi = max(hi, q * smooth(-0.5, 0.7, (b - y) / r))        # (the upper side of each lump catches the light)
        n = 0.6 * fbm(a * 3.1 + 4.0, b * 3.1 + 1.0) + 0.4 * fbm(a * 7.3 + 11.0, b * 7.3 + 2.0)
        v = d * (0.45 + 1.1 * n) - cut * (0.35 + 1.3 * (1 - n))
        al = top * smooth(0.0, 0.55, v) * (1 - smooth(0.82, 1.0, math.hypot(a, b)))
        if al < 0.05:
            return CLEAR
        return mix(hexc('#BDB6B4'), WHITE, clamp01(0.35 + 0.75 * hi)) + (al,)
    return paint


def make_ghost(k):
    """ghost_burst frame k: 1 white-lilac ribbon strands (the silhouette traced), 2 sparkles. (Its frame 0 was the puff: make_puff.)"""
    rnd = random.Random(90 + k)
    if k == 1:
        strands = []
        for i in range(4):
            ph = rnd.uniform(0, 6.28)
            strands.append([(0.85 * math.sin(ph + t * 2.4) * (1 - 0.4 * t), -0.9 + 1.8 * t) for t in [j / 12 for j in range(13)]])

        def paint(a, b):
            d = min(poly_dist(a, b, s) for s in strands)
            al = glow(d, 0.08, 0.95)
            if al < 0.05:
                return CLEAR
            return mix(WHITE, LILAC, smooth(0.0, 0.08, d)) + (al,)
        return paint
    pts = [(rnd.uniform(-0.8, 0.8), rnd.uniform(-0.8, 0.8), rnd.uniform(0.12, 0.25)) for _ in range(7)]

    def paint(a, b):
        al = 0.0
        for x, y, s in pts:
            dx, dy = abs(a - x), abs(b - y)
            al = max(al, glow(dx, 0.03, 1.0) * (1 - min(1, dy / s)) ** 2, glow(dy, 0.03, 1.0) * (1 - min(1, dx / s)) ** 2,
                     glow(math.hypot(dx, dy), s * 0.35, 1.0))
        if al < 0.05:
            return CLEAR
        return mix(WHITE, LILAC_PALE, 0.3) + (al,)
    return paint


_GF = random.Random(31)
GF_BOLTS = [jag(_GF, 0, 0, 0.95 * math.sin(t), 0.95 * math.cos(t), 6, 0.18) for t in [k * 2 * math.pi / 7 + 0.3 for k in range(7)]]


def paint_ghost_flash(a, b):
    """ghost_flash: a white-violet electric flash (D3): a hot core and seven jagged rays."""
    r = math.hypot(a, b)
    core = glow(r, 0.4, 1.0)
    d = min(poly_dist(a, b, p) for p in GF_BOLTS)
    ray = glow(d, 0.05, 1.0) * (1 - 0.6 * r)
    al = max(core, ray)
    if al < 0.05:
        return CLEAR
    return mix(WHITE, hexc('#B98CFF'), 0.25 + 0.55 * smooth(0.0, 0.9, r)) + (al,)


def paint_bubble(a, b):
    """blink_bubble: a pale blue-white translucent bubble with a bright rim and a highlight (A6)."""
    r = math.hypot(a, b)
    if r > 1.0:
        return CLEAR
    rim = glow(abs(r - 0.92), 0.08, 0.9)
    hl = glow(math.hypot(a + 0.35, b - 0.4), 0.22, 0.8)
    fill = 0.14 + 0.25 * r ** 3
    al = min(1.0, max(rim, hl) + fill)
    return mix(hexc('#E6F4FF'), hexc('#9FC8FF'), 0.5 * smooth(0.3, 1.0, r) * (1 - hl)) + (al,)


# ----------------------------------------------------------------------------- the afterimage silhouette (a -0.25..0.25, b 0..1)
AI_S = 2.4         # b: the card's height (its width half of it: the hat's brim fits)
AI_N = 3           # frames: whole, coming apart, nearly gone
# her outline in blocks (x, y), feet at y 0, as capsules (x0, y0, x1, y1, radius at the first end, at the second), after her model at the first
# step of a dash seen from the front: the hat's brim and crown, the head, the trunk, the arms swung out, the legs astride
AI_BODY = ((-0.50, 1.72, 0.50, 1.72, 0.07, 0.07), (0.0, 1.80, 0.0, 1.92, 0.25, 0.23), (0.0, 1.40, 0.0, 1.56, 0.26, 0.27), (0.0, 1.10, 0.0, 0.66, 0.27, 0.25),
           (-0.22, 1.10, -0.46, 0.80, 0.15, 0.11), (0.22, 1.10, 0.46, 0.84, 0.15, 0.11), (-0.14, 0.62, -0.27, 0.12, 0.15, 0.12), (0.14, 0.62, 0.25, 0.12, 0.15, 0.12))


def ai_dist(x, y):
    """how far (x, y) lies outside her outline (b; inside: negative)"""
    best = 9.0
    for x0, y0, x1, y1, r0, r1 in AI_BODY:
        dx, dy = x1 - x0, y1 - y0
        t = clamp01(((x - x0) * dx + (y - y0) * dy) / (dx * dx + dy * dy))
        best = min(best, math.hypot(x - x0 - t * dx, y - y0 - t * dy) - (r0 + (r1 - r0) * t))
    return best


def make_afterimage(k):
    """afterimage frame k: what the eye keeps of her where she dashed from: her outline in soft pale light, no line round it, the feet
    already fading; it comes apart in rising wisps from frame to frame. (12-22f; before: a lilac cut-out with a bright line round it,
    which stood in the air like a purple frame with the hat's brim for wings.)"""
    def paint(a, b):
        x, y = a * AI_S, b * AI_S
        lift = 0.07 * k                                  # the wisps rise
        body = smooth(0.05, -0.07, ai_dist(x, y - lift))
        if body <= 0:
            return CLEAR
        n = fbm(x * 4.0 + 7.0, (y - 2.2 * lift) * 1.8 + 3.0) + 0.10 * (y - 1.0)
        gone = 1.0 if k == 0 else smooth(*((0.34, 0.52), (0.47, 0.62))[k - 1], n)
        al = (0.50, 0.40, 0.28)[k] * body * gone * smooth(0.0, 0.8, y)
        return mix(LILAC, RIM, 0.45 + 0.55 * smooth(-0.02, -0.16, ai_dist(x, y - lift))) + (al,) if al >= 0.05 else CLEAR
    return paint


# ----------------------------------------------------------------------------- impacts, columns, streaks, bolts
_DI = random.Random(41)
DI_SPIKES = [(k * 360 / 14 + _DI.uniform(-8, 8), _DI.uniform(0.55, 1.0)) for k in range(14)]


def paint_impact(a, b):
    """dive_impact (flat, unit radius): a bright lilac shock ring (r 0.6-0.8) with radial spikes and a soft centre (the dive
    landing; burst_radial turns it)."""
    r = math.hypot(a, b)
    if r > 1.0:
        return CLEAR
    ang = math.degrees(math.atan2(a, b)) % 360
    ring = glow(abs(r - 0.68), 0.12, 1.0)
    spike = 0.0
    for c, ln in DI_SPIKES:
        da = abs((ang - c + 180) % 360 - 180)
        if r < ln:
            spike = max(spike, glow(da * math.pi / 180 * r, 0.035 * (1 - r / ln) + 0.005, 0.9))
    centre = glow(r, 0.45, 0.35)
    al = max(ring, spike, centre)
    if al < 0.04:
        return CLEAR
    return mix(RIM, LILAC, smooth(0.0, 0.12, abs(r - 0.68)) * 0.8 + 0.2 * smooth(0.7, 1.0, r)) + (al,)


def paint_column(a, b):
    """light_column (a -0.125..0.125, b 0..1): a soft vertical light column, the core white, the sides fading (neutral:
    tinted lilac / white); also qi_line's beam (lance)."""
    w = 0.125
    d = abs(a) / w
    al = math.exp(-(d / 0.55) ** 2) * smooth(0.0, 0.06, b) * (1 - smooth(0.75, 1.0, b))
    if al < 0.04:
        return CLEAR
    return WHITE + (al,)                                 # (light thins out toward its edge, it does not turn grey: until 12-22e it did)


def paint_core(a, b):
    """light_core (a -0.125..0.125, b 0..1): the white heart of a beam (12-22f): the same shape as light_column, a third as wide. It lies on
    the very same quads as the beam's tinted glow (the kind qbeam), where a second, thinner card was half hidden by the wider one."""
    d = abs(a) / 0.125
    al = max(math.exp(-(d / 0.13) ** 2), 0.55 * math.exp(-(d / 0.3) ** 2)) * smooth(0.0, 0.05, b) * (1 - smooth(0.78, 1.0, b))
    if al < 0.04:
        return CLEAR
    return WHITE + (al,)


_CL = random.Random(53)


def paint_claw(a, b):
    """claw_streaks (a -0.125..0.125, b 0..1): one claw-like lilac streak: a sharp point at the bottom (b 0), widening and
    fading upward, slightly curved."""
    cx = 0.03 * math.sin(b * 2.2)
    half = 0.07 * smooth(0.0, 0.35, b) * (1 - 0.5 * b)
    d = abs(a - cx)
    if d > half + 0.03 or b > 0.98:
        return CLEAR
    al = (1 - smooth(half * 0.6, half + 0.03, d)) * (1 - smooth(0.6, 0.98, b))
    if al < 0.04:
        return CLEAR
    return mix(RIM, LILAC, smooth(0.0, half + 0.01, d) * 0.7 + 0.3 * b) + (al,)


_BO = random.Random(67)
BOLT = jag(_BO, 0.0, 0.02, 0.0, 0.98, 9, 0.12)
BOLT_FORK = jag(_BO, BOLT[4][0], BOLT[4][1], 0.07, 0.7, 4, 0.2)


def paint_bolt(a, b):
    """deco_bolt (a -0.125..0.125, b 0..1): a thin yellow lightning bolt with one fork (decoration, no hit box)."""
    d = min(poly_dist(a, b, BOLT), poly_dist(a, b, BOLT_FORK) + 0.004)
    al = glow(d, 0.035, 1.0)
    if al < 0.05:
        return CLEAR
    return mix(hexc('#FFFDE8'), YELLOW, smooth(0.0, 0.03, d)) + (al,)


def make_clash(k):
    """clash_gold frame 0: the gold starburst (blade on blade); frame 1: the cyan-gold kick flash (CS2 R8)."""
    rnd = random.Random(100 + k)
    rays = [(rnd.uniform(0, 360), rnd.uniform(0.55, 1.0), rnd.uniform(0.02, 0.05)) for _ in range(16)]

    def paint(a, b):
        r = math.hypot(a, b)
        if r > 1.0:
            return CLEAR
        ang = math.degrees(math.atan2(a, b)) % 360
        ray = 0.0
        for c, ln, w in rays:
            da = abs((ang - c + 180) % 360 - 180) * math.pi / 180 * r
            if r < ln:
                ray = max(ray, glow(da, w * (1.2 - r), 1.0) * (1 - r / ln))
        core = glow(r, 0.42, 1.0)
        al = max(core, ray)
        if k == 1:
            al = max(al, glow(abs(r - 0.5), 0.06, 0.9))
        if al < 0.04:
            return CLEAR
        if k == 0:
            col = mix(WHITE, GOLD, smooth(0.05, 0.5, r))
        else:
            col = mix(WHITE, hexc('#7FF4FF'), smooth(0.05, 0.4, r)) if r < 0.55 else mix(hexc('#7FF4FF'), GOLD, smooth(0.5, 0.8, r))
        return col + (al,)
    return paint


def make_spark(k):
    """clash_spark frame 0 (a -0.125..0.125, b -0.5..0.5): a tapered spark streak (neutral white, tinted gold); frame 1:
    a jagged lightning arc (neutral, tinted orange)."""
    if k == 0:
        def paint(a, b):
            u = b + 0.5
            w = 0.03 * u + 0.004
            d = abs(a)
            al = glow(d, w + 0.02, 1.0) * smooth(0.0, 0.4, u) * (1 - smooth(0.92, 1.0, u))
            if al < 0.04:
                return CLEAR
            return ramp(GREYS, 0.5 * smooth(0.0, w + 0.02, d)) + (al,)
        return paint
    rnd = random.Random(7)
    pts = jag(rnd, 0.0, -0.48, 0.0, 0.48, 8, 0.2)

    def paint(a, b):
        d = poly_dist(a, b, pts)
        al = glow(d, 0.03, 1.0)
        if al < 0.04:
            return CLEAR
        return ramp(GREYS, 0.6 * smooth(0.0, 0.025, d)) + (al,)
    return paint


def paint_scarlet_line(a, b):
    """scarlet_line (a -1..1 the length, b -0.0625..0.0625): 홍련일섬's red slash line: a white-hot core, crimson edges,
    long tapering ends."""
    u = 1 - abs(a)
    w = 0.05 * u ** 0.35 + 0.004
    d = abs(b)
    al = glow(d, w + 0.012, 1.0) * smooth(0.0, 0.08, u)
    if al < 0.04:
        return CLEAR
    return mix(hexc('#FFF2F2'), CRIMSON, smooth(w * 0.15, w * 0.9, d) * 0.85 + 0.15 * (1 - u)) + (al,)


def paint_hit_cut(a, b):
    """hit_cut (a -1..1 the length, b -0.25..0.25): the cut her blade leaves across the player for a moment (12-22f): a long lens, a
    little bent, drawn out to a point at both ends: white-hot along its middle, crimson and torn at its edge."""
    u = 1 - a * a
    if u <= 0:
        return CLEAR
    d = abs(b - 0.09 * (u - 0.55)) / (0.165 * u ** 1.35 + 0.004)
    n = fbm(a * 7.0 + 9.0, b * 9.0 + 2.0)
    al = 1 - smooth(0.60 + 0.30 * n, 0.95 + 0.30 * n, d)
    if al < 0.05:
        return CLEAR
    return mix(mix(WHITE, hexc('#FFD9DE'), smooth(0.0, 0.3, d)), CRIMSON, smooth(0.25, 0.70, d)) + (al,)


# ----------------------------------------------------------------------------- petals, leaves, motes
def _petal_shape(a, b, width=0.55, notch=True):
    """a cherry-like petal along +b (base at b -0.9, notched tip at b 0.9): 0 outside .. 1 inside"""
    y = (b + 0.9) / 1.8
    if not 0 <= y <= 1:
        return 0.0
    hw = width * math.sin(math.pi * clamp01(y) ** 0.75)
    if notch and y > 0.8:
        hw *= 1 - 0.0
        if abs(a) < 0.12 * (y - 0.8) / 0.2:
            return 0.0
    return 1.0 if abs(a) <= hw else 0.0


def make_petal_big(k):
    """petal_big frame k (the CS1 petal, a red petal ~0.7 b at the card's scale): 0 whole, 1 cut (a thin glowing line across
    it), 2 split (the two halves apart, falling)."""
    def base(a, b):
        if _petal_shape(a, b, 0.62) <= 0:
            return CLEAR
        y = (b + 0.9) / 1.8
        vein = glow(abs(a), 0.025, 0.25) * (1 - y)
        col = mix(hexc('#FF6A84'), hexc('#B8122E'), 0.35 + 0.45 * y + 0.2 * fbm(a * 4, b * 4))
        col = mix(col, hexc('#FFB0C0'), vein)
        return col + (0.97,)

    def paint(a, b):
        if k == 0:
            return base(a, b)
        # the cut line: across the petal, rising slightly to the right
        line = b - (0.12 * a + 0.05)
        if k == 1:
            c = base(a, b)
            gl = glow(abs(line), 0.06, 1.0)
            if gl > 0.05 and (c[3] > 0 or abs(a) < 0.75):
                return over(mix(WHITE, hexc('#FFD0E0'), smooth(0.0, 0.06, abs(line))) + (gl,), c)
            return c
        # split: the upper half shifted up-right and turned, the lower half shifted down-left
        if line > 0:
            aa, bb = a - 0.14, b - 0.16
            ang = math.radians(-14)
        else:
            aa, bb = a + 0.12, b + 0.14
            ang = math.radians(10)
        ra = aa * math.cos(ang) - bb * math.sin(ang)
        rb = aa * math.sin(ang) + bb * math.cos(ang)
        if (rb - (0.12 * ra + 0.05) > 0) != (line > 0):
            return CLEAR
        c = base(ra, rb)
        edge = glow(abs(rb - (0.12 * ra + 0.05)), 0.05, 0.8)
        if c[3] > 0 and edge > 0.1:
            return mix(c[:3], hexc('#FFD0E0'), edge) + (c[3],)
        return c
    return paint


def make_small(k):
    """petals_small frame k (16 px): 0-2 cherry petals (pinks), 3 a heart-shaped petal, 4-6 leaves (neutral greys, the
    card tints them dark red / black), 7 a soft round mote (neutral)."""
    def paint(a, b):
        if k <= 2:
            ang = math.radians(25 * (k - 1))
            ra, rb = a * math.cos(ang) - b * math.sin(ang), a * math.sin(ang) + b * math.cos(ang)
            if _petal_shape(ra, rb, 0.55) <= 0:
                return CLEAR
            return mix(hexc('#FFD3E2'), hexc('#F27CA6'), 0.3 + 0.25 * k + 0.3 * (rb + 0.9) / 1.8) + (0.95,)
        if k == 3:
            x, y = a * 1.15, b * 1.15 + 0.15
            heart = (x * x + y * y - 0.6) ** 3 - x * x * y ** 3 <= 0
            if not heart:
                return CLEAR
            return mix(hexc('#FFC2D6'), hexc('#E25A8A'), clamp01(0.5 - 0.5 * b)) + (0.92,)
        if k <= 6:
            ang = math.radians(40 * (k - 5) + 20)
            ra, rb = a * math.cos(ang) - b * math.sin(ang), a * math.sin(ang) + b * math.cos(ang)
            y = (rb + 0.95) / 1.9
            if not 0 <= y <= 1:
                return CLEAR
            hw = 0.42 * math.sin(math.pi * y) ** 0.9
            if abs(ra) > hw:
                return CLEAR
            vein = glow(abs(ra), 0.05, 0.3)
            return ramp(GREYS, 0.55 + 0.35 * y - vein) + (0.95,)
        r = math.hypot(a, b)
        al = glow(r, 0.95, 1.0)
        if al < 0.05:
            return CLEAR
        return mix(WHITE, hexc('#E0E0E0'), r) + (al,)
    return paint


# ----------------------------------------------------------------------------- the moon halo, the disc
def make_halo(k):
    """moon_halo frame k (the card in front of the block moon, r 5 -> the halo to r ~6.2 at a 12.4-b card): 0 the white-blue
    P1 halo, 1 the red P2 halo; the centre clear (the block disc shows through)."""
    inner, outer = hexc('#F2FAFF') if k == 0 else hexc('#FFD2D6'), hexc('#8FB6FF') if k == 0 else hexc('#E8304A')

    def paint(a, b):
        r = math.hypot(a, b)
        if r < 0.78 or r > 1.0:
            return CLEAR
        rim = glow(abs(r - 0.81), 0.04, 0.9)
        haze = (1 - smooth(0.8, 1.0, r)) * 0.55
        wisp = 0.18 * smooth(0.5, 0.8, fbm(math.atan2(a, b) * 2 + 3, r * 6))
        al = min(1.0, max(rim, haze) + wisp * haze)
        if al < 0.04:
            return CLEAR
        return mix(inner, outer, smooth(0.8, 0.98, r)) + (al,)
    return paint


def make_disc(k):
    """disc frame k (the A7 moon disc, flat, unit radius): a spinning lilac sword-qi disc: a bright crescent rim on a
    translucent disc, the gold-white edge line (the A13 gold blade line), two spin phases."""
    off = 45.0 * k

    def paint(a, b):
        r = math.hypot(a, b)
        if r > 1.0:
            return CLEAR
        ang = (math.degrees(math.atan2(a, b)) + off) % 360
        rim = glow(abs(r - 0.9), 0.07, 1.0)
        cres = 0.0
        for c in (0.0, 180.0):
            da = abs((ang - c + 180) % 360 - 180)
            if da < 110:
                cres = max(cres, glow(abs(r - 0.78), 0.1 * (1 - da / 110), 0.9))
        fill = 0.32 * (1 - r) + 0.12
        al = min(1.0, max(rim, cres) + fill)
        col = mix(LILAC, RIM, max(rim, cres))
        if r > 0.95:
            col = mix(col, hexc('#FFF0B0'), 0.6)
        return col + (al,)
    return paint


# ----------------------------------------------------------------------------- the gate icon
def paint_gate_icon(a, b):
    """gate icon: a red lotus over a long blade (an upright single-edged sword, silver blade, dark grip, a brass guard)."""
    # the sword: blade from b -0.95 (grip end) up to the tip at b 0.95
    blade = abs(a - 0.02 * (b + 0.95)) < 0.07 * (1 - smooth(0.75, 0.97, b)) and -0.35 < b < 0.97
    grip = abs(a + 0.01) < 0.055 and -0.95 < b < -0.45
    guard = abs(b + 0.42) < 0.045 and abs(a) < 0.18
    out = CLEAR
    if blade:
        edge = smooth(0.0, 0.06, abs(a - 0.02 * (b + 0.95) + 0.04))
        out = mix(hexc('#F4F6FF'), hexc('#9AA0B8'), edge) + (1.0,)
    if grip:
        out = (mix(hexc('#2A1E34'), hexc('#6A3E8A'), 0.4 if int((b + 1) * 30) % 2 else 0.0)) + (1.0,)
    if guard:
        out = hexc('#C8A050') + (1.0,)
    # the red lotus in front of the blade's middle
    cx, cy = 0.0, -0.05
    dx, dy = a - cx, b - cy
    r = math.hypot(dx, dy)
    ang = math.degrees(math.atan2(dx, dy))
    lotus = 0.0
    if dy > -0.28 and r < 0.62:
        for kk in range(-3, 4):
            da = abs(ang - kk * 25.0)
            w = 12.0 * (1 - 0.3 * abs(kk) / 3)
            ln = 0.6 - 0.08 * abs(kk)
            if da < w and r < ln:
                lotus = max(lotus, 1 - da / w)
    if lotus > 0:
        col = mix(hexc('#FF6A84'), hexc('#B0102E'), 0.4 + 0.5 * smooth(0.2, 0.6, r))
        if lotus < 0.25:
            col = mix(col, hexc('#5A0814'), 0.6)
        out = col + (1.0,)
    if r < 0.12 and dy > -0.14:
        out = hexc('#FFD45A') + (1.0,)
    return out


# ----------------------------------------------------------------------------- HUD glyphs (x -1..1 left -> right, y -1..1 bottom -> top, the screen)
def glyph_flat(hx, al):
    def paint(x, y):
        return hexc(hx) + (al,)
    return paint


def glyph_pinkwhite(x, y):
    """the overexposed pink-white frame with a dark-red then gold diagonal line (CS1 C7)."""
    t = y - 0.5 * x
    red = glow(abs(t + 0.06), 0.05, 1.0)
    gold = glow(abs(t - 0.06), 0.04, 1.0)
    col = mix(hexc('#FFEAF3'), hexc('#FFD2E4'), smooth(0.0, 1.2, abs(x)))
    col = mix(col, hexc('#7A0A1E'), red)
    col = mix(col, hexc('#FFD24A'), gold)
    return col + (0.96,)


def glyph_vignette(x, y):
    """`vig` (§7.4.5): an edge-only dark vignette, the centre clear (0 alpha inside ~55 % of the screen)."""
    e = math.hypot(x * 0.92, y * 1.0)
    al = smooth(0.62, 1.22, e) * 0.8
    if al < 0.01:
        return CLEAR
    return mix(hexc('#2A0A16'), hexc('#05030A'), smooth(0.9, 1.3, e)) + (al,)
