#!/usr/bin/env python3
"""What flies about the avatar in a perfect dodge: streaks, flakes, threads and embers that burst from her in tick 0, hang almost still while the world is slow
(to tick 9) and are carried off when it runs again. Imported by tools/build_combat_fx.py.

Every piece is one item display with a small model of its own (several streaks, flakes or embers in one). The tint of its item, MARK, tells the item shader
(tools/scarlet_item.vsh) that it is one of them: it has a light of its own and leaves a mark in the picture's alpha, so the screen effect (tools/post_fx/pdodge.fsh)
keeps its colour while the world is grey. For that the texture has no half-transparent texel, and its colours are those of the ink the avatar is painted in.

Where a piece is made (PIECES): x to her left, y up, z before her, in blocks from her feet in that tick; so what is made in the ticks after 0 lies along her way.
"""
import json
import math

NS = 'dodge'
MARK = 200 * 65536 + 45 * 256 + 37
SIZE = 64                             # the texture, px
LAST = 22                             # the last real tick in which something of it is seen
INK = [(0.105, 0.028, 0.046), (0.300, 0.070, 0.112), (0.590, 0.185, 0.255), (0.805, 0.405, 0.450), (0.955, 0.765, 0.750)]       # rlk_wine in tools/scarlet_item.fsh


def luma(c):
    return 0.299 * c[0] + 0.587 * c[1] + 0.114 * c[2]


def ink(y):
    """the ink of that brightness (0.05 .. 0.82)"""
    y = min(max(y, luma(INK[0])), luma(INK[-1]))
    for a, b in zip(INK, INK[1:]):
        if y <= luma(b) + 1e-9:
            k = (y - luma(a)) / (luma(b) - luma(a))
            return tuple(p + (q - p) * k for p, q in zip(a, b))
    return INK[-1]


def rolls(seed):
    """deterministic numbers in 0 .. 1"""
    s = seed * 7919 + 12345
    while True:
        s = (s * 1103515245 + 12345) & 0x7fffffff
        yield s / 0x80000000


# ------------------------------------------------------------------------------------------------- the texture
# (all in px of the texture: three flakes of 16 x 16 in the first row; four streaks, 4 x 32, their length downwards; the thread, its length to the right; embers)
FLAKE = [(0, 0), (16, 0), (32, 0)]
STREAK = [(4 * k, 16) for k in range(4)]
THREAD = (16, 16, 48, 4)
EMBER = [(16 + 4 * k, 24) for k in range(4)]


def texture():
    from PIL import Image
    im = Image.new('RGBA', (SIZE, SIZE), (0, 0, 0, 0))

    def put(x, y, v):
        im.putpixel((x, y), (*(int(c * 255 + 0.5) for c in ink(v)), 255))
    for k, (x0, y0) in enumerate(FLAKE):                                     # a torn shred: pointed at both ends, ragged at both sides, one side lit
        r = rolls(40 + k)
        tear = [[next(r) for _ in range(16)] for _ in range(2)]
        for y in range(16):
            v = (y + 0.5) / 16
            mid = 0.9 * math.sin(2.4 * v + 0.9 * k) - 0.6
            wide = 4.6 * math.sin(math.pi * v ** (0.75 + 0.35 * k)) ** 0.8
            lo, hi = mid - wide * (0.45 + 0.75 * tear[0][y]), mid + wide * (0.45 + 0.75 * tear[1][y])
            for x in range(16):
                u = x + 0.5 - 8
                if lo <= u <= hi:
                    s = (u - lo) / max(hi - lo, 1.0)
                    put(x0 + x, y0 + y, 0.115 + 0.13 * s + (0.24 if hi - u < 1.0 else 0.0) + 0.05 * (next(r) - 0.5))
    for k, (x0, y0) in enumerate(STREAK):
        hot, low, at = ((0.68, 0.20, 0.38), (0.52, 0.15, 0.45), (0.80, 0.26, 0.30), (0.38, 0.13, 0.50))[k]      # its brightest, its ends, where the brightest is
        for y in range(32):
            t = (y + 0.5) / 32
            v = low + (hot - low) * math.exp(-((t - at) / 0.26) ** 2)
            for x in range(4):
                put(x0 + x, y0 + y, v)
    x0, y0, n, h = THREAD
    for x in range(n):
        t = (x + 0.5) / n
        for y in range(h):
            put(x0 + x, y0 + y, 0.52 * (1 - t) ** 1.2 + 0.13)
    for k, (x0, y0) in enumerate(EMBER):
        for y in range(4):
            for x in range(4):
                put(x0 + x, y0 + y, (0.66, 0.42, 0.30, 0.20)[k])
    return im


