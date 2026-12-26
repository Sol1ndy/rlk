"""field_cards.py: what stands in the arena as entities. The picture cards (the moon, its halo, the marks on the slabs, the mist, the
clouds, the far ruins, the light round the lanterns, the red night's floating lights): text_displays whose one glyph of the font
rlk:field is the picture. And the props (the two leaning slabs, leaning and fallen poles): block_displays.

One table for both sides: tools/build_field_rp.py draws the pictures and writes the font from GLYPHS, tools/build_field.py
writes the functions rlk:field/cards/* from CARDS (functions()).

  GLYPHS  {name: (code point of the look `moon`, height in blocks, (picture width, height) in px)}; the picture of the look
          `crimson` has the code point + RED. A glyph is drawn round its entity: the font's ascent puts the picture's centre
          on the entity. 1 block = 40 font px at scale 1.
  CARDS   [(tag, glyph, x, y, z, yaw, colour, scale, lean)]. yaw 0 = the picture faces south (+z), None = always to the camera; lean =
          degrees the picture's top leans to its right.
  PROPS   [(tag, block, x, y, z, yaw, (width, height, depth), lean, pitch)]: a block stretched to a box that stands on the point, leaning
          to its right (lean) and to its back (pitch) by degrees.

Colour: red byte 251 (tools/build_player_hud.py, core/text) = a card of the sky: no fog, no light of the world, its brightness is
the green byte (255 = as painted) and it fades out between 110 and 135 blocks from the eye, so it is not seen from the day valley.
Any other red byte: a normal text (the fog and the light of the world).

Tags: every card and prop carries rlk_fc, the version tag TAG_VER and the tag of its kind; rlk_fc_moon, rlk_fc_halo, rlk_fc_sign and
rlk_fc_mist are used by scenes (function rlk:view/moon/set {x,y,z,s}, rlk:view/moon/home; the bright moments of the moon:
rlk:field/cards/moon_bright, moon_normal). rlk_fc_moon2, rlk_fc_halo2 = a second pair that waits unseen (view_range 0): a scene places and
sizes it ahead (rlk:view/moon/ready) and lets the two pairs change places at a cut (rlk:view/moon/swap). Scenes never change which picture is shown: that is the look's (rlk:field/cards/look/*).
"""
import math

FONT = 'rlk:field'
RED = 0x10                       # the code point of a picture in the look `crimson` = that of `moon` + RED
PX = 0.025                       # blocks per font px of a text_display at scale 1
VER = 2                          # raise it when CARDS, PROPS or GLYPHS change: rlk:field/cards/ensure spawns them anew
TAG = 'rlk_fc'
TAG_VER = f'rlk_fc_v{VER}'
CX, CZ = 880.0, 8.0              # the middle of the field

GLYPHS = {
    'moon': (0xe900, 18.0, (256, 256)),
    'halo': (0xe901, 43.2, (256, 256)),
    'sign_w': (0xe902, 14.0, (32, 256)),
    'sign_e': (0xe903, 14.0, (32, 256)),
    'mist': (0xe904, 5.6, (256, 76)),
    'cloud': (0xe905, 15.0, (256, 96)),
    'ruin_a': (0xe906, 46.0, (256, 256)),
    'ruin_b': (0xe907, 46.0, (256, 256)),
    'glow': (0xe908, 7.0, (128, 128)),
    'mote': (0xe909, 2.6, (64, 64)),
}

# the lanterns: the middle of the light and the size of the glow (the walls' and the stone ones': tools/mboss_arena_hr_field.py)
LANTERNS = ((853.5, 202.5, 0.5, 0.62), (853.5, 202.5, 15.5, 0.62), (860.5, 202.5, 27.5, 0.62), (872.5, 202.5, 34.5, 0.62), (887.5, 202.5, 34.5, 0.62),
            (899.5, 202.5, 27.5, 0.62), (906.5, 202.5, 0.5, 0.62), (906.5, 202.5, 15.5, 0.62), (881.5, 204.5, -23.5, 0.95), (895.5, 204.5, -23.5, 0.95),
            (901.5, 204.5, -14.5, 0.85))
MOON = (889.0, 218.0, -34.0)     # = MOON_POS of tools/mboss_scarlet/api.py and of rlk:view/moon/home
HALO_BACK = 0.2                  # the halo hangs this far behind the moon
# A text of opacity 255 is drawn among the solid things and hides what is drawn after it behind its faintest dots; one of 254 (-2b) is
# drawn after them. So the cards with soft edges have 254. The moon and what hangs behind it (clouds, ruins) are drawn first.
SOFT = ('halo', 'halo2', 'sign', 'mist', 'glow', 'mote')
WAIT = ('halo2', 'moon2')        # unseen until a scene shows them
NORMAL, BRIGHT = '#fbd7ff', '#fbffff'        # the moon and its halo: normal, and in a bright moment (green byte = brightness)


