"""Glyph cards of 홍련's effect kit (tools/build_mboss_hr_fx.py): big soft pictures on text displays.

The kit's item sprites fill their share of the item atlas (api.KIT_SPRITE_CAP), so a new picture is a glyph of the kit's own font
(rlk:mboss_hr) and its card is a text_display. Use inside a @preset function, beside card(...):

    G.card([(0, dict(p='silk_0', s=2.4, a=0.9)), (3, dict(p='silk_1', s=3.0, at=(0, 0.2, 0))), (9, dict(a=0.1))], 9, '~ ~0.2 ~', bb='center')

keys: (age, state): p the picture (PICS), s its size in blocks (a number, or (width, height)), a its opacity 0..1, at its place in the
card's own axes, c its colour ('#RRGGBB', multiplied with the picture). What a key leaves out stays as it was. Between two keys the
size, the place and the opacity go over smoothly; the picture and the colour change at the key. life: the age at which the card goes.
pos / rot: where it stands, as in `execute positioned / rotated`. bb: None = it stands still and is seen from the side it faces only (its
own +z: turn rot by 180 to show it to somebody behind), 'center' / 'vertical' = turned to the camera. flat: it lies on the ground, its
top edge ahead (roll: turned in its plane, against the clock as seen from above). by=True: its size counts in units of the kit score #gs (tenths of a block; set it
in a line before; such a card keeps its size); by='w': its width alone does. tag: one more tag, for whoever wants to find the card again. One card = one display; a preset may use as many as it needs, but they are drawn over each other in the order they are made.

Files: fx/e/gl/n/<i> makes card i, fx/e/gl/k/<i> is its life (called once a tick by fx/e/world through fx/e/gl/age). The clock is the
kit's own (it stands still while the parry's hit stop holds the fight).
"""
import json
import math
import sys
from pathlib import Path

OBJ, STO, TAG = 'hrFx', 'rlk:hr', 'rlk_hr_fx'
FN = 'rlk:boss/scarlet/fx/'
GL = FN + 'e/gl/'
GTAG = 'rlk_hr_gl'                                     # every glyph card
SEL = f'@e[type=minecraft:text_display,tag={GTAG}'
FONT = 'rlk:mboss_hr'
PX = 128                                               # font units: every picture is a square of this size, however many texels it has
RES = dict.fromkeys(('silk_0', 'silk_1', 'silk_2', 'nest_0', 'nest_1'), 256)      # texels a side of a picture of fine lines (256 at most: the client's glyph page)
UNIT = PX / 40                                         # blocks a picture is high at scale 1 (40 font units = 1 block)
CP0 = 0xEC40                                           # the code points: from here on, in the order of PICS
PICS = ('pool', 'ball', 'silk_0', 'silk_1', 'silk_2', 'dust_0', 'dust_1', 'dust_2', 'dust_3', 'nest_0', 'nest_1')
CP = {n: CP0 + i for i, n in enumerate(PICS)}
MORE = {}                                              # the pictures of the single attacks (more(), at the end of this file): picture -> its painter
SPECS = {}                                             # a card's (summon NBT, keys, life, by) -> its number


def num(v):
    s = f'{v:.4f}'.rstrip('0').rstrip('.')
    return '0' if s in ('-0', '') else s


def fl(v):
    return '[' + ','.join(num(x) + 'f' for x in v) + ']'


def _op(a):
    """a text_opacity byte. Under 0.1 the shader draws nothing, under 4 / 255 the client takes it for opaque: never below 26"""
    v = max(26, min(254, round(255 * a)))
    return f'{v - 256 if v > 127 else v}b'


def _text(p, c):
    return f'{{text:"",extra:[{{text:"{chr(CP[p])}",font:"{FONT}",color:"{c}"}}]}}'


def _place(st, flat, bb, roll):
    """(translation, left_rotation, scale) of a state; the middle of the picture lies half a font unit beside the display's own place"""
    w, h = st['s'] if isinstance(st['s'], tuple) else (st['s'], st['s'])
    sx, sy = w / UNIT, h / UNIT
    off, at = 0.5 / 40 * sx, st['at']
    if flat:                                           # the picture's right = the display's right (-x), its top = ahead (+z)
        if roll:                                       # (that turn, then laid down)
            a = math.radians(roll)
            c, z = math.cos(a / 2) * math.sqrt(0.5), math.sin(a / 2) * math.sqrt(0.5)
            return (at[0] + off * math.cos(a), at[1], at[2] - off * math.sin(a)), (z, c, c, -z), (sx, sy, 1)
        return (at[0] + off, at[1], at[2]), (0, math.sqrt(0.5), math.sqrt(0.5), 0), (sx, sy, 1)
    a = math.radians(roll)
    return (at[0] - off * math.cos(a), at[1] - off * math.sin(a), at[2]), (0, 0, math.sin(a / 2), math.cos(a / 2)), (sx, sy, 1)