# ------------------------------------------------------------------------------------------------- the models (blocks about the middle of the piece)
def uv(x, y, w, h):
    s = 16 / SIZE
    return [round(v * s, 4) for v in (x, y, x + w, y + h)]


def box(mid, size, turn, faces):
    """a box round `mid` (blocks), turned about it by degrees x, then y, then z"""
    lo, hi = ([round(8 + 16 * (m + f * s / 2), 4) for m, s in zip(mid, size)] for f in (-1, 1))
    assert min(lo) >= -16 and max(hi) <= 32, (mid, size)
    e = {'from': lo, 'to': hi, 'shade': False, 'faces': {f: {'uv': u, 'texture': '#0', 'tintindex': 0} for f, u in faces.items()}}
    if any(turn):
        e['rotation'] = {'origin': [round(8 + 16 * m, 4) for m in mid], **{k: round(v, 3) for k, v in zip('xyz', turn)}}
    return e


def streaks(seed, n, wide=0.60, high=0.28, deep=0.24):
    """parallel strokes, thin and of any length; a stroke is a short thick box in a longer thin one"""
    r, out = rolls(seed), []
    for i in range(n):
        ang, rad = 2 * math.pi * next(r), math.sqrt(next(r))
        mid = (wide * rad * math.cos(ang), high * rad * math.sin(ang), deep * (2 * next(r) - 1))
        long, thick, k = 0.13 + 0.36 * next(r) ** 1.7, 0.014 + 0.012 * next(r), int(4 * next(r))
        turn = (14 * (next(r) - 0.5), 0, 13 * (next(r) - 0.5))
        x, y = STREAK[k]
        for t, l, f in ((thick, long * 0.6, (y + 6, 20)), (thick * 0.5, long, (y, 32))):
            out.append(box(mid, (t, l, t), turn, {s: uv(x, f[0], 4, f[1]) for s in ('north', 'south', 'east', 'west')}))
    return out


def flakes(seed, n, far=0.46):
    """torn shreds, each bent along its middle"""
    r, out = rolls(seed), []
    for i in range(n):
        ang, up = 2 * math.pi * (i + 0.7 * next(r)) / n, 1.5 * (next(r) - 0.5)
        d = far * (0.45 + 0.55 * next(r))
        mid = (d * math.cos(ang), d * up * 0.7, d * math.sin(ang))
        long, bent, turn = 0.07 + 0.13 * next(r) ** 1.5, 14 + 22 * next(r), (360 * next(r), 360 * next(r), 360 * next(r))
        x, y = FLAKE[int(3 * next(r))]
        # its two halves meet in the middle line: each is a box about its own middle, moved there in the flake's own frame
        for s in (-1, 1):
            m = mul(matrix(turn), matrix((0, bent * s, 0)))
            u = uv(x if s < 0 else x + 8, y, 8, 16)
            out.append(box([a + b for a, b in zip(mid, turned(m, (s * long / 4, 0, 0)))], (long / 2, long, 0), euler(m), {'south': u, 'north': [u[2], u[1], u[0], u[3]]}))
    return out


def thread(seed, long, loops, deep, n=44):
    """a hair in the air: a long thin line that crosses itself in a loose loop or two and runs out at both ends.
    long = its length, loops = for each: where along it the loop lies, how much of the length it takes, how much of a whole turn it makes; deep = how far it leaves its plane"""
    r = rolls(seed)
    way, side, p, q = 2 * math.pi * next(r), 1 if next(r) < 0.5 else -1, (0.0, 0.0, 0.0), []
    a, b, step = 2 * math.pi * next(r), 2 * math.pi * next(r), long / n
    for i in range(n + 1):
        q.append(p)
        t = (i + 0.5) / n
        way += side * sum(2 * math.pi * k * math.exp(-((t - c) / w) ** 2) / (w * n * math.sqrt(math.pi)) for c, w, k in loops) + 1.7 * math.sin(a + 6.0 * t) / n
        p = (p[0] + math.cos(way) * step, p[1] + math.sin(way) * step, p[2] + deep * math.cos(b + 4.0 * t) * step)
    mid = [(min(c) + max(c)) / 2 for c in zip(*q)]
    out = []
    x, y, w, h = THREAD
    for i in range(n):
        v, m = [b - a for a, b in zip(q[i], q[i + 1])], [(a + b) / 2 - c for a, b, c in zip(q[i], q[i + 1], mid)]
        turn = euler(mul(matrix((0, 0, math.degrees(math.atan2(v[1], v[0])))), matrix((0, -math.degrees(math.atan2(v[2], math.hypot(v[0], v[1]))), 0))))
        thick = 0.005 + 0.010 * math.sin(math.pi * min(1.0, 0.18 + 0.82 * i / n))
        u = uv(x + w * i / n, y, w / n, h)
        out.append(box(m, (math.hypot(*v) * 1.12, thick, thick), turn, {f: u for f in ('north', 'south', 'up', 'down')}))
    return out


