#!/usr/bin/env python3
"""Combat overhaul C (tools/dev/plan/combat/plan.md, lane C) + round V lane VP (v_brief.md): the player-side parry / dodge
effect glyphs.

    python3 tools/build_combat_fx.py [--resourcepack <unpacked RP>]

Writes (this generator owns both; it empties its datapack folder first, so nothing stale survives):
  datapack  data/rlk/function/player/def/fx/g/**   the glyph commands (the code points live only here)
  RP        assets/rlk/font/cb.json + assets/rlk/textures/font/cb/*.png   (only with --resourcepack; vanilla sounds only,
            no atlas: font bitmaps are their own textures)

Every bitmap cell is <= 256 x 256 px: the client's glyph atlas page is 256 x 256 and a larger source cell silently becomes
the missing-glyph box (review/v/client_facts.md 7; the 11-11b streak was 512 x 288 = the user's "네모 박스"). Wide things are
cut into several glyphs laid side by side with a -1 space between them (a bitmap glyph advances its width + 1).
tools/dev/rplint.py checks the rule for every font of the pack.

Font rlk:cb, U+EE00-EE1F (lane B's balance row is rlk:bal at U+ED00; the other fonts in the RP README 2):
  vig          the perfect dodge's overlay: a dark vignette on the top and the edges (#333843-like, reads on the crimson
               phase-2 field as well as on grass) with a faint red-pink wash toward the middle, 256 x 144, title overlay
  spark        the normal guard's small yellow spark (tiers 2 / 1), 64 x 64, in-world, 0.4 b at scale 1
  burst        the perfect dodge's radial pink-red streak burst, 256 x 256, in-world, 1.4 b at scale 1
  glint_l/r    the unparriable-attack warning (video_notes 1.6 yellow): a gold sphere-ring with a long horizontal flare,
               two 160 x 64 halves (the 11-11b cell was 320 x 64: over the limit too), in-world, 1.4 b tall, 7 b wide
  neg1         a space of -1 (between the pieces of a cut glyph, and the overlay root's trailing glyph as the boss kits do)
  U+EE20-EE5F  the large light pictures (LIGHTS below, painted by combat_fx_paint.py): the perfect parry's bar, star, sparks and lightning, the
               tells round 홍련 in gold, violet and blue; in-world cards of 2.4 b (a square) at scale 1 with ages of their own (see "light cards")
Rules (README 0-6): every component names its font, the root text is empty and unstyled, lowercase ids, no sounds here.
"""
import argparse
import json
import math
import shutil
import struct
import sys
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DP_OUT = ROOT / 'data/rlk/function/player/def/fx/g'
FONT = 'rlk:cb'
NAMES = ['vig', 'spark', 'burst', 'glint_l', 'glint_r']
CP = {'vig': 0xEE05, 'spark': 0xEE07, 'burst': 0xEE0B, 'glint_l': 0xEE0C, 'glint_r': 0xEE0D}
SP_NEG1 = 0xEE1E
CELL_MAX = 256                    # the client's glyph atlas page (FontTexture.SIZE): a larger cell = the missing glyph
OVL_H, OVL_ASC = 144, 69          # full-screen title overlay (the boss kits' value: centred on the screen, 16:9)
SPARK_H, BURST_H, GLINT_H = 16, 56, 56                          # in-world glyphs (a text_display draws 40 units per block)

# the large light pictures: name -> (width, height) in px; the painters: combat_fx_paint.PICTURES
SQUARE, WIDE = (256, 256), (256, 64)
LIGHTS = {'p_bar': WIDE, 'p_star_0': SQUARE, 'p_star_1': SQUARE, **{f'p_sparks_{k}': SQUARE for k in range(4)}, **{f'p_arc_{k}': SQUARE for k in range(5)},
          **{f'p_crawl_{k}': SQUARE for k in range(3)}, **{f'y_ring_{k}': SQUARE for k in range(3)}, **{f'y_wave_{k}': WIDE for k in range(3)},
          'y_star': SQUARE, 'v_star': SQUARE, 'v_ring_0': SQUARE, 'v_ring_1': SQUARE, **{f'v_mist_{k}': SQUARE for k in range(3)},
          **{f'b_ring_{k}': SQUARE for k in range(3)}, 'b_disc': SQUARE, 'b_wave': WIDE, 'r_mist': SQUARE}
LIGHT_U, LIGHT_B = 96, 2.4        # a light picture is 96 font units = 2.4 blocks wide at scale 1
CP.update({n: 0xEE20 + i for i, n in enumerate(LIGHTS)})
assert max(CP.values()) <= 0xEE5F


# ------------------------------------------------------------------------------------------------- painting
def clamp01(x):
    return 0.0 if x < 0 else 1.0 if x > 1 else x


def smooth(e0, e1, x):
    t = clamp01((x - e0) / (e1 - e0)) if e1 != e0 else (1.0 if x >= e1 else 0.0)
    return t * t * (3 - 2 * t)