def _even(states):
    """The keys (t, state, step) of a card whose opacity shall go evenly over the middle. The byte is signed: on the way from 128 to 127 the
    client passes 0, so the card would flare up and go out for a moment. Here that one tick is a step (step: this state is there at once), and
    the next motion starts a tick later: a client that reads two ticks at once would lose the step."""
    out, hi = [(*states[0], False)], lambda a: round(255 * a) > 127
    for (t0, s0), (t1, s1) in zip(states, states[1:]):
        n, up = t1 - t0, hi(s0['a'])
        if up == hi(s1['a']):
            out.append((t1, s1, False))
            continue
        go = lambda x, y, u: tuple(go(i, j, u) for i, j in zip(x, y)) if isinstance(x, tuple) else round(x + (y - x) * u, 4)
        at = lambda j: {**s0, **{q: go(s0[q], s1[q], j / n) for q in ('s', 'at', 'a')}}
        k = max(j for j in range(n) if hi(at(j)['a']) == up)
        out += [(t0 + j, at(j), j == k + 1) for j in (k, k + 1) if 0 < j < n]
        out.append((t1, s1, k + 1 == n))
    i = 0
    while i < len(out) - 1:
        (t, st, step), (t1, s1, _) = out[i], out[i + 1]
        if step:
            out[i + 1:i + 2] = [(t1, s1, True)] if t1 == t + 1 else [(t + 1, st, False), out[i + 1]]
        i += 1
    return out


def card(keys, life, pos="~ ~ ~", rot="~ 0", bb=None, flat=False, by=False, roll=0, tag=None, even=True):
    """The line that makes one glyph card (see the head of this file). even: see _even."""
    st, states = dict(p=None, s=1.0, a=1.0, at=(0, 0, 0), c='#FFFFFF'), []
    for t, k in keys:
        assert set(k) <= set(st), k
        st = {**st, **k}
        assert st['p'] in CP, st['p']
        states.append((t, st))
    assert states[0][0] == 0 and all(a[0] < b[0] for a, b in zip(states, states[1:])) and states[-1][0] <= life, keys
    assert not by or len({(s['s'], s['at']) for _, s in states}) == 1, 'a card sized by #gs keeps its size and its place'
    assert not (flat and bb), 'flat or turned to the camera'
    tr, q, sc = _place(states[0][1], flat, bb, roll)
    nbt = (f'{{Tags:["{TAG}","{GTAG}","{GTAG}_new",{f"{chr(34)}{tag}{chr(34)}," if tag else ""}"rlk_room","rlk_mb_aux"],billboard:"{bb or "fixed"}",teleport_duration:0,background:0,'
           f'text_opacity:{_op(states[0][1]["a"])},shadow:0b,see_through:0b,line_width:1000,brightness:{{sky:15,block:15}},view_range:2f,'
           f'interpolation_duration:0,text:{_text(states[0][1]["p"], states[0][1]["c"])},transformation:{{translation:{fl(tr)},'
           f'left_rotation:{fl(q)},scale:{fl(sc)},right_rotation:[0f,0f,0f,1f]}}}}')
    ev, steps = [], set()
    if even:
        steps = {t for t, _s, j in _even(states) if j}
        states = [(t, s) for t, s, _j in _even(states)]
    for i, (t, s) in enumerate(states):
        d = {}
        if i and (s['p'], s['c']) != (states[i - 1][1]['p'], states[i - 1][1]['c']):
            d['text'] = _text(s['p'], s['c'])
        if i + 1 < len(states):
            t1, s1 = states[i + 1]
            if s1['a'] != s['a']:
                d['text_opacity'] = _op(s1['a'])
            if (s1['s'], s1['at']) != (s['s'], s['at']):
                a, _q, b = _place(s1, flat, bb, roll)
                d['transformation'] = f'{{translation:{fl(a)},scale:{fl(b)}}}'
            if len(d) > ('text' in d):                 # (the first motion starts a tick after the card is there: the client has to know where it stood)
                d = {'start_interpolation': '0', 'interpolation_duration': '0' if t1 in steps else str(t1 - t), **d}
                if t1 - t >= 2 and t1 not in steps:    # (the age at which it is there, for the slow motion of a perfect dodge: player/def/beat/st/left)
                    d['PortalCooldown'] = str(t1 + 1)
        if d:
            ev.append((t + 1, '{' + ','.join(f'{k}:{v}' for k, v in d.items()) + '}'))
    size = tuple(x / 10 for x in sc[:1 if by == 'w' else 2]) if by else None
    n = SPECS.setdefault((nbt, tuple(ev), life, size), len(SPECS))
    return f'execute positioned {pos} rotated {rot} run function {GL}n/{n}'