def embers(seed, n, far=0.55):
    r, out = rolls(seed), []
    for i in range(n):
        ang, d = 2 * math.pi * next(r), far * math.sqrt(next(r))
        s = 0.012 + 0.022 * next(r) ** 2
        x, y = EMBER[int(4 * next(r))]
        out.append(box((d * math.cos(ang), 0.9 * far * (2 * next(r) - 1), d * math.sin(ang)), (s, s, s), (45, 0, 45), {f: uv(x, y, 4, 4) for f in ('north', 'south', 'east', 'west', 'up', 'down')}))
    return out


def mul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)] for i in range(3)]


def turned(m, v):
    return [sum(m[i][k] * v[k] for k in range(3)) for i in range(3)]


def matrix(e):
    """degrees x, then y, then z (the order of a model's element) -> a rotation matrix"""
    (ca, sa), (cb, sb), (cc, sc) = ((math.cos(math.radians(v)), math.sin(math.radians(v))) for v in e)
    return mul([[cc, -sc, 0], [sc, cc, 0], [0, 0, 1]], mul([[cb, 0, sb], [0, 1, 0], [-sb, 0, cb]], [[1, 0, 0], [0, ca, -sa], [0, sa, ca]]))


def euler(m):
    y = math.asin(max(-1.0, min(1.0, -m[2][0])))
    if abs(math.cos(y)) < 1e-6:
        return math.degrees(math.atan2(-m[1][2], m[1][1])), math.degrees(y), 0.0
    return math.degrees(math.atan2(m[2][1], m[2][2])), math.degrees(y), math.degrees(math.atan2(m[1][0], m[0][0]))


MODELS = {
    'streaks_0': lambda: streaks(3, 11), 'streaks_1': lambda: streaks(8, 7, 0.34, 0.20), 'streaks_2': lambda: streaks(15, 9, 0.44, 0.30),
    'flakes_0': lambda: flakes(5, 7), 'flakes_1': lambda: flakes(12, 5), 'flakes_2': lambda: flakes(21, 6),
    'thread_0': lambda: thread(4, 2.6, ((0.42, 0.22, 0.95),), 0.45), 'thread_1': lambda: thread(18, 2.2, ((0.34, 0.24, 0.85),), 0.50),
    'thread_2': lambda: thread(6, 2.4, ((0.55, 0.20, 0.90),), 0.55),
    'embers_0': lambda: embers(4, 9), 'embers_1': lambda: embers(13, 8),
}


# ------------------------------------------------------------------------------------------------- the pieces
def at(x, y, z, size, turn=(0, 0, 0)):
    """a state: the place of its middle (x to her left, y up, z before her, blocks from her feet), its size (one number, or three), its turn in degrees"""
    return (x, y, z), (size if isinstance(size, tuple) else (size,) * 3), turn