def hexc(h):
    h = h.lstrip('#')
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))


def mix(a, b, t):
    return tuple(a[i] + (b[i] - a[i]) * t for i in range(3))


def over(top, bot):
    """premultiplied-free 'over' of two (r, g, b, a) colours"""
    ta, ba = top[3], bot[3]
    a = ta + ba * (1 - ta)
    if a <= 0:
        return (0.0, 0.0, 0.0, 0.0)
    return tuple((top[i] * ta + bot[i] * ba * (1 - ta)) / a for i in range(3)) + (a,)


def png(w, h, px):
    raw = bytearray()
    for y in range(h):
        raw.append(0)
        for x in range(w):
            r, g, b, a = px(x, y)
            raw += bytes((int(round(clamp01(r) * 255)), int(round(clamp01(g) * 255)), int(round(clamp01(b) * 255)),
                          int(round(clamp01(a) * 255))))

    def chunk(kind, data):
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data) & 0xffffffff)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(bytes(raw), 9)) + chunk(b'IEND', b''))


CLEAR = (0.0, 0.0, 0.0, 0.0)
CORE = hexc('#FFF6DC')
KEEP = (1.0, 1.0, 1.0, 1 / 255)   # an invisible texel that keeps a glyph's measured width (the advance) at the full cell


def lcg(seed):
    """deterministic pseudo-random floats in [0, 1) (no random module: the output must not depend on the Python build)"""
    state = [seed & 0x7fffffff or 1]

    def nxt():
        state[0] = (state[0] * 1103515245 + 12345) & 0x7fffffff
        return state[0] / 0x80000000
    return nxt


def grain_edge(a, x, y):
    """the text shader drops what is under alpha 0.1: a soft edge ends in grains instead of a line"""
    if a >= 0.13:
        return a
    return 0.13 if a > max(0.012, 0.13 * abs(math.modf(math.sin(x * 12.9898 + y * 78.233) * 43758.5453)[0])) else 0.0


def vig_px(w, h):
    dark = hexc('#0B0D16')

    def px(x, y):
        u, v = (x + 0.5) / w * 2 - 1, (y + 0.5) / h * 2 - 1
        e = math.hypot(u * 0.92, v * 1.04)
        top = smooth(0.15, 1.0, -v) * 0.30               # the sky side goes darker (ref: #989EA9 -> #333843)
        a = clamp01(0.80 * smooth(0.52, 1.28, e) + top * smooth(0.25, 1.0, e))
        a = grain_edge(a, x, y)
        return dark + (a,) if a > 0.004 else KEEP
    return px


def spark_px(n):
    """the normal guard's small spark: four thin rays and four stubs, pale yellow-white (no orange: not the perfect star)"""
    c = (n - 1) / 2
    core_c, ray_c = hexc('#FFFBE0'), hexc('#FFE690')

    def px(x, y):
        dx, dy = x - c, y - c
        r = math.hypot(dx, dy) / c
        ang = math.atan2(dy, dx)
        a = 0.0
        for k in range(8):
            th = k * math.pi / 4 + 0.39
            reach = 0.95 if k % 2 == 0 else 0.45
            da = math.atan2(math.sin(ang - th), math.cos(ang - th))
            if math.cos(da) <= 0 or r >= reach:
                continue
            off = abs(math.sin(da)) * r
            a = max(a, (1 - smooth(0.03, 0.085, off)) * (1 - smooth(reach * 0.5, reach, r)))
        core = 1 - smooth(0.10, 0.30, r)
        al = max(a, core, math.exp(-(r / 0.28) ** 2) * 0.4)
        if al < 0.004:
            return CLEAR
        return mix(core_c, ray_c, smooth(0.1, 0.7, r)) + (al,)
    return px


def burst_px(n, count=34):
    """the perfect dodge's trigger burst: short pink-red streaks spraying outwards, a pale pink centre"""
    c = (n - 1) / 2
    rnd = lcg(31)
    rays = [(rnd() * 2 * math.pi, 0.22 + 0.3 * rnd(), 0.62 + 0.36 * rnd(), 0.012 + 0.014 * rnd()) for _ in range(count)]
    hot, red = hexc('#FFE3EA'), hexc('#FF3F62')

    def px(x, y):
        dx, dy = x - c, y - c
        r = math.hypot(dx, dy) / c
        ang = math.atan2(dy, dx)
        a = 0.0
        for th, r0, r1, wd in rays:
            if r < r0 or r > r1:
                continue
            da = math.atan2(math.sin(ang - th), math.cos(ang - th))
            if math.cos(da) <= 0:
                continue
            off = abs(math.sin(da)) * r
            t = (r - r0) / (r1 - r0)
            a = max(a, (1 - smooth(wd * 0.4, wd, off)) * smooth(0.0, 0.15, t) * (1 - smooth(0.55, 1.0, t)))
        glow = math.exp(-(r / 0.17) ** 2) * 0.70
        al = max(a, grain_edge(glow, x, y))
        if al < 0.004:
            return CLEAR
        return mix(hot, red, smooth(0.15, 0.85, r) * (0.4 + 0.6 * (1 - a))) + (al,)
    return px