def files(W, keep):
    """The functions of all the cards the presets have asked for (call it after them). keep: the tag of cards that outlive a clear."""
    W.w('e/gl/born', [
        '# Internal, as a new glyph card, at / rotated as it is to stand: its place, its birth on the kit\'s clock (see e/make), its number.',
        'tp @s ~ ~ ~ ~ ~',
        f'execute store result score @s hrFxS run time query gametime', 'scoreboard players operation @s hrFxS -= #btLag cb',
        'scoreboard players add @s hrFxS 1', f'scoreboard players operation @s hrFxK = #glk {OBJ}',
        f'execute if score #keep {OBJ} matches 1 run tag @s add {keep}', f'tag @s remove {GTAG}_new',
        f'schedule function {FN}e/world 1t replace'])
    W.w('e/gl/age', [
        '# Internal, as a glyph card, once a tick (e/world): its age #ga, then what its kind does at that age.',
        f'scoreboard players operation #ga {OBJ} = #now {OBJ}', f'scoreboard players operation #ga {OBJ} -= @s hrFxS',
        f'execute store result storage {STO} fx.gl.k int 1 run scoreboard players get @s hrFxK',
        f'function {GL}run with storage {STO} fx.gl'])
    W.w('e/gl/run', ['# Internal {k}: the life of a card of kind k.', f'$function {GL}k/$(k)'])
    for (nbt, ev, life, size), n in SPECS.items():
        new = f'execute as {SEL},tag={GTAG}_new,limit=1]'
        W.w(f'e/gl/n/{n}', [f'# Internal: glyph card {n} here (tools/mboss_hr_fx_glyph.py).', f'summon minecraft:text_display ~ ~ ~ {nbt}',
                            *([f'{new} store result entity @s transformation.scale[{i}] float {num(v)} run scoreboard players get #gs {OBJ}'
                               for i, v in enumerate(size)] if size else []),
                            f'scoreboard players set #glk {OBJ} {n}', f'{new} run function {GL}born'])
        W.w(f'e/gl/k/{n}', [f'# Internal: the life of glyph card {n} (@s, its age #ga).',
                            *[f'execute if score #ga {OBJ} matches {t} run data merge entity @s {d}' for t, d in ev],
                            f'execute if score #ga {OBJ} matches {life}.. run kill @s'])


# ------------------------------------------------------------------------------------------------- the pictures
# Two facts of the client's text shader decide how a soft edge is made: a texel under alpha 0.1 is thrown away, and the card's opacity
# multiplies it first. So nothing thins out as a smooth ramp: below GRAIN fewer and fewer texels of that alpha are left.
GRAIN = 0.36


def _rgba(rgb, a, noise):
    import numpy as np
    a = np.clip(a, 0, 1)
    a = np.where(a >= GRAIN, a, np.where(noise < a / GRAIN, GRAIN, 0.0))
    out = np.zeros(a.shape + (4,), np.uint8)
    out[..., :3] = np.clip(np.round(np.asarray(rgb) * 255), 0, 255)
    out[..., 3] = np.round(a * 255)
    out[out[..., 3] == 0] = 0
    if out[:, -1, 3].max() == 0:                       # (the client measures a glyph by its last drawn column: keep the cell full)
        out[0, -1] = (255, 255, 255, 1)
    return out


def _mix(a, b, t):
    import numpy as np
    return np.asarray(a) + (np.asarray(b) - np.asarray(a)) * t[..., None]


def _curves(curves, n, w_of, x, y, m=48):
    """the brightest of several tapering lines at every texel: curves(i, t) -> (x, y), w_of(i, t) -> half its width"""
    import numpy as np
    best = np.zeros(x.shape)
    for i in range(n):
        t = np.linspace(0, 1, m)
        px, py = curves(i, t)
        w = np.maximum(w_of(i, t), 1e-4)
        ux, uy = np.diff(px), np.diff(py)              # (the distance to the pieces between the points: a line stays whole at any size)
        dx, dy = x[..., None] - px[:-1], y[..., None] - py[:-1]
        k = np.clip((dx * ux + dy * uy) / np.maximum(ux * ux + uy * uy, 1e-9), 0, 1)
        d = np.hypot(dx - k * ux, dy - k * uy) / (w[:-1] + k * np.diff(w))
        best = np.maximum(best, np.clip(1.15 * (1 - d.min(-1)), 0, 1))
    return best