def _in(bearing, r, y):
    """a point r blocks from the middle on a compass bearing and the yaw with which a card there faces the middle"""
    a = math.radians(bearing)
    return (round(CX + r * math.sin(a), 2), y, round(CZ - r * math.cos(a), 2), round(bearing % 360, 1))


def cards():
    out = [('halo', 'halo', MOON[0], MOON[1], MOON[2] - HALO_BACK, 0.0, NORMAL, 1.0, 0.0),
           ('moon', 'moon', *MOON, 0.0, NORMAL, 1.0, 0.0)]
    out += [(kind + '2', *row) for kind, *row in out]
    # the marks on the slabs: a card just before each slab's south face, leaning in with it
    for name, x, lean in (('sign_w', 883.5, 5.4), ('sign_e', 892.9, -5.4)):
        out.append(('sign', name, x, 211.6, -27.85, 0.0, BRIGHT, 1.0, lean))
    # mist low between the poles, a closed ring (lower before the slabs and the moon); clouds round the moon; ruins far behind the wood
    for k in range(2, 11):
        out.append(('mist', 'mist', *_in(7 + 30 * k, 31.0, 203.4), '#fbe6ff', 1.0, 0.0))
    for k in range(7):
        out.append(('mist', 'mist', *_in(-33 + 14 * k, 31.0, 202.2), '#fbe6ff', 0.56, 0.0))
    out.append(('cloud', 'cloud', 873.0, 224.5, -34.7, 0.0, '#fbf0ff', 1.0, 0.0))
    out.append(('cloud', 'cloud', 908.0, 212.5, -34.9, 0.0, '#fbd0ff', 1.15, 0.0))
    for b, g, r, y, s in ((-24, 'ruin_a', 62, 219, 1.0), (40, 'ruin_b', 62, 219, 1.0), (-62, 'ruin_b', 60, 226, 1.0), (82, 'ruin_a', 60, 226, 1.0),
                          (-104, 'ruin_a', 60, 226, 1.0), (124, 'ruin_b', 60, 226, 1.0)):
        out.append(('ruin', g, *_in(b, r, y), '#fbffff', s, 0.0))
    # the warm light round every lantern: the eight on the wall, the two at the slabs' feet, the one on the islet
    for x, y, z, s in LANTERNS:
        out.append(('glow', 'glow', x, y, z, None, '#fbe0ff', s, 0.0))
    # small lights that float between the poles in the red night (in the silver one their picture is empty)
    for k in range(9):
        b, q = (k * 137.5 + 20) % 360, (k * 0.618) % 1
        out.append(('mote', 'mote', *_in(b, 27.6 + 7 * q, 203.8 + 6.5 * ((k * 0.382) % 1))[:3], None, '#fbffff', round(0.35 + 0.5 * q, 2), 0.0))
    return out


SLAB = {'foot': 5.5, 'lean': 2.0 / 21, 'base': 203.0, 'top': 222.0, 'front': -28.0, 'x': 888.2, 'n': 8}       # the slabs: two hewn blades that lean together
SLAB_STONE = 'purpur_pillar[axis={}]'      # drawn as slate by the resource pack (nothing else in the map uses the block)
POLE = 'bamboo[age=0,leaves=none,stage=1]'