def glint_half_px(side, w=320, h=64):
    """the left (side 0) or right (side 1) 160-px half of the 320 x 64 warning glint"""
    cx, cy = (w - 1) / 2, (h - 1) / 2
    rr = h * 0.40
    half = w // 2

    def px(xh, y):
        x = xh + side * half
        dx, dy = x - cx, y - cy
        d = math.hypot(dx, dy)
        ring = math.exp(-((d - rr) / 1.6) ** 2)
        fill = (1 - smooth(rr - 2, rr, d)) * 0.16
        u = abs(dx) / cx
        flare = math.exp(-(abs(dy) / 1.1) ** 2) * (1 - smooth(0.35, 1.0, u)) + math.exp(-(abs(dy) / 3.5) ** 2) * 0.35 * (1 - smooth(0.1, 0.8, u))
        hot = math.exp(-(d / (rr * 0.35)) ** 2) * 0.6
        a = clamp01(max(ring, fill, flare, hot))
        if a < 0.004:
            return KEEP if (side == 0 and xh == half - 1 and y == 0) else CLEAR
        col = mix(CORE, hexc('#FFD23C'), clamp01(1 - max(hot, flare * 0.6)))
        return col + (a,)
    return px


TEXTURES = {
    # name: (w, h, painter, font height, ascent)
    'vig': (256, 144, vig_px(256, 144), OVL_H, OVL_ASC),
    'spark': (64, 64, spark_px(64), SPARK_H, SPARK_H // 2 + 4),
    'burst': (256, 256, burst_px(256), BURST_H, BURST_H // 2 + 4),
    'glint_l': (160, 64, glint_half_px(0), GLINT_H, GLINT_H // 2 + 4),
    'glint_r': (160, 64, glint_half_px(1), GLINT_H, GLINT_H // 2 + 4),
}
assert list(TEXTURES) == NAMES
for _n, (_w, _h, _p, _fh, _asc) in TEXTURES.items():
    assert _w <= CELL_MAX and _h <= CELL_MAX, f'{_n}: a font cell over {CELL_MAX} px becomes the missing glyph'
    assert _asc <= _fh, f'{_n}: ascent > height fails the font codec'


def write_rp(rp):
    tex = rp / 'assets/rlk/textures/font/cb'
    if tex.exists():
        shutil.rmtree(tex)
    tex.mkdir(parents=True)
    providers = []
    for name, (w, h, painter, fh, asc) in TEXTURES.items():
        (tex / f'{name}.png').write_bytes(png(w, h, painter))
        providers.append({'type': 'bitmap', 'file': f'rlk:font/cb/{name}.png', 'ascent': asc, 'height': fh,
                          'chars': [chr(CP[name])]})
    sys.path.insert(0, str(ROOT / 'tools'))
    import combat_fx_paint
    from PIL import Image
    assert {n: v[:2] for n, v in combat_fx_paint.PICTURES.items()} == LIGHTS
    for name, (w, h) in LIGHTS.items():
        Image.fromarray(combat_fx_paint.paint(name)).save(tex / f'{name}.png', optimize=True)
        fh = LIGHT_U * h // w                        # ascent = half the height - 2: the middle of the picture lies on the entity
        providers.append({'type': 'bitmap', 'file': f'rlk:font/cb/{name}.png', 'ascent': fh // 2 - 2, 'height': fh, 'chars': [chr(CP[name])]})
    providers.append({'type': 'space', 'advances': {chr(SP_NEG1): -1}})
    providers.append({'type': 'reference', 'id': 'minecraft:default'})
    font = rp / 'assets/rlk/font/cb.json'
    font.parent.mkdir(parents=True, exist_ok=True)
    font.write_text(json.dumps({'providers': providers}, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    print(f'build_combat_fx: RP font rlk:cb ({len(TEXTURES) + len(LIGHTS)} glyphs) -> {font}')


# ------------------------------------------------------------------------------------------------- datapack
HEAD = '# Generated by tools/build_combat_fx.py (combat overhaul C, round V) - edit the generator, not this file.'


def gl(name):
    return chr(CP[name])


NEG1 = chr(SP_NEG1)
# title overlays: the glyph run of each (the pieces overlap through the negative spaces; every run advances 256 = the screen)
TITLES = {
    'vig': gl('vig') + NEG1,
}


def title_comp(run):
    return f'{{text:"",extra:[{{text:"{run}",font:"{FONT}",color:"white",shadow_color:0}}]}}'


def glyph_comp(run, color='white'):
    return f'{{text:"",extra:[{{text:"{run}",font:"{FONT}",color:"{color}"}}]}}'


def text_display(run, tag, scale, rot='[0f,0f,0f,1f]', dy='-0.12f', color='white'):
    s = f'{scale}f'
    return ('summon minecraft:text_display ~ ~ ~ {Tags:["rlk_cb_fx","' + tag + '","rlk_cb_new"],billboard:"center",'
            'background:0,shadow:0b,see_through:0b,line_width:400,brightness:{sky:15,block:15},view_range:2f,'
            'text:' + glyph_comp(run, color) + ',transformation:{translation:[0f,' + dy + ',0f],left_rotation:' + rot + ','
            f'scale:[{s},{s},{s}],right_rotation:[0f,0f,0f,1f]}}}}')


def card(run, tag, cb, scale='$(s)', **kw):
    """summon one glyph card and start its age (cb = shown ticks + 1: player/def/fx/tick ages it once in its spawn tick)"""
    macro = '$' in str(scale) or '$' in str(kw.get('color', ''))
    return [('$' if macro else '') + text_display(run, tag, scale, **kw),
            f'scoreboard players set @e[type=minecraft:text_display,tag=rlk_cb_new] cb {cb}',
            'tag @e[type=minecraft:text_display,tag=rlk_cb_new] remove rlk_cb_new']


# ------------------------------------------------------------------------------------------------- light cards
# A light card is one text_display with one of the LIGHTS. Its age (score cb) is counted by g/x, which player/def/fx/tick calls: 0 in the tick it is
# made. At cbE it is gone. What it does on its way stands in LIVES: changes at an age (>= 0) or that many ticks before its end (< 0); a change of
# picture or motion restarts a motion that still runs, so they follow each other. The cards of her tells (tag rlk_cb_w) belong to the world: they stand
# still while a perfect parry holds it (#btHold cb), stay beside her body (cbX, cbY, cbZ: 1/100 b) and are cbS / 1000 times as large (a tell far away
# is drawn larger). text_opacity -2 (= 254), not 255: only then the client draws a card after the item displays of her body instead of cutting its soft
# texels out of them; -128 is half. (Between the two it can be faded; on to 26 it would run over 0.)
SEL_NEW = '@e[type=minecraft:text_display,tag=rlk_cb_new]'
FX = 'rlk:player/def/fx/g'
FLAT = '[-0.7071068f,0f,0f,0.7071068f]'      # lies on the ground, its face up


def num(v):
    s = f'{v:.4f}'.rstrip('0').rstrip('.')
    return '0' if s in ('-0', '') else s


def ev(when, w=None, ky=1.0, pic=None, roll=None, dur=0, alpha=None, left=None):
    """one change: w = the width in blocks, ky = the height against the picture's own, roll in degrees, dur = the ticks it takes, alpha as text_opacity,
    left = only while at least that many ticks are left"""
    return dict(when=when, w=w, ky=ky, pic=pic, roll=roll, dur=dur, alpha=alpha, left=left)


RING_D = 0.84                                 # the diameter of a painted ring against its picture
RING, BLUE = 3.0 / RING_D, 2.7 / RING_D       # the gold ring 3.0 b, the blue one 2.7 b across
LIVES = {
    # the perfect parry (real ticks; the world stands still in 1..5)
    'bar': [ev(1, 11.6, 0.40, dur=5), ev(6, 3.4, 0.30, dur=2)],
    'star': [ev(1, 2.9, dur=1), ev(2, 2.6, pic='p_star_1', roll=24), ev(3, 2.45, dur=1, roll=20), ev(4, 2.2, pic='p_star_0', roll=-37), ev(5, 0.7, dur=1, roll=-30)],
    'sparks': [ev(1, 3.5, dur=1), ev(2, 4.0, pic='p_sparks_1', dur=2), ev(4, 4.5, pic='p_sparks_2', dur=2), ev(6, 5.0, pic='p_sparks_3', dur=3)],
    'still': [ev(1, alpha=-90)],                  # lightning: each shape full for a tick, weaker for the next (it crackles)
    # a stray bolt of her long combos: four shapes in eight ticks
    'bolt': [ev(2, 5.6, pic='p_arc_2'), ev(4, 5.4, pic='p_arc_4'), ev(6, 5.0, pic='p_arc_0', alpha=-128)],
    # the perfect dodge: red mist behind the one who missed (real ticks)
    'mist': [ev(1, 3.0, dur=3, roll=14), ev(-3, 3.6, dur=3, roll=26, alpha=-128)],
    # her tells
    'y_ring': [ev(1, RING, dur=3, roll=24), ev(4, RING * 1.05, pic='y_ring_1', dur=3, roll=38, left=4),
               ev(-3, RING * 1.17, pic='y_ring_2', dur=3, roll=54, alpha=-128)],
    'y_wave': [ev(1, 7.4, 0.58, dur=3), ev(4, 7.8, 0.48, pic='y_wave_1', dur=2, left=4), ev(7, 7.6, 0.52, pic='y_wave_0', dur=2, left=4),
               ev(-3, 6.4, 0.16, pic='y_wave_2', dur=3)],
    'y_star': [ev(1, 3.3, dur=2, roll=12), ev(-1, 1.0, dur=1, roll=20)],
    'v_star': [ev(1, 6.2, dur=2, roll=2), ev(3, 5.8, dur=3, roll=46), ev(-2, 1.4, dur=2, roll=62)],
    'v_ring': [ev(1, 3.4, dur=3, roll=20), ev(4, 3.7, pic='v_ring_1', dur=3, roll=34), ev(-4, 4.3, dur=4, roll=50, alpha=-128)],
    'v_mist': [ev(1, 4.1, dur=3, roll=-16), ev(4, 4.6, pic='v_mist_1', dur=3, roll=-30), ev(-3, 5.2, pic='v_mist_2', dur=3, roll=-44)],
    # the gold ring turns blue at 4; from 14 on the disc fills it, at the end (the lunge) it bursts
    'b_ring': [ev(1, BLUE * 0.92, dur=3, roll=20), ev(4, BLUE * 0.96, pic='b_ring_0', dur=2, roll=32), ev(6, BLUE, pic='b_ring_1', dur=3, roll=48),
               ev(9, BLUE * 0.97, pic='b_ring_2', dur=3, roll=64), ev(12, BLUE, pic='b_ring_1', dur=3, roll=80), ev(15, BLUE * 0.97, pic='b_ring_2', dur=4, roll=98),
               ev(-3, BLUE * 1.6, pic='b_ring_1', dur=3, roll=110, alpha=-100)],
    'b_disc': [ev(13, 0.8), ev(14, BLUE * 0.90, dur=5, roll=30), ev(-3, BLUE * 1.25, dur=3, roll=40, alpha=-128)],
    'b_wave': [ev(18, 2.2, 0.8), ev(19, 6.4, 0.7, dur=2), ev(-2, 7.0, 0.15, dur=2)],
}
WORLD = {k for k in LIVES if k[1] == '_'}


def roll_q(deg):
    a = math.radians(deg) / 2
    return f'[0f,0f,{num(math.sin(a))}f,{num(math.cos(a))}f]'


def light(pic, kind, life, w, ky=1.0, z=0.0, roll=0, at='~ ~ ~', bb='center', see=False, flat=False, alpha=-2, tag=''):
    """the commands that make one light card: `life` ticks long, its middle z blocks before (+) or behind (-) the place as the camera sees it"""
    assert kind in LIVES and pic in LIGHTS and (life == 'E' or life > max([e['when'] for e in LIVES[kind]] + [0])), (pic, kind, life)
    sx, sy = w / LIGHT_B, w / LIGHT_B * ky
    tags = ['rlk_cb_fx', 'rlk_cb_x', f'rlk_cb_k_{kind}', 'rlk_cb_new', *(['rlk_cb_w'] if kind in WORLD else []), *([tag] if tag else [])]
    turn = (f'left_rotation:{FLAT},', f'right_rotation:{roll_q(roll)}') if flat else (f'left_rotation:{roll_q(roll)},', 'right_rotation:[0f,0f,0f,1f]')
    out = [f'summon minecraft:text_display {at} {{Tags:[' + ','.join(f'"{t}"' for t in tags) + f'],billboard:"{"fixed" if flat else bb}",background:0,'
           f'text_opacity:{alpha}b,shadow:0b,see_through:{int(see)}b,line_width:1000,brightness:{{sky:15,block:15}},view_range:2f,'
           f'teleport_duration:{int(kind in WORLD)},text:{glyph_comp(gl(pic))},transformation:{{translation:[0f,0f,{num(z)}f],{turn[0]}'
           f'scale:[{num(sx)}f,{num(sy)}f,1f],{turn[1]}}}}}']
    return out + ([] if kind in WORLD else born(life))


def born(life):
    """starts the age of the cards just made"""
    return [f'scoreboard players set {SEL_NEW} cb -1', f'scoreboard players set {SEL_NEW} cbE {life}', f'tag {SEL_NEW} remove rlk_cb_new']


def merge(e, sx, sy):
    """the data merge of a change"""
    p = []
    if e['pic']:
        p.append(f'text:{glyph_comp(gl(e["pic"]))}')
    p += ['start_interpolation:0', f'interpolation_duration:{e["dur"]}']
    if e['alpha'] is not None:
        p.append(f'text_opacity:{e["alpha"]}b')
    t = [f'scale:[{sx}f,{sy}f,1f]'] if e['w'] is not None else []
    if e['roll'] is not None:
        t.append(f'left_rotation:{roll_q(e["roll"])}')
    if t:
        p.append('transformation:{' + ','.join(t) + '}')
    return 'data merge entity @s {' + ','.join(p) + '}'


def light_files():
    out = {}
    x = ['# @s = a light card, at @s (player/def/fx/tick): one tick older, its change of this tick. The cards of her tells stand still with the world.',
         'execute if entity @s[tag=rlk_cb_w] if score #btHold cb matches 1 run return 0',
         'execute unless score @s cbE = @s cbE run return run kill @s',
         'scoreboard players add @s cb 1',
         'execute if score @s cb >= @s cbE run return run kill @s',
         f'execute if entity @s[tag=rlk_cb_w] run function {FX}/fol',
         '# #e = - the ticks that are left', 'scoreboard players operation #e cb = @s cb', 'scoreboard players operation #e cb -= @s cbE']
    for kind, evs in LIVES.items():
        if not evs:
            continue
        x.append(f'execute if entity @s[tag=rlk_cb_k_{kind}] run return run function {FX}/x/{kind}')
        body = [f'# The changes of the light card "{kind}" by its age cb (#e: by the ticks left).']
        for i, e in enumerate(evs):
            sc = f'score @s cb matches {e["when"]}' if e['when'] >= 0 else f'score #e cb matches {e["when"]}'
            if e['left']:
                sc += f' if score #e cb matches ..{-e["left"]}'
            sx, sy = ((e['w'] / LIGHT_B, e['w'] / LIGHT_B * e['ky']) if e['w'] is not None else (0, 0))
            if kind in WORLD and e['w'] is not None:
                body.append(f'execute if {sc} run return run function {FX}/x/{kind}_{i}')
                out[f'x/{kind}_{i}'] = ['# Internal: the size of this change by the tell\'s own (cbS / 1000).',
                                        f'execute store result storage rlk:cb k.x float {sx / 1000:.7f} run scoreboard players get @s cbS',
                                        f'execute store result storage rlk:cb k.y float {sy / 1000:.7f} run scoreboard players get @s cbS',
                                        f'function {FX}/x/{kind}_{i}m with storage rlk:cb k']
                out[f'x/{kind}_{i}m'] = ['# Internal (macro).', '$' + merge(e, '$(x)', '$(y)')]
            else:
                body.append(f'execute if {sc} run return run {merge(e, num(sx), num(sy))}')
        out[f'x/{kind}'] = body
    out['x'] = x
    out['fol'] = ['# @s = a card of a tell: to its place beside her body (gone with her).',
                  'execute unless entity @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run return run kill @s',
                  *[f'execute store result storage rlk:cb f.{a.lower()} double 0.01 run scoreboard players get @s cb{a}' for a in 'XYZ'],
                  f'execute at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function {FX}/fol_m with storage rlk:cb f']
    out['fol_m'] = ['# Internal (macro).', '$tp @s ~$(x) ~$(y) ~$(z)']
    out['born_w'] = ['# @s = a new card of a tell: its size and its place beside her body.', 'scoreboard players set @s cb -1', 'scoreboard players operation @s cbS = #s cb',
                     *[f'execute store result score @s cb{a} run data get entity @s Pos[{i}] 100' for i, a in enumerate('XYZ')],
                     *[f'scoreboard players operation @s cb{a} -= #{a.lower()} cb' for a in 'XYZ'], 'tag @s remove rlk_cb_new']
    size = ['# #s cb = the size of a tell in thousandths: far away it is drawn larger (the camera stands about 4 b behind the player).',
            'scoreboard players set #s cb 1000', 'execute unless entity @a[tag=player,distance=..5] run scoreboard players set #s cb 1220',
            'execute unless entity @a[tag=player,distance=..9] run scoreboard players set #s cb 1480',
            *[f'scoreboard players set #{a} cb 0' for a in 'xyz'], *[f'execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] store result score #{a.lower()} cb run data get entity @s Pos[{i}] 100' for i, a in enumerate('XYZ')]]
    out['size'] = size

    def ages(*rows):
        return [f'scoreboard players set @e[type=minecraft:text_display,tag=rlk_cb_new,tag=rlk_cb_k_{k}] cbE {n}' for k, n in rows]
    done = [f'execute as {SEL_NEW} run function {FX}/born_w']
    # ---- the perfect parry
    out['p_light'] = ['# The light of a perfect parry at the point of contact, tick 0: the bar of light across the picture (over everything, as a lens draws it), the star,',
                      '# the grains that fly off.',
                      *light('p_bar', 'bar', 8, 8.0, 0.92, see=True), *light('p_star_0', 'star', 6, 2.3, z=0.1), *light('p_sparks_0', 'sparks', 9, 3.0, z=0.05)]
    bolts = ['# The lightning after a perfect parry, a new shape every other tick of 6..14 (#btA cb): over the ground at the avatar\'s feet; through the point of contact',
             '# (here), then smaller and beside it, and small on the attacker. Once the star of the next blow stands (#btCue cb: rlk:boss/scarlet/fx/p/glint {c:2}',
             '# sets it and takes away what is in the air) the air stays clear: the star is as golden as the lightning.']
    air = []
    for t, k, w, dx, crawl, cw in ((6, 0, 6.4, 0.0, 0, 7.2), (8, 1, 4.8, 1.1, None, 0), (10, 2, 4.6, -1.2, 1, 6.8), (12, 3, 3.8, 1.0, None, 0), (14, 4, 3.2, -0.9, 2, 5.6)):
        air.append(f'execute if score #btA cb matches {t} rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^{num(dx) if dx else ""} ^ ^ run function {FX}/arc_{k} {{s:{num(w / LIGHT_B)}}}')
        if crawl is not None:
            for d, y in (('..36', 0.62), ('36..', 0.04)):   # on the tips of the reeds in the arena, on the bare ground everywhere else
                bolts.append(f'execute if score #btA cb matches {t} at @e[tag=rlk_body,x=880,y=201,z=8,distance={d},limit=1] positioned ~ ~{y} ~ run function {FX}/crawl_{crawl} {{s:{num(cw / LIGHT_B)}}}')
    for t, k, w, y in ((7, 3, 2.7, 1.1), (9, 1, 2.4, 0.9), (11, 4, 2.5, 1.2), (13, 2, 2.2, 0.8)):
        air.append(f'execute if score #btA cb matches {t} at @e[tag=rlk_bt_atk,limit=1] positioned ~ ~{num(y)} ~ run function {FX}/arc_{k} {{s:{num(w / LIGHT_B)}}}')
    bolts += ['execute if score #btCue cb matches 1 run return 0', *air]
    out['p_bolts'] = bolts
    for k in range(5):
        out[f'arc_{k}'] = ['# {s}: lightning in the air here, two ticks (2.4 b wide at 1).', *macro_scale(light(f'p_arc_{k}', 'still', 2, LIGHT_B, tag='rlk_cb_air'))]
    for k in range(3):
        out[f'crawl_{k}'] = ['# {s}: lightning over the ground here, two ticks (2.4 b wide at 1).', *macro_scale(light(f'p_crawl_{k}', 'still', 2, LIGHT_B, flat=True))]
    out['bolt'] = ['# Golden lightning from above down to the floor here (no hit): the stray bolts of her long combos (boss/scarlet/fx/p/deco_bolt).',
                   *light('p_arc_4', 'bolt', 8, 5.6, at='~ ~1.8 ~')]
    out['foe_mist'] = ['# A perfect dodge: red mist a little behind the one whose blow missed, as the camera sees it (here = the middle of the body), ten real ticks.',
                       *light('r_mist', 'mist', 10, 1.6, z=-0.8)]
    # ---- her tells; @s = her body, here = her feet
    up = [f'execute if score #s cb matches ..1100 positioned ~ ~1.35 ~ run function {FX}/%s', f'execute if score #s cb matches 1101..1400 positioned ~ ~1.6 ~ run function {FX}/%s',
          f'execute if score #s cb matches 1401.. positioned ~ ~1.85 ~ run function {FX}/%s']
    out['tell_y'] = ['# {t}: the yellow tell for t + 3 ticks (t >= 100: the big one for t - 100 + 3): a hollow gold ring opens a block behind her as the camera sees it, threads',
                     '# of light swing across it from side to side before her chest, a white-hot star behind her at the start. Here = her feet.',
                     f'function {FX}/size', '$scoreboard players set #t cb $(t)', 'scoreboard players set #k cb 115', 'execute if score #t cb matches 100.. run scoreboard players operation #s cb *= #k cb', 'scoreboard players set #k cb 100',
                     'execute if score #t cb matches 100.. run scoreboard players operation #s cb /= #k cb', 'execute if score #t cb matches 100.. run scoreboard players remove #t cb 100',
                     'scoreboard players add #t cb 3', *[u % 'tell_y1' for u in up]]
    out['tell_y1'] = ['# Internal: the cards of the yellow tell; here = the middle of the ring.',
                      *light('y_ring_0', 'y_ring', 'E', 0.9, z=-1.0), *light('y_star', 'y_star', 'E', 1.4, z=-0.9), *light('y_wave_0', 'y_wave', 'E', 2.4, 1.3, z=0.45, at='~ ~-0.2 ~'),
                      *ages(('y_star', 4)), *[f'scoreboard players operation @e[type=minecraft:text_display,tag=rlk_cb_new,tag=rlk_cb_k_{k}] cbE = #t cb' for k in ('y_ring', 'y_wave')], *done]
    out['tell_v'] = ['# The violet tell at her sword hand (here = the hand), but not lower than her chest: the avatar the camera follows would hide it.', f'function {FX}/size',
                     'summon minecraft:marker ~ ~ ~ {Tags:["rlk_cb_h"]}', 'execute store result score #h cb run data get entity @e[type=minecraft:marker,tag=rlk_cb_h,limit=1] Pos[1] 100',
                     'kill @e[type=minecraft:marker,tag=rlk_cb_h]', 'scoreboard players operation #h cb -= #y cb',
                     *[f'execute if score #h cb matches {r} positioned ~ ~{num(dy)} ~ run return run function {FX}/tell_v1' for r, dy in
                       (('..29', 1.05), ('30..49', 0.8), ('50..69', 0.6), ('70..89', 0.4), ('90..109', 0.2))], f'function {FX}/tell_v1']
    out['tell_v1'] = ['# Internal: the cards of the violet tell; here = the middle of the ring. Before her body a white-hot star of four long thin rays that turns from x over + to',
                     '# x (upright only for a moment: its rays pass beside her face); behind her as the camera sees it a ring and torn violet smoke.',
                     *light('v_mist_0', 'v_mist', 'E', 1.2, z=-1.15), *light('v_ring_0', 'v_ring', 'E', 0.5, z=-1.05), *light('v_star', 'v_star', 'E', 1.6, z=0.35, roll=-38),
                     *ages(('v_star', 8), ('v_ring', 12), ('v_mist', 11)), *done]
    out['tell_b'] = ['# The blue tell (22 ticks, the lunge follows at 19): the gold ring and the threads of the yellow tell, at 4 the ring turns blue, from 14 on a deep blue disc',
                     '# fills it, at the lunge it bursts outwards with a pale flash. Here = her feet.', f'function {FX}/size', *[u % 'tell_b1' for u in up]]
    out['tell_b1'] = ['# Internal: the cards of the blue tell; here = the middle of the ring.',
                      *light('b_disc', 'b_disc', 'E', 0.001, z=-1.1), *light('y_ring_0', 'b_ring', 'E', 0.9, z=-1.0), *light('b_wave', 'b_wave', 'E', 0.001, z=-0.9),
                      *light('y_wave_0', 'y_wave', 'E', 2.4, 1.3, z=0.45, at='~ ~-0.2 ~'), *ages(('b_disc', 22), ('b_ring', 22), ('b_wave', 23), ('y_wave', 7)), *done]
    out['clear_w'] = ['# The cards of her tells go (her effects are cleared: boss/scarlet/fx/clear).', 'kill @e[type=minecraft:text_display,tag=rlk_cb_w]']
    return out


def macro_scale(lines):
    """the summon of `light` at scale 1 -> a macro line with the scale {s}"""
    assert 'scale:[1f,1f,1f]' in lines[0], lines[0]
    return ['$' + lines[0].replace('scale:[1f,1f,1f]', 'scale:[$(s)f,$(s)f,1f]'), *lines[1:]]


def write_dp():
    if DP_OUT.exists():
        shutil.rmtree(DP_OUT)
    DP_OUT.mkdir(parents=True)
    files = {
        'title': [
            '# {g,in,hold,out,t}: a full-screen overlay of the font rlk:cb on the title line (g = vig: the perfect dodge\'s dark',
            '# vignette) for every player; vBig = t (= in + hold + out) rests',
            '# the F5 crosshair title meanwhile. The caller checks that no other big title or bottom line (vBig / ttlT) is up',
            '# (player/def/fx/ovl).',
            '$title @a[tag=player] times $(in) $(hold) $(out)',
            '$function rlk:player/def/fx/g/t_$(g)',
            '$scoreboard players set @a[tag=player] vBig $(t)'],
    }
    for g, run in TITLES.items():
        files[f't_{g}'] = [f'# Internal: the {g} overlay.', f'title @a[tag=player] title {title_comp(run)}']
    files['spark'] = [
        '# {s, c}: the normal guard\'s spark (rlk:cb spark, 0.4 b at scale 1; tiers 2 and 1, the perfect parry\'s contact) in the',
        '# text colour c (round W: a colour per tier - the glyph is pale yellow-white, the colour multiplies it), tags rlk_cb_fx',
        '# rlk_cb_spark: cb 4 = shown 1 t, gone in 2 t.',
        *card(gl('spark'), 'rlk_cb_spark', 4, color='$(c)')]
    files['burst'] = [
        '# {s}: the perfect dodge\'s radial pink-red burst (rlk:cb burst, 1.4 b at scale 1), tags rlk_cb_fx rlk_cb_burst:',
        '# cb 4 = it grows for 2 t and is gone on the third.',
        *card(gl('burst'), 'rlk_cb_burst', 4, dy='-0.4f')]
    files['glint'] = [
        '# The unparriable warning glint (rlk:cb glint_l + glint_r: a gold sphere-ring with a long horizontal flare, 1.4 b x 7 b)',
        '# as a billboard text_display here (tags rlk_cb_fx rlk_cb_glint; aged by player/def/fx/tick, the first time in the tick',
        '# it is made: cb 6 = bright 2 t, fading 4 t).',
        *card(gl('glint_l') + NEG1 + gl('glint_r') + NEG1, 'rlk_cb_glint', 6, scale=1)]
    files.update(light_files())
    for name, lines in files.items():
        (DP_OUT / f'{name}.mcfunction').parent.mkdir(parents=True, exist_ok=True)
        (DP_OUT / f'{name}.mcfunction').write_text('\n'.join([HEAD] + lines) + '\n', encoding='utf-8')
    print(f'build_combat_fx: {len(files)} datapack functions -> {DP_OUT.relative_to(ROOT)}')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--resourcepack', type=Path, default=None)
    a = ap.parse_args()
    write_dp()
    if a.resourcepack is not None:
        write_rp(a.resourcepack.resolve())


if __name__ == '__main__':
    main()