def paint(name):
    """the texels of one picture (uint8, rows x columns x 4)"""
    import numpy as np
    import skill_fx_paint as SP
    n = RES.get(name, PX)
    if name in MORE:
        a = MORE[name](sys.modules[__name__], n)
        assert a.shape == (n, n, 4) and a.dtype == np.uint8 and a[:, -1, 3].max() > 0, name
        return a
    g = (np.arange(n) + 0.5) / n * 2 - 1
    x, y = np.meshgrid(g, -g)
    d, seed = np.hypot(x, y), 900 + PICS.index(name)
    noise = SP.blue(seed, n, n)
    fam, _, k = name.partition('_')
    k = int(k or 0)
    if fam == 'pool':                                  # light on the ground: strongest in the middle, caught by the tips of the grass
        a = np.clip(1 - d, 0, 1) ** 1.15 * (0.72 + 0.45 * SP.value(seed, x * 9 + 40, y * 9 + 40))
        return _rgba(_mix((1, 1, 1), (0.62, 0.36, 0.62), SP.sstep(0.05, 0.95, d)), a, noise)
    if fam == 'ball':                                  # a flash: white, whole in the middle
        return _rgba(np.ones((n, n, 3)), 1 - SP.sstep(0.42, 1.0, d), noise)
    if fam == 'silk':                                  # she comes apart into a skein of light: a cloud in loose loops of thread, the loops open, then lie torn
        R = SP.Rng(41)
        loop = [([(R(0.30, 1.0) / h, R(0, 2 * math.pi), R(0, 2 * math.pi)) for h in (1, 2, 3)], R(-0.16, 0.16), R(-0.10, 0.22), R(0.72, 1.0), R(0.6, 1.0)) for _ in range(12)]
        far, wide = (0.74, 0.96, 1.08)[k], (0.042, 0.034, 0.024)[k]

        def at(i, t):
            har, cx, cy, _span, size = loop[i]
            u = 2 * math.pi * loop[i][3] * t
            px = sum(m * np.cos((h + 1) * u + f + 0.25 * k) for h, (m, f, _g) in enumerate(har))
            py = sum(m * np.sin((h + 1) * u + e + 0.25 * k) for h, (m, _f, e) in enumerate(har))
            return np.clip(far * size * 0.62 * px + cx, -0.97, 0.97), np.clip(far * size * 0.62 * py + cy - 0.10, -0.97, 0.97)

        def w_of(i, t):
            return wide * (0.55 + 0.45 * np.sin(3 * math.pi * t + i)) * np.sin(np.pi * np.clip(0.03 + 0.94 * t, 0, 1)) ** 0.4 * (0.7 + 0.6 * loop[i][4])
        a = _curves(at, len(loop), w_of, x, y, 90)
        if k:
            tear = SP.value(seed, x * 5 + 30, y * 5 + 30)
            a = a * np.clip(1.3 - (0, 0.5, 1.15)[k] * SP.sstep(0.40, 0.75, tear), 0, 1)
        f = 0.55 * SP.value(81, x * 3.2 + 20, y * 3.2 + 20) + 0.45 * SP.value(82, x * 8 + 20, y * 8 + 20)
        r = np.hypot(x / 0.92, (y - 0.03 - 0.04 * k) / 0.80)
        cloud = np.clip(1.9 * (1 - r / (0.86, 0.78, 0.62)[k]), 0, 1) * (1.15, 0.70, 0.30)[k] * SP.sstep(0.10 + 0.13 * k, 0.50, f)
        both = np.maximum(a, cloud)
        return _rgba(_mix((0.72, 0.52, 0.86), (0.985, 0.965, 1.0), SP.sstep(0.12, 0.62, both)), both, noise)
    if fam == 'dust':                                  # a rising column of dust: whole, then grains, thinning out from below
        m = 2
        q = (np.arange(n // m) + 0.5) / (n // m) * 2 - 1
        u, v = np.meshgrid(q, -q)
        f = 0.6 * SP.value(77, u * 5 + 20, v * 4 + 20 - 1.1 * k) + 0.4 * SP.value(78, u * 13 + 20, v * 9 + 20 - 2.2 * k)
        w = 0.24 + 0.07 * np.sin(3.1 * v + 1.2 * k) + 0.06 * k
        body = np.clip(1.2 - np.abs(u + 0.05 * np.sin(4 * v + k)) / w, 0, 1) * SP.sstep(-1.0, -0.72 + 0.12 * k, v) * (1 - SP.sstep(0.25 + 0.18 * k, 0.98, v))
        dens = body * SP.sstep(0.22 + 0.07 * k, 0.70 + 0.05 * k, f) * (1.0, 0.86, 0.58, 0.34)[k]
        grain = np.where(SP.blue(seed, n // m, n // m) < dens, 0.92 - 0.12 * k, 0.0)
        a = np.kron(grain, np.ones((m, m)))
        return _rgba(np.ones((n, n, 3)), a, noise)
    if fam == 'nest':                                  # she gathers out of a ball of curled threads
        R = SP.Rng(57)
        ring = [(R(0, math.pi), R(0.12, 0.95), R(0.72, 0.97), R(0, 2 * math.pi), R(2.6, 5.2), R(0.018, 0.034)) for _ in range(17)]

        def at(i, t):
            tilt, flat_, r, a0, span, _w = ring[i]
            a = a0 + span * t
            px, py = r * np.cos(a), r * flat_ * np.sin(a)
            return px * math.cos(tilt) - py * math.sin(tilt), px * math.sin(tilt) + py * math.cos(tilt)
        a = _curves(at, len(ring), lambda i, t: ring[i][5] * (1.0, 0.7)[k] * np.sin(np.pi * np.clip(0.04 + 0.92 * t, 0, 1)) ** 0.5 * 1.25, x, y, 60)
        if k:
            a = a * np.clip(1.3 - 1.2 * SP.sstep(0.35, 0.7, SP.value(seed, x * 6 + 30, y * 6 + 30)), 0, 1)
        glow = (0.42, 0.16)[k] * np.clip(1 - d / 0.95, 0, 1) ** 0.7
        return _rgba(_mix((0.96, 0.66, 0.94), (1, 0.97, 1), SP.sstep(0.2, 0.8, a)), np.maximum(a, glow), noise)
    raise KeyError(name)


def providers():
    """the pictures' part of the kit's font file"""
    return [{'type': 'bitmap', 'file': f'rlk:font/mboss_hr/gl_{n}.png', 'ascent': PX // 2 - 2, 'height': PX, 'chars': [chr(CP[n])]} for n in CP]


def write_pictures(folder, png):
    """the pictures into the font's texture folder; png(w, h, rows) -> the bytes of a PNG file"""
    for n in CP:
        a = paint(n)
        data = png(a.shape[1], a.shape[0], b''.join(b'\0' + row.tobytes() for row in a))
        p = Path(folder) / f'gl_{n}.png'
        if not p.exists() or p.read_bytes() != data:
            p.write_bytes(data)



def more():
    """The pictures of the single attacks: every mboss_hr_fx_glyph_<name>.py beside this file brings CP0 (its first code point; 32 for each), RES (texels a
    side where it is not 128; 256 at most) and PICS: picture -> painter(G, n), which returns n x n x 4 texels (uint8). G is this module: its helpers _rgba
    (soft edges, the drawn last column), _mix and _curves. Such a file must not import this one."""
    import importlib
    for p in sorted(Path(__file__).resolve().parent.glob('mboss_hr_fx_glyph_*.py')):
        m = importlib.import_module(p.stem)
        assert len(m.PICS) <= 32, p.stem
        for i, (n, painter) in enumerate(m.PICS.items()):
            assert n not in CP and m.CP0 + i not in CP.values(), (p.stem, n)
            CP[n], MORE[n] = m.CP0 + i, painter
        RES.update(getattr(m, 'RES', {}))


more()

if __name__ == '__main__':                             # a look at the pictures: python3 tools/mboss_hr_fx_glyph.py <out.png> [a part of their names]
    from PIL import Image
    names = [n for n in CP if len(sys.argv) < 3 or sys.argv[2] in n]
    sheet = Image.new('RGB', (6 * 260, -(-len(names) // 6) * 260), (44, 40, 60))
    for i, n in enumerate(names):
        im = Image.fromarray(paint(n)).resize((256, 256), Image.NEAREST)
        sheet.paste(im, (i % 6 * 260 + 2, i // 6 * 260 + 2), im)
    sheet.save(sys.argv[1])
    print(json.dumps({n: hex(c) for n, c in CP.items()}))