def props():
    out = []
    y0 = SLAB['base']
    for s in (-1, 1):
        lean = -s * math.degrees(math.atan(SLAB['lean']))
        n, h = SLAB['n'], (SLAB['top'] - y0) / SLAB['n']
        for i in range(n):
            t = (i + 0.5) / n
            w = 3.7 - 2.3 * t if i < n - 1 else 0.75
            y = y0 + i * h
            out.append(('slab', SLAB_STONE.format('xyz'[(i + (s > 0)) % 3]), SLAB['x'] + s * (SLAB['foot'] - SLAB['lean'] * (y - y0)), y, SLAB['front'],
                        0.0, (round(w, 2), round(h / math.cos(math.radians(lean)) * 1.004, 3), round(2.3 - 1.2 * t, 2)), lean, 0.0))
    # leaning poles between the field and the wood: (bearing, distance, length, lean, pitch)
    for b, r, ln, lean, pitch in ((-26, 29.2, 15, 9, 0), (-41, 28.8, 13, -13, 3), (-57, 29.5, 16, 8, -4), (-83, 28.7, 14, -10, 2), (-108, 29.4, 15, 12, 0),
                                  (-137, 28.9, 13, -8, 4), (-158, 29.6, 14, 11, 0), (31, 28.8, 16, 11, 0), (47, 29.6, 14, 14, 2), (52, 28.7, 13, -7, -3),
                                  (78, 29.3, 15, 10, 0), (101, 28.8, 14, -12, 3), (128, 29.5, 16, 9, 0), (156, 28.9, 13, -10, 0)):
        x, y, z, yaw = _in(b, r, 200.2)
        out.append(('pole', POLE, x, y, z, yaw, (1.35, float(ln), 1.35), float(lean), float(pitch)))
    # dry yellow poles that fell into the reeds: (x, z, yaw, length)
    for x, z, yaw, ln in ((868.4, 21.3, 24, 4.6), (893.7, 17.8, -51, 3.8), (897.2, 0.6, 12, 4.8), (866.1, -3.4, -33, 4.2), (874.8, 27.9, 68, 3.4), (889.6, -11.7, 41, 3.9)):
        out.append(('fallen', 'stripped_bamboo_block[axis=y]', x, 201.12, z, float(yaw), (0.15, ln, 0.15), 85.0, 0.0))
    return out


CARDS = cards()
PROPS = props()
COUNT = len(CARDS) + len(PROPS)


def glyph(name, red=False):
    return chr(GLYPHS[name][0] + (RED if red else 0))


def height_px(name):
    return round(GLYPHS[name][1] / PX)


def _esc(ch):
    return f'\\u{ord(ch):04x}'


def _text(name, red, colour):
    return f'{{text:"{_esc(glyph(name, red))}",font:"{FONT}",color:"{colour}"}}'


def _num(v):
    return f'{v:.2f}'.rstrip('0').rstrip('.') if v != int(v) else f'{int(v)}.0'


def _quat(x=0.0, z=0.0):
    """the turn by x degrees about the x axis or by z degrees about the z axis (x, y, z, w)"""
    a = math.radians(x or z) / 2
    return (math.sin(a) if x else 0.0, 0.0, math.sin(a) if z else 0.0, math.cos(a))


def _mul(a, b):
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz)


def _turn(q, v):
    x, y, z, w = _mul(_mul(q, (*v, 0.0)), (-q[0], -q[1], -q[2], q[3]))
    return (x, y, z)


def _transform(move, q, size):
    def fl(v):
        return '[' + ','.join(f'{round(a, 5) + 0.0:g}f' for a in v) + ']'
    return f'{{translation:{fl(move)},left_rotation:{fl(q)},right_rotation:[0f,0f,0f,1f],scale:{fl(size)}}}'


