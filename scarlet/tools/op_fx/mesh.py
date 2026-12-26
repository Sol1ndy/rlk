"""The models of the story's effects (rlk:op/fx/<name>): bags of flat faces, each one flat element of an item model turned freely (as tools/raiden/raiden_kit.mjs does it).

Frame of a model = the frame of an effect: x to the left, y up, z ahead, in blocks, the display's place at the origin. An item model reaches from -1.5 to 1.5 b, so a big one is
written smaller and its display enlarged by `scale` (SCALE[name]). Every free quadrangle is a rectangle whose picture is cut to its shape: patches() lays them out on one sheet.
"""
import math

import numpy as np

from . import paint as P
from .paint import SP

SHEETS = {}                                                   # texture -> function () -> rows x columns x 4 bytes (a moving one: its pictures below each other)
FRAMES = {}                                                   # texture -> (pictures, ticks a picture)
MODELS = {}                                                   # model -> (texture, [face], scale)
SCALE = {}


def _r(v):
    x = round(v, 4)
    return 0 if x == 0 else x


def sub(a, b): return tuple(x - y for x, y in zip(a, b))
def add(a, b): return tuple(x + y for x, y in zip(a, b))
def mul(a, k): return tuple(x * k for x in a)
def dot(a, b): return sum(x * y for x, y in zip(a, b))
def cross(a, b): return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
def norm(a): return math.sqrt(dot(a, a))
def unit(a): return mul(a, 1 / (norm(a) or 1e-12))
def lerp(a, b, t): return tuple(x + (y - x) * t for x, y in zip(a, b))


def face(o, x, y, uv, two=True):
    """a rectangle: middle o, half sides x (to the right as seen from the front) and y (up), uv = (u0, v0, u1, v1) of the sheet 0 .. 1 (left, top, right, bottom)"""
    return {'o': tuple(o), 'x': tuple(x), 'y': tuple(y), 'uv': uv, 'two': two}


def element(f, scale):
    k = 16 / scale
    md = lambda v: (-v[0], v[1], -v[2])
    r, u = unit(f['x']), unit(f['y'])
    n = cross(r, u)
    hw, hh = norm(f['x']) * k, norm(f['y']) * k
    O = (8 - f['o'][0] * k, 8 + f['o'][1] * k, 8 - f['o'][2] * k)
    X, U, Z = mul(md(r), -1), md(u), mul(md(n), -1)           # columns of the turn: e_x -> -r, e_y -> u, e_z -> -n
    by = math.asin(max(-1, min(1, -X[2])))
    if math.cos(by) > 1e-5:
        ax, az = math.atan2(U[2], Z[2]), math.atan2(X[1], X[0])
    else:
        ax, az = (math.atan2(U[0], U[1]) if X[2] < 0 else math.atan2(-U[0], U[1])), 0.0
    a, b = [_r(v) for v in (O[0] - hw, O[1] - hh, O[2])], [_r(v) for v in (O[0] + hw, O[1] + hh, O[2])]
    assert all(-16 <= v <= 32 for v in a + b), ('outside the model space', a, b)
    uv = [round(v * 16, 5) for v in f['uv']]
    el = {'from': a, 'to': b, 'faces': {'north': {'uv': uv, 'texture': '#0', 'tintindex': 0}}, 'shade': False}
    if f['two']:
        el['faces']['south'] = {'uv': [uv[2], uv[1], uv[0], uv[3]], 'texture': '#0', 'tintindex': 0}
    rot = {'x': _r(math.degrees(ax)), 'y': _r(math.degrees(by)), 'z': _r(math.degrees(az))}
    if any(rot.values()):
        el['rotation'] = {'origin': [_r(v) for v in O], **rot}
    return el


def model_json(name):
    tex, faces, scale = MODELS[name]
    return {'textures': {'0': f'rlk:op/fx/{tex}', 'particle': f'rlk:op/fx/{tex}'}, 'elements': [element(f, scale) for f in faces]}