# the model, the tick in which it is made, its states: as made; burst out (reached two ticks later); at the end of the slow part (tick 9); carried off
# (from `go` on, reached at `end`: there it is gone)
PIECES = [
    ('streaks_0', 0, [at(-0.34, 0.52, 0.05, (0.6, 0.5, 0.6), (0, 0, 27)), at(-0.82, 0.52, 0.00, 1.1, (0, 0, 30)), at(-0.90, 0.45, 0.00, (1.15, 1.0, 1.15), (0, 0, 32)), at(-1.10, 0.75, 0.00, (0.9, 0.0, 0.9), (0, 0, 38))], 10, 15),
    ('flakes_0', 0, [at(0.00, 0.85, 0.00, 0.45), at(0.10, 0.95, -0.05, 1.40, (0, 20, 6)), at(0.12, 0.84, -0.05, 1.52, (6, 34, 10)), at(0.45, 1.50, 0.20, 0.0, (40, 130, 60))], 10, 18),
    ('embers_0', 0, [at(0.00, 0.80, 0.00, 0.40), at(-0.05, 0.85, 0.00, 1.45, (0, 15, 0)), at(-0.05, 0.92, 0.00, 1.60, (0, 28, 0)), at(0.05, 1.60, 0.10, (1.2, 1.4, 1.2), (0, 70, 0))], 10, 22),
    ('streaks_1', 1, [at(0.24, 0.34, 0.02, (0.5, 0.4, 0.5), (0, 0, 24)), at(0.70, 0.38, 0.05, 1.1, (0, 0, 27)), at(0.77, 0.32, 0.05, (1.15, 1.0, 1.15), (0, 0, 28)), at(0.95, 0.60, 0.00, (0.8, 0.0, 0.8), (0, 0, 30))], 10, 14),
    ('flakes_1', 1, [at(-0.10, 0.60, 0.00, 0.45, (0, 70, 0)), at(-0.72, 0.80, 0.02, 1.40, (0, 92, 10)), at(-0.79, 0.69, 0.02, 1.50, (8, 104, 16)), at(-1.30, 1.25, 0.25, 0.0, (50, 200, 40))], 10, 18),
    ('thread_0', 1, [at(-0.18, 0.70, 0.00, 0.35, (10, 40, -30)), at(-0.62, 0.80, 0.00, 0.85, (16, 46, 0)), at(-0.68, 0.80, 0.00, 0.92, (18, 52, 8)), at(-0.90, 1.10, 0.05, (0.75, 0.45, 0.0), (20, 70, 40))], 13, 22),
    ('streaks_2', 2, [at(-0.26, 0.60, 0.05, (0.6, 0.5, 0.6), (0, 0, 20)), at(-0.88, 0.62, 0.10, 1.25, (0, 0, 26)), at(-0.95, 0.54, 0.10, (1.3, 1.15, 1.3), (0, 0, 28)), at(-1.15, 0.95, 0.10, (0.9, 0.0, 0.9), (0, 0, 34))], 10, 15),
    ('flakes_2', 2, [at(0.12, 0.80, 0.00, 0.45, (0, 30, 0)), at(0.70, 1.00, 0.05, 1.35, (0, 52, 0)), at(0.76, 0.88, 0.05, 1.45, (5, 66, 8)), at(1.25, 1.40, 0.35, 0.0, (30, 170, 50))], 10, 17),
    ('thread_1', 2, [at(0.20, 0.80, 0.00, 0.35, (0, -20, 40)), at(0.72, 0.92, 0.05, 0.85, (-12, -38, 16)), at(0.78, 0.93, 0.05, 0.92, (-14, -44, 8)), at(1.00, 1.25, 0.10, (0.7, 0.4, 0.0), (-20, -60, -30))], 14, 22),
    ('streaks_0', 3, [at(0.24, 0.40, 0.10, (0.5, 0.5, 0.5), (0, 0, 30)), at(0.66, 0.25, 0.15, 1.05, (0, 0, 33)), at(0.72, 0.21, 0.15, (1.1, 0.95, 1.1), (0, 0, 34)), at(0.90, 0.45, 0.10, (0.8, 0.0, 0.8), (0, 0, 40))], 10, 14),
    ('flakes_0', 3, [at(-0.15, 0.80, 0.00, 0.45, (0, 200, 0)), at(-0.62, 0.45, 0.15, 1.30, (20, 224, 0)), at(-0.68, 0.36, 0.15, 1.40, (26, 238, 8)), at(-1.15, 0.80, 0.40, 0.0, (60, 330, 40))], 10, 17),
    ('embers_1', 3, [at(0.05, 0.95, 0.00, 0.45, (0, 40, 0)), at(0.08, 1.05, 0.00, 1.50, (0, 55, 0)), at(0.08, 1.13, 0.00, 1.60, (0, 66, 0)), at(0.00, 1.80, 0.10, (1.2, 1.4, 1.2), (0, 110, 0))], 11, 22),
    ('thread_2', 3, [at(-0.16, 0.90, 0.00, 0.35, (0, 10, 10)), at(-0.35, 1.35, 0.04, 0.80, (24, 28, -12)), at(-0.37, 1.38, 0.04, 0.86, (28, 34, -20)), at(-0.30, 1.85, 0.10, (0.6, 0.35, 0.0), (36, 50, -60))], 15, 22),
]