def functions(note, leaf):
    """{path: text} of the functions rlk:field/cards/*. note = the first line of every generated function; leaf = a leaf of a cherry crown
    outside the arena box (tools/mboss_arena_hr_field.py: outer_leaf)"""
    sel = '@e[type=minecraft:text_display,tag=' + TAG + '_{}]'
    out = {}

    def put(path, *lines):
        out[path] = '\n'.join((note,) + lines) + '\n'

    def summon(red):
        rows = []
        for kind, g, x, y, z, yaw, col, s, lean in CARDS:
            tr = '' if (s, lean) == (1.0, 0.0) else f',transformation:{_transform((0, 0, 0), _quat(z=-lean), (s, s, s))}'
            way = 'billboard:"center",' if yaw is None else 'billboard:"fixed",'
            soft = 'text_opacity:-2b,' if kind in SOFT else ''
            rows.append(f'summon minecraft:text_display {_num(x)} {_num(y)} {_num(z)} {{Tags:["{TAG}","{TAG_VER}","{TAG}_{kind}","{TAG}_g_{g}"],{way}{soft}'
                        f'background:0,shadow:0b,line_width:4000,view_range:{0 if kind in WAIT else 3}f,Rotation:[{yaw or 0.0}f,0f],text:{_text(g, red, col)}{tr}}}')
        for kind, block, x, y, z, yaw, (w, h, d), lean, pitch in PROPS:
            q = _mul(_quat(x=-pitch), _quat(z=-lean))
            name, _, st = block.rstrip(']').partition('[')
            state = f'{{id:"minecraft:{name}",properties:{{{",".join(f"{k}:{chr(34)}{v}{chr(34)}" for k, v in (p.split("=") for p in st.split(",")))}}}}}'
            foot = _turn(q, (-w / 2, 0.0, -d if kind == 'slab' else -d / 2))
            rows.append(f'summon minecraft:block_display {_num(x)} {_num(y)} {_num(z)} {{Tags:["{TAG}","{TAG_VER}","{TAG}_{kind}"],view_range:3f,'
                        f'brightness:{{sky:15,block:0}},Rotation:[{round(yaw, 1)}f,0f],block_state:{state},transformation:{_transform(foot, q, (w, h, d))}}}')
        return rows

    def dress(red):
        """the pictures of a look on the standing cards: the glyph only (colour, place and size stay)"""
        return [f'execute as @e[type=minecraft:text_display,tag={TAG}_g_{g}] run data modify entity @s text.text set value "{_esc(glyph(g, red))}"'
                for g in dict.fromkeys(c[1] for c in CARDS)]

    put('field/cards/spawn',
        '# 하늘의 카드(달 · 달무리 · 비석의 무늬 · 안개 · 구름 · 먼 폐허)를 새로 세운다(실행자 없음). 그림은 경기장이 지금 보이는 겉모습의 것이다',
        'execute if data storage rlk:mboss {look_hr_field:"crimson"} in minecraft:overworld run return run function rlk:field/cards/spawn_red',
        'execute if data storage rlk:mboss {look_hr_field:"dark"} in minecraft:overworld run return run function rlk:field/cards/spawn_red',
        'execute in minecraft:overworld run function rlk:field/cards/spawn_moon')
    put('field/cards/spawn_moon', '# 은빛 밤의 카드를 새로 세운다(있던 카드는 지운다). 부르는 곳: 경기장 짓기의 마지막 틱, spawn. 오버월드에서', f'kill @e[tag={TAG}]', *summon(False))
    put('field/cards/spawn_red', '# 붉은 밤의 카드를 새로 세운다(있던 카드는 지운다). 부르는 곳: spawn. 오버월드에서', f'kill @e[tag={TAG}]', *summon(True))
    put('field/cards/look/moon', '# 겉모습 moon: 카드의 그림을 은빛 밤의 것으로(경기장 겉모습 작업의 첫 틱이 부른다)', *dress(False),
        'function rlk:field/approach/reeds_moon')
    put('field/cards/look/red', '# 겉모습 crimson · dark: 카드의 그림을 붉은 밤의 것으로(경기장 겉모습 작업의 첫 틱이 부른다)', *dress(True),
        'function rlk:field/approach/reeds_red')
    for nm, col, what in (('moon_bright', BRIGHT, '달과 달무리를 환하게(큰 기술의 순간). 그림은 그대로 두고 밝기만 바꾼다'), ('moon_normal', NORMAL, '달과 달무리를 평소의 밝기로')):
        put(f'field/cards/{nm}', f'# {what}',
            f'execute as {sel.format("g_moon")} run data modify entity @s text.color set value "{col}"',
            f'execute as {sel.format("g_halo")} run data modify entity @s text.color set value "{col}"')
    put('field/cards/ensure',
        '# 카드가 모자라거나 겹쳤거나 옛 판의 것이면 다시 세운다. rlk:field/sky/tick 이 플레이어가 경기장 쪽에 있을 때 1초에 한 번 부른다(실행자 없음).',
        '# 경기장 상자의 네 귀퉁이가 두 번 이어서 읽혀 있을 때만 센다: 청크의 엔티티는 블록보다 조금 늦게 읽힌다',
        'execute unless loaded 832 200 -52 run return run scoreboard players set #fcLd field 0',
        'execute unless loaded 928 200 -52 run return run scoreboard players set #fcLd field 0',
        'execute unless loaded 820 200 56 run return run scoreboard players set #fcLd field 0',
        'execute unless loaded 940 200 56 run return run scoreboard players set #fcLd field 0',
        'scoreboard players add #fcLd field 1',
        'execute unless score #fcLd field matches 3.. run return 0',
        'scoreboard players set #fcLd field 3',
        '# (상자 밖으로 나간 벚나무 갓이 아직 골짜기의 빛깔이다)',
        'execute in minecraft:overworld if block {} {} {} minecraft:cherry_leaves[distance=1] run function rlk:field/approach/crowns'.format(*leaf),
        f'execute store result score #fcN field if entity @e[tag={TAG}]',
        f'execute store result score #fcV field if entity @e[tag={TAG_VER}]',
        f'execute if score #fcN field matches {COUNT} if score #fcV field matches {COUNT} run return 0',
        'function rlk:field/cards/spawn')
    put('field/cards/kill', '# 카드를 모두 지운다(rlk:uninstall). 일심정토로 통하는 문에 서 있는 것도', f'kill @e[tag={TAG}]', 'function rlk:field/door/kill')
    return out