def model(name, tex, faces):
    """scale: as small as the model space allows (its rectangles have to fit in before they are turned)"""
    far = max(max(abs(f['o'][0]) + norm(f['x']), abs(f['o'][1]) + norm(f['y']), abs(f['o'][2])) for f in faces)
    MODELS[name] = tex, faces, max(1.0, math.ceil(far / 1.5 * 20) / 20)
    SCALE[name] = MODELS[name][2]


def patches(quads, ppb, paint, width=256, fine=None):
    """Free quadrangles as faces with a picture of their own, cut to the shape. quads: [(p0, p1, q1, q0, s0, s1, kind)]: p0 .. p1 one side (it lies along the upper edge of the rectangle),
    q0 .. q1 the opposite one, s0 .. s1 the place along the shape, kind goes to the painter. paint(s, v, kind, k) -> (rgb, alpha) at the places s along and v = 0 .. 1 from p to q, for the
    picture k of the sheet. fine: {kind: texels a block} of its own. -> ([face], function (pictures) -> the sheet)"""
    cells, base = [], ppb
    for p0, p1, q1, q0, s0, s1, kind in quads:
        ppb = (fine or {}).get(kind, base)
        ax = unit(sub(p0, p1))                                # seen from ahead x runs to the left: the picture's right side is where x is small ... p1 is on the left, p0 on the right
        n = unit(cross(ax, sub(mul(add(p0, p1), 0.5), mul(add(q0, q1), 0.5))))
        ay = cross(n, ax)
        P2 = [(dot(sub(c, p1), ax), dot(sub(c, p1), ay)) for c in (p1, p0, q0, q1)]
        m = 0.75 / ppb                                        # a bit more than the shape, so that neighbours leave no gap
        x0, x1 = min(c[0] for c in P2) - m, max(c[0] for c in P2) + m
        y0, y1 = min(c[1] for c in P2) - m, max(c[1] for c in P2) + m
        w, h = max(2, math.ceil((x1 - x0) * ppb)), max(2, math.ceil((y1 - y0) * ppb))
        mid = add(p1, add(mul(ax, (x0 + x1) / 2), mul(ay, (y0 + y1) / 2)))
        cells.append([mid, mul(ax, (x1 - x0) / 2), mul(ay, (y1 - y0) / 2), (0, 0, w, h), (x0, x1, y0, y1), P2, s0, s1, kind])
    x = y = row = 0
    for c in sorted(cells, key=lambda c: -c[3][3]):           # the high ones first, row by row
        w, h = c[3][2:]
        if x + w > width:
            x, y, row = 0, y + row, 0
        c[3] = (x, y, w, h)
        x, row = x + w, max(row, h)
    height = -(-(y + row) // 16) * 16                         # whole steps of 16: an odd cell would cost the whole atlas its mipmaps

    def draw(k):
        out = np.zeros((height, width, 4), np.uint8)
        for _m, _x, _y, (cx, cy, w, h), (x0, x1, y0, y1), ((ax_, ay_), (bx, by), (cx_, cy_), (dx, dy)), s0, s1, kind in cells:
            ppb = (fine or {}).get(kind, base)
            X, Y = np.meshgrid(x0 + (np.arange(w) + 0.5) / w * (x1 - x0), y1 - (np.arange(h) + 0.5) / h * (y1 - y0))
            u, v = np.full(X.shape, 0.5), np.full(X.shape, 0.5)                                  # the place in the quadrangle: a = p1 (u 0), b = p0 (u 1), c = q0, d = q1
            for _ in range(12):
                fx = (1 - v) * ((1 - u) * ax_ + u * bx) + v * ((1 - u) * dx + u * cx_) - X
                fy = (1 - v) * ((1 - u) * ay_ + u * by) + v * ((1 - u) * dy + u * cy_) - Y
                ux, uy = (1 - v) * (bx - ax_) + v * (cx_ - dx), (1 - v) * (by - ay_) + v * (cy_ - dy)
                vx, vy = (1 - u) * (dx - ax_) + u * (cx_ - bx), (1 - u) * (dy - ay_) + u * (cy_ - by)
                dt = ux * vy - uy * vx
                dt = np.where(np.abs(dt) < 1e-6, 1e-6, dt)
                u, v = np.clip(u - (fx * vy - fy * vx) / dt, -1, 2), np.clip(v - (ux * fy - uy * fx) / dt, -1, 2)
            eu, ev = 0.75 / ppb / max(1e-3, math.hypot(bx - ax_, by - ay_)), 0.6 / ppb / max(1e-3, math.hypot((dx + cx_ - ax_ - bx) / 2, (dy + cy_ - ay_ - by) / 2))
            inside = (u > -eu) & (u < 1 + eu) & (v > -ev) & (v < 1)
            rgb, al = paint(s1 + (s0 - s1) * np.clip(u, 0, 1), np.clip(v, 0, 1), kind, k)
            q = np.zeros((h, w, 4), np.uint8)
            q[..., :3] = np.clip(np.round(np.broadcast_to(rgb, (h, w, 3)) * 51) * 5, 0, 255)
            q[..., 3] = np.where(inside, np.round(al * 255), 0)
            q[q[..., 3] < 26] = 0
            out[cy:cy + h, cx:cx + w] = q
        return out
    faces = [face(m, ax, ay, (cx / width, cy / height, (cx + w) / width, (cy + h) / height)) for m, ax, ay, (cx, cy, w, h), *_ in cells]
    return faces, lambda frames: np.concatenate([draw(k) for k in range(frames)])


def pnoise(seed, x, y, py):
    """soft noise that comes round again after py in y"""
    iy, fy = np.floor(y), y - np.floor(y)
    fy = fy * fy * (3 - 2 * fy)
    return SP.value(seed, x, np.mod(iy, py)) * (1 - fy) + SP.value(seed, x, np.mod(iy + 1, py)) * fy


# ---------------------------------------------------------------------------------------------------------------- the wave
# A bow of 14 b that flies ahead with its middle, its ends swept back and up: the cross-section is a wedge, its thin edge ahead: an upper skin that runs back (flat in the middle,
# so that a camera behind the edge looks over it; steep towards the ends, so that it stands on both sides of the picture) and a lower skin that falls away. From the front the two
# are one dark crescent with a white line in it, from the side a scythe, from behind an open bowl with a bright rim.
W_HALF, W_BACK, W_RISE = 7.0, 5.6, 5.3                        # half its width; how far the ends lie behind the middle; how high above it
W_ROLL = 20.0                                                 # one end is higher
W_ARC = math.radians(78)
W_N = 22                                                      # pieces from end to end
W_PPB, W_FINE, W_WET, W_LINE = 34, 40, 34, 0.34               # texels a block, those of the edge itself, those of the water (the lens rides a block above it: with 18 its lightning was a flight of stairs); how high the face is that carries the edge


def w_roll(p):
    c, s = math.cos(math.radians(W_ROLL)), math.sin(math.radians(W_ROLL))
    return (p[0] * c - p[1] * s, p[0] * s + p[1] * c, p[2])


def w_edge(s):
    """the leading edge, s = -1 .. 1 from end to end"""
    a = s * W_ARC
    return w_roll((W_HALF * math.sin(a) / math.sin(W_ARC), W_RISE * abs(s) ** 1.7, -W_BACK * abs(s) ** 2.4))


def w_long(s, low):
    """how far a skin runs back from the edge, in blocks (s may be an array)"""
    m = np.abs(s)
    w = SP.sstep(0.05, 0.75, m)
    return np.maximum(0.03, (2.5 - 0.4 * w if low else 1.8 + 2.0 * w) * np.maximum(0.0, 1 - m ** 2.3) ** 0.75)


def w_skin(s, low):
    """(from the edge to the end of the skin) as a vector"""
    g = 1 if s > 0 else -1
    w = float(SP.sstep(0.05, 0.75, np.array(abs(s))))
    d = lerp((0, -0.78, -0.62), (0.62 * g, -0.24, -0.76), w) if low else lerp((0, 0.10, -0.99), (-0.52 * g, 0.36, -0.78), w)
    return w_roll(mul(unit(d), float(w_long(np.array(s), low))))


def wave_quads(s0=-1.0, s1=1.0):
    n = round(W_N * (s1 - s0) / 2)
    out = []
    for i in range(n):
        a, b = s0 + (s1 - s0) * i / n, s0 + (s1 - s0) * (i + 1) / n
        ea, eb = w_edge(a), w_edge(b)
        for low in (False, True):
            out.append((ea, eb, add(eb, w_skin(b, low)), add(ea, w_skin(a, low)), a, b, low))
        up = [mul(unit(sub(w_skin(q, False), w_skin(q, True))), W_LINE / 2 * (1 - 0.6 * abs(q))) for q in (a, b)]      # the edge itself: a narrow face that looks ahead, room for a line that wanders
        fw = [mul(unit(add(w_skin(q, False), w_skin(q, True))), -0.05) for q in (a, b)]
        out.append((add(add(ea, up[0]), fw[0]), add(add(eb, up[1]), fw[1]), add(sub(eb, up[1]), fw[1]), add(sub(ea, up[0]), fw[0]), a, b, 'edge'))
    return out


# The water that its belly throws up on both sides of the middle, forwards and outwards; the middle stays free (there it is stopped, and there one who rides in it looks out). It belongs
# to the model, so it goes where the wave goes. (foot points (x, z) from the middle outwards, how high)
SPRAY = {'sprayr': (((-0.8, 0.10), (-2.6, -0.05), (-4.6, -0.75), (-6.5, -1.95)), 2.4), 'sprayl': (((0.9, 0.10), (2.0, 0.0), (3.4, -0.40), (4.8, -1.15)), 1.7)}
W_FLOOR = -1.46                                               # the water, seen from the wave's place
_sprays = {}


def ahead(foot, i):
    """the direction (x, z) from the foot point i away from the wave"""
    (x0, z0), (x1, z1) = foot[max(0, i - 1)], foot[min(len(foot) - 1, i + 1)]
    ln = math.hypot(x1 - x0, z1 - z0)
    return -(z1 - z0) / ln * (1 if x1 > x0 else -1), abs(x1 - x0) / ln


def spray_quads(side):
    foot, high = SPRAY[side]
    n, g = len(foot) - 1, 1 if foot[-1][0] > 0 else -1
    top = []
    for i, (x, z) in enumerate(foot):
        nx, nz = ahead(foot, i)
        top.append((x + high * (0.42 * nx + 0.22 * g), W_FLOOR + high * 0.92, z + high * 0.42 * nz))
    low = [(x, W_FLOOR, z) for x, z in foot]
    return [(top[i], top[i + 1], low[i + 1], low[i], i / n, (i + 1) / n, side) for i in range(n)]


def foam_quads():
    """the foam on the water before its foot, from one end of the spray to the other"""
    foot = SPRAY['sprayl'][0][::-1] + SPRAY['sprayr'][0]
    wide = (0.5, 1.0, 1.1, 0.8, 0.8, 1.2, 1.3, 0.5)
    y, out = W_FLOOR + 0.10, []
    rim = [(x + wide[i] * ahead(foot, i)[0], y, z + wide[i] * ahead(foot, i)[1]) for i, (x, z) in enumerate(foot)]
    return [(rim[i], rim[i + 1], (foot[i + 1][0], y, foot[i + 1][1] - 0.1), (foot[i][0], y, foot[i][1] - 0.1), i, i + 1, 'foam') for i in range(len(foot) - 1)]


def foam_paint(s, v):
    """water churned up at its foot: strands that its flight has drawn long, torn before and behind; most of it has the pale blue of the water, only its crests are white"""
    ends = np.minimum(1, 1.6 * np.minimum(s, len(SPRAY['sprayl'][0]) * 2 - 1 - s))
    x = s + 0.10 * (P.fbm(1195, s * 5 + 11, v * 2.5, 2) - 0.5)
    n = 0.46 * P.fbm(1196, x * 13 + 20, v * 1.5 + 3, 3) + 0.32 * P.fbm(1198, x * 4.1 + 9, v * 0.8 + 5, 3) + 0.22 * P.lace(1197, x * 2.4 + 30, v * 0.7, 2.6)
    much = SP.sstep(0.02, 0.62, v) * SP.sstep(1.04, 0.80, v) * ends                              # how much of the water is torn there
    over = n - (0.76 - 0.36 * much)                                                             # how high it stands
    tone = np.clip(0.18 + 3.4 * over + 0.30 * (P.fbm(1199, x * 22, v * 5, 2) - 0.5), 0, 1)
    rgb = np.stack([np.interp(tone, [t for t, _ in P.WATER], [c[i] / 255 for _, c in P.WATER]) for i in range(3)], -1)
    return rgb, np.where((over > 0) & (ends > 0.02), 1.0, 0.0)


def spray_paint(s, v, side, k):
    """water torn up by something that runs over it: many thin strands flung outwards, most of them low, a few high; they wander outwards, half the way to the next one every picture"""
    if (side, k) not in _sprays:
        foot, high = SPRAY[side]
        w, h, g = round(sum(math.dist(a, b) for a, b in zip(foot, foot[1:])) * W_WET), round(high * W_WET), W_WET / 18
        n, rnd, jets = round(w / (3.4 * g)), SP.Rng(1191), []
        for i in range(-2, n + 1):
            u, big, lean, half = (i + rnd(-0.45, 0.45) + k / 2) / n, rnd(0, 1), rnd(0.25, 0.95), rnd(0.7, 2.2)
            up = (0.22 + 0.78 * big ** 1.7) * float(SP.sstep(0.06, 0.52, u) * (1 - SP.sstep(0.80, 1.06, u)) ** 0.5)          # low next to the middle: there the lens looks through
            if up > 0.05:
                jets.append((u * w, lean * (0.5 + 0.7 * u), (h - 3) * up, half * g * (0.7 + 0.6 * big)))
        _sprays[side, k] = P.water(w, h, 1191, jets, 1.0, 0.30, 0.55)
    a = _sprays[side, k]
    h, w = a.shape[:2]
    t = a[np.clip((v * h).astype(int), 0, h - 1), np.clip((s * w).astype(int), 0, w - 1)] / 255
    return t[..., :3], np.where(t[..., 3] > 0.45, 1.0, 0.0)


_veins = {}


def wave_veins(x, d, k):
    """a few bent threads of lightning in the flesh, off the edge and back: how near a place (blocks along, blocks behind the edge) lies to one"""
    if k not in _veins:
        rnd = SP.Rng(1180 + k)
        _veins[k] = []
        for i in range(8):
            x0 = -10 + 2.6 * i + rnd(-1.1, 1.1)
            p = SP.jag((x0, rnd(0.0, 0.3)), (x0 + rnd(-1.6, 1.6), rnd(1.0, 2.8)), 0.20, rnd, 4)
            _veins[k].append((p, 1.0))
            j = int(rnd(4, 11))
            _veins[k].append((SP.jag(p[j], (p[j][0] + rnd(-0.9, 0.9), p[j][1] + rnd(0.3, 0.9)), 0.22, rnd, 3), 0.7))
    out = np.zeros(np.broadcast(x, d).shape)
    for pts, w in _veins[k]:
        if x.min() > max(p[0] for p in pts) + 0.2 or x.max() < min(p[0] for p in pts) - 0.2:
            continue
        for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
            dx, dy = x1 - x0, y1 - y0
            t = np.clip(((x - x0) * dx + (d - y0) * dy) / (dx * dx + dy * dy + 1e-9), 0, 1)
            out = np.maximum(out, w * np.clip(1.5 - np.hypot(x - x0 - dx * t, d - y0 - dy * t) / 0.018, 0, 1))
    return out


def w_glow(x, k):
    """how strong the edge is at the place x (blocks along) in the picture k, 0 .. 1: it swells and nearly goes out, never the same twice"""
    return np.clip(1.5 * (0.62 * SP.value(1141, x * 0.62 + 50, k * 0.9 + 7) + 0.38 * SP.value(1142, x * 2.3 + 50, k * 1.7 + 7)) - 0.28, 0, 1)


def edge_paint(s, v, k):
    """the edge itself: no ruled line but a torn one. It wanders, swells and thins; thinner threads leave it and come back, small tongues lick off it backwards"""
    x, h = s * 11, (0.5 - v) * W_LINE
    n = lambda seed, f, g=1.3: SP.value(seed, x * f + 60, k * g + 11)
    glow = w_glow(x, k)
    mid = 0.045 * (2 * n(1143, 0.9) - 1) + 0.022 * (2 * n(1144, 3.7, 2.1) - 1)
    half = 0.008 + 0.058 * glow ** 1.4 * (0.45 + 0.9 * n(1145, 2.9, 2.3))
    d = np.abs(h - mid)
    tongue = (h > mid) & (h - mid < 0.17 * np.clip(2.1 * SP.value(1146, x * 5.3 + 60 - 6 * h, k * 2.7 + 3) - 1.05, 0, 1) * (0.35 + 0.65 * glow))
    rgb, al = np.zeros((*np.broadcast(s, v).shape, 3)), np.zeros(np.broadcast(s, v).shape)
    for seed, wide, tone in ((1151, 0.13, (0.46, 0.29, 0.86)), (1155, 0.09, (0.62, 0.42, 0.97))):
        c = mid + wide * (2 * n(seed, 1.35) - 1)
        on = (np.abs(h - c) < 0.007 + 0.013 * n(seed + 1, 4.1, 2.2)) & (n(seed + 2, 1.9, 1.9) > 0.40)
        rgb, al = np.where(on[..., None], tone, rgb), np.where(on, 1.0, al)
    rgb, al = np.where(tongue[..., None], (0.60, 0.40, 0.96), rgb), np.where(tongue, 1.0, al)
    on = d < half
    body = P.mix((0.58, 0.38, 0.95), P.FLESH, SP.sstep(0.05, 0.45, glow))
    rgb, al = np.where(on[..., None], body, rgb), np.where(on, 1.0, al)
    core = d < half * SP.sstep(0.18, 0.75, glow) * 0.72
    return np.where(core[..., None], P.CORE, rgb), al


def wave_paint(s, v, kind, k):
    """dark flesh drawn back from a white line into tatters; its threads run from the edge to the ragged end, a quarter of their way every picture; fine lightning in it, new every time"""
    if kind in SPRAY:
        return spray_paint(s, v, kind, k)
    if kind in ('edge', 'foam'):
        return foam_paint(s, v) if kind == 'foam' else edge_paint(s, v, k)
    seed = 1130 if kind else 1100
    ln = w_long(s, bool(kind))
    d, x = v * ln, s * 11                                     # blocks behind the edge, about blocks along it
    flow = lambda sd, fx, fy: pnoise(sd, x * fx + 60 + 1.1 * v, v * fy - fy * k / 4 + 40 * fy, fy)
    fine = 0.6 * flow(seed, 1.5, 2) + 0.4 * flow(seed + 1, 4.0, 4)
    broad = 0.7 * SP.value(seed + 3, x * 0.5 + 40, 0.9 * v + 9) + 0.3 * SP.value(seed + 4, x * 1.3 + 40, 1.8 * v + 9)
    reach = np.clip(0.66 + 0.80 * (broad - 0.42) + 0.55 / np.maximum(ln, 0.6) * (fine - 0.5), 0.10, 1)
    solid = (v < reach) | (d < 0.10)
    glow = w_glow(x, k)
    hot = np.clip(1 - d / (0.28 + 0.75 * glow), 0, 1) * (0.55 + 0.45 * glow)
    hair = pnoise(seed + 6, x * 9 + 60 + 2.5 * v, v * 2 - 2 * k / 4 + 80, 2)
    thread = SP.sstep(0.46, 0.80, 0.62 * fine + 0.38 * hair) * SP.sstep(1.05, 0.1, v / reach)
    c = P.mix((0.080, 0.048, 0.175), (0.235, 0.145, 0.50), np.clip(0.8 * hot + 0.75 * thread + 0.7 * (broad - 0.45), 0, 1))
    c = P.mix(c, P.FLESH, np.clip(0.95 * hot ** 2.6 + thread * (0.24 + 0.70 * hot), 0, 1))
    vein = wave_veins(x, d, 2 * k + (1 if kind else 0)) * (v < reach - 0.04) * (0.0 if k == 2 else 1.0)
    c = P.mix(c, P.mix(P.FLESH, P.CORE, SP.sstep(1.6, 0.2, d)), np.where(vein > 0.2, 0.35 + 0.6 * vein, 0.0))
    line = (d < 0.012 + 0.060 * glow ** 1.3)[..., None]
    return np.where(line, P.mix(P.FLESH, P.CORE, SP.sstep(0.25, 0.70, glow)), c), np.where(solid, 1.0, 0.0)


_parts = [wave_quads(-1.0, 0.0), wave_quads(0.0, 1.0), spray_quads('sprayr'), spray_quads('sprayl'), foam_quads()]
_faces, _draw = patches(sum(_parts, []), W_PPB, wave_paint, 512, {'edge': W_FINE, 'foam': W_WET, 'sprayl': W_WET, 'sprayr': W_WET})
_right, _left, _sr, _sl, _foam = [_faces[sum(map(len, _parts[:i])):][:len(p)] for i, p in enumerate(_parts)]
SHEETS['wave'], FRAMES['wave'] = (lambda: _draw(4)), (4, 2)
model('wave', 'wave', _faces)
model('half_r', 'wave', _right + _sr)
model('half_l', 'wave', _left + _sl)


# ---------------------------------------------------------------------------------------------------------------- the cut
# What the blade leaves in the air while it cuts: a crescent in the plane of the cut, seen for three ticks. Its head lies straight ahead, the tail runs back over the right side (the blade
# goes from right to left); scene a turns it with the blade.
S_OUT, S_WIDE, S_ARC, S_N, S_PPB = 3.25, 1.05, math.radians(150), 14, 64


def sweep_quads():
    at = lambda u, r: (-r * math.sin(u * S_ARC), 0.0, r * math.cos(u * S_ARC))
    out = []
    for i in range(S_N):
        a, b = i / S_N, (i + 1) / S_N
        ra, rb = (S_OUT - S_WIDE * max(0.12, 1 - u) ** 0.7 for u in (a, b))
        out.append((at(a, S_OUT), at(b, S_OUT), at(b, rb), at(a, ra), a, b, 'cut'))
    return out


def sweep_paint(s, v, kind, k):
    """white at the rim the point has just drawn, then violet, then the dark of the wave with thin bright threads in it, which run along the cut; it narrows and comes apart towards the tail"""
    x, deep = s * S_ARC * 3, v / (1 - 0.62 * s)
    long_ = 0.55 * SP.value(1301, x * 0.55 + 40, v * 13 + 40) + 0.45 * SP.value(1302, x * 1.4 + 40, v * 31 + 40)
    fine = SP.value(1303, x * 0.8 + 40, v * 57 + 40)
    rim = (0.020 + 0.060 * SP.value(1304, x * 0.8 + 40, 0 * v + 5) + 0.030 * SP.value(1305, x * 4.3 + 40, 0 * v + 5)) * (1 - 0.7 * s)
    heat = np.clip(1 - 1.9 * deep, 0, 1) ** 1.5
    t = heat + (0.75 * SP.sstep(0.62, 0.95, fine) + 0.30 * (long_ - 0.5)) * (1 - heat) * np.clip(1.15 - deep, 0, 1)
    rgb = P.mix(P.mix((0.085, 0.05, 0.21), (0.33, 0.19, 0.70), SP.sstep(0.05, 0.34, t)), (0.78, 0.64, 1.0), SP.sstep(0.34, 0.78, t))
    rgb = np.where(((v < rim) | (t > 0.90))[..., None], P.mix(P.CORE, P.FLESH, SP.sstep(0.45, 0.95, s)), rgb)
    on = (long_ > 0.20 + 0.30 * s + 0.46 * np.clip(deep, 0, 1.4) ** 1.7) | (v < rim)
    return rgb, np.where(on, 1.0, 0.0)


_cut, _draw_cut = patches(sweep_quads(), S_PPB, sweep_paint)
SHEETS['sweep'] = lambda: _draw_cut(1)
model('sweep', 'sweep', _cut)