def num(v):
    s = f'{v:.4f}'.rstrip('0').rstrip('.')
    return '0' if s in ('-0', '') else s


def quat(turn):
    a, b, c = (math.radians(v) / 2 for v in turn)
    ca, sa, cb, sb, cc, sc = math.cos(a), math.sin(a), math.cos(b), math.sin(b), math.cos(c), math.sin(c)
    return (sa * cb * cc - ca * sb * sc, ca * sb * cc + sa * cb * sc, ca * cb * sc - sa * sb * cc, ca * cb * cc + sa * sb * sc)


def transform(state):
    p, s, turn = state

    def row(v):
        return '[' + ','.join(num(x) + 'f' for x in v) + ']'
    return f'transformation:{{translation:{row(p)},left_rotation:{row(quat(turn))},scale:{row(s)},right_rotation:[0f,0f,0f,1f]}}'


def functions(root):
    """{name: lines}: root = the function folder. pd: called once in every real tick of the beat to LAST; pd/<tick>: what happens in it"""
    ticks = {}
    for i, (model, born, (made, burst, slow, off), go, end) in enumerate(PIECES):
        me = f'@e[type=minecraft:item_display,tag=rlk_cb_pd_{i},limit=1]'
        ticks.setdefault(born, []).append((0, f'summon minecraft:item_display ~ ~ ~ {{Tags:["rlk_cb_fx","rlk_cb_pd","rlk_cb_pd_{i}","rlk_cb_new"],item_display:"none",brightness:{{sky:15,block:15}},view_range:2f,'
                                               f'{transform(made)},item:{{id:"minecraft:paper",components:{{"minecraft:item_model":"rlk:{NS}/{model}"}}}}}}'))
        for t, long, to in ((born + 1, 2, burst), (born + 3, go - born - 3, slow), (go, end - go, off)):
            ticks.setdefault(t, []).append((1, f'data merge entity {me} {{start_interpolation:0,interpolation_duration:{long},{transform(to)}}}'))
    new = '@e[type=minecraft:item_display,tag=rlk_cb_new]'
    out = {'pd': ['# The debris of a perfect dodge, once in every real tick of its beat (#btA cb); here = the avatar, its rotation level (player/def/fx/pd_tick).',
                  *[f'execute if score #btA cb matches {t} run return run function {root}/pd/{t}' for t in sorted(ticks)]]}
    for t, rows in sorted(ticks.items()):
        rows = [r for _, r in sorted(rows, key=lambda x: x[0])]
        made = sum(r.startswith('summon') for r in rows)
        out[f'pd/{t}'] = [f'# Tick {t}.', *rows[:made], *([f'rotate {new} ~ ~' if made == 1 else f'execute as {new} run rotate @s ~ ~', f'scoreboard players set {new} cb {LAST + 1 - t}', f'tag {new} remove rlk_cb_new'] if made else []), *rows[made:]]
    return out


def write_resources(rp):
    """the texture, the models, the item definitions, the entry in the atlas"""
    a = rp / 'assets/rlk'
    files = {}
    for name, make in MODELS.items():
        files[a / f'models/item/{NS}/{name}.json'] = {'ambientocclusion': False, 'textures': {'0': f'rlk:{NS}/debris', 'particle': f'rlk:{NS}/debris'}, 'elements': make()}
        files[a / f'items/{NS}/{name}.json'] = {'model': {'type': 'minecraft:model', 'model': f'rlk:item/{NS}/{name}', 'tints': [{'type': 'minecraft:constant', 'value': MARK}]}}
    for d in (a / f'models/item/{NS}', a / f'items/{NS}', a / f'textures/{NS}'):
        d.mkdir(parents=True, exist_ok=True)
        for old in d.iterdir():
            if old not in files:
                old.unlink()
    for p, data in files.items():
        p.write_text(json.dumps(data, separators=(',', ':')) + '\n', encoding='utf-8')
    texture().save(a / f'textures/{NS}/debris.png', optimize=True)
    p = rp / 'assets/minecraft/atlases/items.json'
    atlas = json.loads(p.read_text(encoding='utf-8')) if p.exists() else {'sources': []}
    mine = {'type': 'minecraft:single', 'resource': f'rlk:{NS}/debris'}
    if mine not in atlas['sources']:
        atlas['sources'].append(mine)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps(atlas, indent=2) + '\n', encoding='utf-8')
    return len(MODELS)
