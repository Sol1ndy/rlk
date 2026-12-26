#!/usr/bin/env python3
"""The skill screen (function rlk:skills, the chat's [ 여기 ] -> settings/room/start_sk, settings/room/sk/**): eight pages in the white room of the skins. On each the
avatar does the real skill again and again; under her stand the keys, the name, the price and the text. **PAGES below is the one table of all of it.**

    python3 tools/build_skill_room.py [--datapack .] [--resourcepack <unpacked RP>]        (needs numpy and Pillow; tools/talk/talk.ttf)

To change a text, a name, a key or a price: change it in PAGES and run this. A line may be up to 1070 units wide (1080 units = the picture's height), a page has
up to three lines; the script stops when something does not fit. The numbers of the skills themselves (ticks, steps, effects) are not here: she really does them.

Writes, resource pack (only with --resourcepack):
  assets/rlk/textures/item/skill/signs.png     the words, 2 texels a unit, in three layers (red, green, blue = how much of a texel a letter covers); a line wider than the
                                               picture goes on in the row below. Its first 64 x 64 texels tell their own column (green) and row (blue), so that the
                                               shader finds the picture in the atlas. Its width WIDE is chosen so that the items' atlas, all item pictures of the pack
                                               together, stays 4096 x 4096 (tools/dev/atlas_px.py tells; other widths make it 8192 x 4096)
  assets/rlk/models/item/skill/{signs,shadow}.json, assets/rlk/items/skill/{signs,shadow}.json     the sheet of the signs; the ground under her
  assets/rlk/shaders/include/show.glsl         tools/skill_show.glsl with the table of the words (used by core/item.vsh, .fsh and core/text.vsh)
  assets/rlk/shaders/include/show_ink.glsl     tools/skill_ink.glsl as it is (core/text.fsh)
datapack (generated):
  settings/room/sk/g/act                       what the avatar does on the page
  settings/room/sk/g/keep, back                every score of the player that the skills' own functions may write: noted on entering, given back on leaving
                                               (found by reading those functions: a score that a skill begins to use is in the list by itself)
Compares on every run the numbers which the hand-written commands share with the picture (check_pack) and stops when they differ.
Regeneration order: after tools/build_player_runtime.mjs and tools/build_skill_fx.py (their functions are read); tools/build_fade.py's numbers are read, not its output.
"""
import argparse
import json
import math
import re
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

import build_fade as fade
import build_skin_room as skins

HERE = Path(__file__).resolve().parent
SHOW, INK = ((HERE / f).read_text(encoding='utf-8') for f in ('skill_show.glsl', 'skill_ink.glsl'))
# One page after the other as the arrows go; the first four are the beta skills, the others the burst skills (the caption, the first key, the colours).
# key: the number on the second key. cost: squares (four = one set). does: what the avatar does, one after the other: the number of the skill in player/sk/begin (#id sk)
# and how: 'tap', 'chain' = with its follow-up, 'hold' = with the button held; buff = so many ticks of its buff are shown afterwards
CAPTION, KEY = ('베타 스킬', '버스트 스킬'), ('우클릭', 'ALT')
PAGES = [
    dict(key='1', name='트리플렛', cost=8, does=[(1, 'chain')], text=[
        '전방으로 세 번 찌른다.',
        "한 번 더 발동 시 '쿼드러플렛'을 발동하여 앞으로 살짝 전진하며 한 번 더 찌른다.",
        '4타는 적의 균형치를 한 칸 깎는다.']),
    dict(key='2', name='슬래시', cost=8, does=[(2, 'chain')], text=[
        '발도하는 듯한 동작으로 전방을 크게 벤다.',
        "한 번 더 발동 시 '크레센트 슬래시'를 발동하여",
        '왼손으로 검을 역수로 고쳐쥐고 같은 궤적으로 한 번 더 크게 벤다.']),
    dict(key='3', name='실드 브레이커', cost=8, does=[(3, 'tap'), (3, 'hold')], text=[
        '섬머솔트 킥 모션으로 발차기를 시전한다. 실드를 대량 깎는다.',
        "홀드 시 '듀얼 브레이커'를 발동하여 정신집중 후 섬머솔트 킥을 두 번 날린다.",
        '1, 2타 모두 적중 시 타겟을 넉다운시킨다.']),
    dict(key='4', name='쇼크 웨이브', cost=8, does=[(4, 'chain')], text=[
        '원거리 기술로 전방으로 X자 모양 검기를 날린다.',
        "한 번 더 발동 시 '크로스 웨이브'를 발동하여 아래에서 위로 쓸어넘기는 검기를 한 번 더 발사한다.",
        '3타가 적중된 타겟은 넉다운된다.']),
    dict(key='1', name='퍼니싱 엣지', cost=12, does=[(5, 'tap')], text=[
        '주변 360도를 회전하면서 크게 베고 상대방을 넉다운시킨다.']),
    dict(key='2', name='라이징 브레이크', cost=12, does=[(6, 'tap')], text=[
        '높이 뛰어오른 뒤 버스트 에너지를 블러드엣지에 담아 내려찍으며 충격파를 발생시킨다.',
        '균형치를 2칸 깎고 강제로 넉다운시킨다.']),
    dict(key='3', name='오버 드라이브', cost=12, does=[(7, 'tap')], buff=40, text=[
        '근접 공격력과 공격 속도가 35%p 상승한다.',
        '시전 시 빠르게 한 바퀴 돌면서 벤다. 경직을 주면서 패턴을 끊을 수 있다.']),
    dict(key='4', name='템페스트', cost=16, does=[(8, 'tap')], text=[
        '검을 역수로 쥐고 자세를 잡은 뒤 수많은 검광을 남기며 주변 일대를 초토화시킨다.',
        '체력을 회복하며, 모션 전체가 무적 판정이다.',
        '적중 시 타겟을 넉다운시킨다.']),
]
WIDE, CORNER = 976, 64                                  # the picture's width (texels), its corner that tells where a texel lies
BOX, BIG = (64, 49), (112, 88)                          # a row of small words, of names: how high, how far down their base line (texels)
SIZE = dict(caption=(25, 5), label=(24, 1), plus=(27, 0), digit=(26, 0), name=(47, 6), line=(26, .6))      # letters' height, the space put between them (units)
LIGHT = {'wall': (12, 6), 'signs': (11, 6), 'shadow': (10, 6)}      # sky, block: how the displays tell the shader what they are (the skins' room: 11 5, 12 5)
HOME, YAW = (121.5, 196.0, 14.6), 128                   # where she stands on the stage and looks
FN = 'data/rlk/function'
# the functions the show runs on the player; everything of player/** and char/motion/** they lead to is read for the scores it writes
ROOTS = ['settings/room/sk/hand', 'settings/room/sk/home', 'player/sk/fx/tick', 'player/sk/b2/air', 'char/motion/tick', 'player/sk/tick', 'player/sk/od/tick', 'player/step_move_tick']
# nobody's state: scratch, the effects' own ages; the rig's (it is taken down on leaving and stands up again in the place it returns to)
SCRATCH, RIG = ('tmp', 'skF', 'snd', 'skL'), re.compile(r'pm(?!Sheath$|ShT$)\w+|pb\w+')
ALSO = [('@s', 'cboIdle'), ('@s', 'dashCool')]          # what only goes on by itself while she is there: the basic attack's combo, the dodge's pause


def word(s, kind):
    """-> how much of every texel the letters cover (0 .. 255), 2 texels a unit"""
    (px, gap), k = SIZE[kind], 4
    font = ImageFont.truetype(str(HERE / 'talk/talk.ttf'), px * 2 * k)
    long = sum(font.getlength(c) for c in s) + gap * 2 * k * (len(s) - 1)
    high, base = BIG if kind == 'name' else BOX
    w = 2 * math.ceil(long / k / 2) + 4
    m = Image.new('L', (w * k, high * k))
    d, x = ImageDraw.Draw(m), (w * k - long) / 2
    for c in s:
        d.text((x, base * k), c, font=font, fill=255, anchor='ls')
        x += font.getlength(c) + gap * 2 * k
    a = np.asarray(m, float)
    if a[0].any() or a[-1].any():
        sys.exit(f'build_skill_room: 「{s}」 is higher than its row')
    return np.rint(a.reshape(high, k, w, k).mean((1, 3))).astype(np.uint8), long / k / 2


def words():
    """every word once: [(text, kind)], and which of them the lines of the pages are"""
    out = [(s, 'caption') for s in CAPTION] + [(s, 'label') for s in KEY] + [('+', 'plus')] + [(p['key'], 'digit') for p in PAGES[:4]] + [(p['name'], 'name') for p in PAGES]
    lines = []
    for p in PAGES:
        for k in range(3):
            lines.append(len(out) if k < len(p['text']) else -1)
            out += [(p['text'][k], 'line')] if k < len(p['text']) else []
    return out, lines


def picture():
    """-> the picture, the place of every word in it (x, y, wide, layer), the words' widths in units"""
    todo, _ = words()
    cells = [word(*w) for w in todo]
    place, shelf, y = [None] * len(todo), [], 0                              # shelf: [y, high, [how far each layer is filled]]
    for n in sorted(range(len(todo)), key=lambda n: (-cells[n][0].shape[0], -cells[n][0].shape[1])):
        h, w = cells[n][0].shape
        rows, rest = -(-w // WIDE), (w - 1) % WIDE + 1                       # a long line begins at the left edge and fills whole rows but the last
        fits = lambda i, c: all(s[1] == h and s[2][c] + (WIDE if k < rows - 1 else rest if rows > 1 else w) <= WIDE for k, s in enumerate(shelf[i:i + rows])) and i + rows <= len(shelf)
        spot = next(((i, c) for i in range(len(shelf)) for c in range(3) if fits(i, c) and (rows == 1 or not any(s[2][c] for s in shelf[i:i + rows]))), None)
        while not spot:
            shelf.append([y, h, [CORNER + 8 if y < CORNER else 0] * 3])
            y += h
            spot = (len(shelf) - rows, 0) if len(shelf) >= rows and fits(len(shelf) - rows, 0) and (rows == 1 or not any(s[2][0] for s in shelf[-rows:])) else None
        i, c = spot
        place[n] = (shelf[i][2][c], shelf[i][0], w, c)
        for k, s in enumerate(shelf[i:i + rows]):
            s[2][c] = s[2][c] + w if rows == 1 else WIDE if k < rows - 1 else rest
    high = -(-y // 64) * 64
    a = np.zeros((high, WIDE, 4), np.uint8)
    a[..., 3] = 255
    a[:CORNER, :CORNER, 1], a[:CORNER, :CORNER, 2] = np.arange(CORNER)[None], np.arange(CORNER)[:, None]
    for (x, y0, w, c), (m, _) in zip(place, cells):
        for k in range(0, w, WIDE):
            a[y0 + k // WIDE * len(m):, x:, c][:len(m), :min(w - k, WIDE)] = m[:, k:k + WIDE]
    return a, place, [w for _, w in cells]


def table(place, wide):
    """the words' table of skill_show.glsl"""
    def row(kind, name, v):
        return f'const {kind} {name}[{len(v)}] = {kind}[]({", ".join(v)});'
    _, lines = words()
    n = len(PAGES)
    return '\n'.join([row('ivec4', 'RLK_WORD', [f'ivec4({x}, {y}, {w}, {c})' for x, y, w, c in place]),
                      row('int', 'RLK_LINE', [str(x) for x in lines]),
                      row('float', 'RLK_NAME', [f'{w / 2:.1f}' for w in wide[9:9 + n]]) + '      // half the width of a name',
                      row('float', 'RLK_PRICE', [f'{p["cost"] / 4:.1f}' for p in PAGES]) + '      // sets of four squares',
                      row('float', 'RLK_KEY', [f'{w / 2 + 25:.1f}' for w in wide[2:4]]) + '      // half the width of the first key',
                      f'const vec2 RLK_BOX = vec2({BOX[0]}.0, {BOX[1]}.0), RLK_BIG = vec2({BIG[0]}.0, {BIG[1]}.0);', f'const int RLK_WIDE = {WIDE};'])


def models(size):
    """the sheet: one square block that faces the room's eye, its picture's corner on it; the ground: one block, flat"""
    u, v = (lambda t, n=size[1]: round(16 * t / n, 5)), (lambda t, n=size[0]: round(16 * t / n, 5))
    face = {'uv': [u(4), v(4), u(CORNER - 4), v(CORNER - 4)], 'texture': '#0', 'tintindex': 0}
    sheet = {'ambientocclusion': False, 'textures': {'0': 'rlk:item/skill/signs', 'particle': 'rlk:item/skill/signs'}, 'elements': [
        {'from': [0, 0, 8], 'to': [16, 16, 8], 'shade': False, 'faces': {'north': face, 'south': face}}]}
    flat = {'uv': [0, 0, 16, 16], 'texture': '#0', 'tintindex': 0}
    ground = {'ambientocclusion': False, 'textures': {'0': 'rlk:item/skin/room', 'particle': 'rlk:item/skin/room'}, 'elements': [
        {'from': [0, 8, 0], 'to': [16, 8, 16], 'shade': False, 'faces': {'up': flat, 'down': flat}}]}
    out = {}
    for name, m in (('signs', sheet), ('shadow', ground)):
        out[f'assets/rlk/models/item/skill/{name}.json'] = m
        out[f'assets/rlk/items/skill/{name}.json'] = {'model': {'type': 'minecraft:model', 'model': f'rlk:item/skill/{name}', 'tints': [{'type': 'minecraft:custom_model_data', 'index': 0, 'default': 0}]}}
    return out


def act():
    out = ['# 지금 쪽(#wkP tmp)의 이번 차례(#wkA tmp)에 할 스킬 (생성: tools/build_skill_room.py 의 PAGES; settings/room/sk/fire)']
    out += [f'scoreboard players set {k} 0' for k in ('#wkF tmp', '#wkH tmp', '#wkB tmp')] + ['scoreboard players set #wkN tmp 1']
    for n, p in enumerate(PAGES, 1):
        page = f'execute if score #wkP tmp matches {n}'
        if len(p['does']) > 1:
            out.append(f'{page} run scoreboard players set #wkN tmp {len(p["does"])}')
        for k, (skill, how) in enumerate(p['does']):
            on = page + (f' if score #wkA tmp matches {k}' if len(p['does']) > 1 else '')
            out.append(f'{on} run scoreboard players set #id sk {skill}')
            if how != 'tap':
                out.append(f'{on} run scoreboard players set {dict(chain="#wkF", hold="#wkH")[how]} tmp 1')
        if p.get('buff'):
            out.append(f'{page} run scoreboard players set #wkB tmp {p["buff"]}')
    return '\n'.join(out) + '\n'


def written(dp):
    """[(holder, objective)] that the show may change on the player"""
    f, seen, todo, out = dp / FN, set(), list(ROOTS), {}
    while todo:
        n = todo.pop()
        if n in seen or not n.startswith(('player/', 'char/motion/', 'settings/room/sk/')) or n.startswith('settings/room/sk/g/'):
            continue
        p = f / f'{n}.mcfunction'
        if not p.is_file():
            if n in ROOTS:
                sys.exit(f'build_skill_room: rlk:{n} is gone')
            continue
        seen.add(n)
        for l in p.read_text(encoding='utf-8').split('\n'):
            if l[:1] == '#':
                continue
            for m in re.findall(r'function rlk:([a-z0-9_/.$()]+)', l):
                if '$' in m:                                                 # a macro's name: all that begin like it
                    head = m.split('$')[0]
                    todo += [str(q.relative_to(f))[:-len('.mcfunction')] for q in f.glob(head + '*.mcfunction')]
                else:
                    todo.append(m)
            for h, o in re.findall(r'scoreboard players (?:set|add|remove|operation|reset|enable) (\S+) (\w+)', l) + re.findall(r'store (?:result|success) score (\S+) (\w+)', l):
                if o not in SCRATCH and not (h == '@s' and RIG.fullmatch(o)) and h[0] in '@#' and not h.startswith('@e'):
                    out[h, o] = 1
    return sorted([*out, *ALSO], key=lambda x: (x[0] != '@s', x[1], x[0])), len(seen)


def keep_back(dp):
    pairs, n = written(dp)
    name = lambda h, o: f'{h if h != "@s" else "#@"}.{o}'
    head = f'(생성: tools/build_skill_room.py 가 보여 주기의 함수 {n}개를 읽어 찾는다)'
    keep = [f'# 스킬 설명에 있는 동안 바뀔 수 있는 플레이어의 점수를 모두 적어 둔다 (@s = 플레이어; settings/room/sk/on) {head}', 'scoreboard players reset * rlkKeep']
    back = [f'# 적어 둔 점수를 되돌린다 (@s = 플레이어; settings/room/sk/off). 없던 점수는 다시 없앤다 {head}']
    for h, o in pairs:
        k = name(h, o)
        keep.append(f'execute if score {h} {o} matches -2147483648.. run scoreboard players operation {k} rlkKeep = {h} {o}')
        back += [f'execute if score {k} rlkKeep matches -2147483648.. run scoreboard players operation {h} {o} = {k} rlkKeep',
                 f'execute unless score {k} rlkKeep matches -2147483648.. run scoreboard players reset {h} {o}']
    return '\n'.join(keep) + '\n', '\n'.join(back) + '\n', len(pairs)


def check_pack(dp, wide):
    """the numbers the hand-written commands and the shaders' sources share"""
    f, bad = dp / FN, []
    on, home, seat, draw, zone, card, rest, dth, skin_draw = ((f / f'{n}.mcfunction').read_text(encoding='utf-8') for n in (
        *('settings/room/sk/' + x for x in ('on', 'home', 'seat', 'draw', 'zone', 'card', 'rest')), 'player/death/ui_draw', 'settings/room/ui_draw'))
    def want(text, s, what):
        if s not in text:
            bad.append(f'{what}: 「{s.strip()}」 is not there')
    def glsl(pattern, what, src=SHOW):
        m = re.search(pattern, src)
        if not m:
            sys.exit(f'build_skill_room: the shader no longer says {what}')
        return [float(x) for x in m.groups()]
    num = skins.num
    # the stage and the lens
    p = glsl(r'RLK_HOME = vec3\(([-\d.]+), ([-\d.]+), ([-\d.]+)\)', 'where she stands')
    if any(abs(a - (h - e)) > 1e-4 for a, h, e in zip(p, HOME, fade.EYE)):
        bad.append(f'RLK_HOME {p} is not {HOME} from the room\'s eye {fade.EYE}')
    fx, fz = glsl(r'RLK_FRONT = vec2\(([-\d.]+), ([-\d.]+)\)', 'where she looks')
    if abs(fx + math.sin(math.radians(YAW))) > 1e-5 or abs(fz - math.cos(math.radians(YAW))) > 1e-5:
        bad.append(f'RLK_FRONT {fx} {fz} is not the yaw {YAW}')
    want(home, f'tp @s {HOME[0]} {HOME[1]} {HOME[2]} {YAW} 0', 'the middle of the stage')
    want(draw, f'summon minecraft:item_display {HOME[0]} {HOME[1]} {HOME[2]} {{Tags:["rlk_wd","rlk_wd_sh"]', 'the shadow\'s place')
    fills = lambda text: [[int(x) for x in m] for m in re.findall(r'run fill (\d+) (\d+) (\d+) (\d+) (\d+) (\d+) minecraft:', text)]
    dug, gone = fills(on), fills((f / 'settings/room/sk/off.mcfunction').read_text(encoding='utf-8'))
    if len(dug) != 2 or gone != dug[:1] or dug[1][1] != HOME[1] or not all(dug[1][i] < h < dug[1][i + 3] + 1 for i, h in ((0, HOME[0]), (2, HOME[2]))):
        bad.append(f'the stage: on digs {dug}, off takes away {gone}, she stands at {HOME}')
    down, = glsl(r'RLK_DOWN = ([\d.]+)', 'the look down')
    want(card, f'Rotation:[180f,-{num(math.degrees(down))}f]', 'the look of the cards')
    turn = math.radians(YAW) / 2
    want(card, f'Rotation:[{YAW + 180}f,0f],transformation:{{left_rotation:[0f,{num(math.sin(turn), 6)}f,0f,{num(math.cos(turn), 6)}f]}}', 'the cards that ride on her')
    # what the camera's place tells
    want(seat, f'scoreboard players set #wkWy tmp {round(HOME[0] * 1000)}\n', 'the way she has gone (x)')
    want(seat, f'scoreboard players set #wkN2 tmp {round(HOME[2] * 1000)}\n', 'the way she has gone (z)')
    want(seat, f'scoreboard players set #wkM tmp {round(-fx * 1000)}\n', 'the way she has gone (x)')
    want(seat, f'scoreboard players set #wkM tmp {round(-fz * 1000)}\n', 'the way she has gone (z)')
    want(seat, f'scoreboard players remove #wkUp tmp {round(HOME[1] * 1000)}\n', 'how high she is')
    red, base = glsl(r'camera\.z > 0\.24 \? ([\d.]+) : ([\d.]+)\)', 'the place of the two kinds')
    way, = glsl(r'\) / ([\d.]+), 0\.0, 3\.4\);', 'the way\'s share')
    rise, = glsl(r'clamp\(-camera\.y / ([\d.]+),', 'the rise\'s share')
    veil, = glsl(r'RLK_VEIL = ([\d.]+)', 'the veil\'s share')
    k = 100000
    want(seat, f'scoreboard players add #wkM tmp {round((fade.EYE[2] + base) * k)}\n', 'the seat of 베타')
    want(seat, f'scoreboard players add #wkM tmp {round((red - base) * k)}\n', 'the seat of 버스트')
    want(seat, f'scoreboard players set #wkM tmp {round(way * k / 1000)}\nscoreboard players operation #wkM tmp *= #wkWy tmp\n', 'the share of the way')
    want(seat, f'scoreboard players set #wkM tmp {round(rise * k / 1000)}\nscoreboard players operation #wkUp tmp *= #wkM tmp\n', 'the share of the rise')
    want(seat, f'scoreboard players set #wkM tmp {round((fade.EYE[0] + veil) * k)}\n', 'the seat behind the veil')
    want(seat, f'scoreboard players set #wkM tmp {round(fade.EYE[0] * k)}\n', 'the seat')
    # the displays
    vsh = (HERE / 'scarlet_item.vsh').read_text(encoding='utf-8')
    for n, (sky, block) in LIGHT.items():
        want(draw, f'brightness:{{sky:{sky},block:{block}}}', f'the light that tells the {n}')
        want(vsh, f'UV2 == ivec2({block * 16}, {sky * 16})', f'the light of the {n} in tools/scarlet_item.vsh')
    want(draw, 'scale:[%sf,%sf,%sf]' % fade.ROOM_SIZE, 'the size of the lining (tools/build_fade.py)')
    line = lambda t: next((x for x in t.split('\n') if 'tag=' not in x and '"rlk_ptr"]' in x), '')
    if line(draw).split('summon ')[-1] != line(dth).split('summon ')[-1]:
        bad.append('the pointer\'s display is not the one of player/death/ui_draw')
    # what can be clicked: the pointer's hundredths of a degree -> units
    unit = lambda v: float(v) / 100 * fade.PTR_PER_DEG / fade.UNIT
    ax, ay = glsl(r'abs\(p\.x\) - ([\d.]+), p\.y - ([\d.]+)\);', 'the arrows')
    m = re.search(r'#ptY tmp matches (-?\d+)\.\.(-?\d+) if score #ptX tmp matches (\d+)\.\. run', zone)
    y0, y1, x0 = map(unit, m.groups()) if m else (0, 0, 0)
    if not (x0 < ax - 30 and y0 < -ay - 70 and y1 > -ay + 70 and f'matches ..-{m.group(3)} run' in zone):
        bad.append(f'the arrows at {ax} {ay} are outside of zone\'s {x0:.1f} .. / {y0:.1f} .. {y1:.1f}')
    gap, dy = glsl(r'p\.x - ([\d.]+) \* sign\(p\.x\), p\.y - ([\d.]+)\);', 'the diamonds')
    step, = glsl(r'floor\(q\.x / ([\d.]+)\)\) \+ 4', 'the diamonds\' step')
    marks = re.findall(r'#ptY tmp matches (-?\d+)\.\.(-?\d+) if score #ptX tmp matches (-?\d+)\.\.(-?\d+) run scoreboard players set #wdHz tmp (\d+)', zone)
    if [int(x[4]) for x in marks] != list(range(11, 19)):
        bad.append('zone does not know eight diamonds')
    for y0, y1, x0, x1, n in marks:
        i = int(n) - 11
        cx = (i - 3.5) * step + (gap if i > 3 else -gap)
        if not (abs(unit(x0) - cx + step / 2) < .3 and abs(unit(x1) - cx - step / 2) < .3 and unit(y0) < -dy - 18 and unit(y1) > -dy + 18):
            bad.append(f'diamond {i + 1} at {cx} {dy}: zone has {unit(x0):.1f} .. {unit(x1):.1f} / {unit(y0):.1f} .. {unit(y1):.1f}')
    cross = r'#ptY tmp matches \.\.(-?\d+) if score #ptX tmp matches (\d+)\.\. run'
    if re.search(cross, zone).groups() != re.search(cross, (f / 'settings/room/zone.mcfunction').read_text(encoding='utf-8')).groups():
        bad.append('the cross is not where the skins\' room has it')
    side = r'\(min\(ScreenSize\.x / ScreenSize\.y, 1\.75\) - ([\d.]+)\) \* 540\.0, p\.y - ([\d.]+)\)\);'
    if glsl(side, 'the cross') != glsl(side, 'the cross', skins.STUDIO):
        bad.append('the cross is not drawn where the skins\' room draws it')
    # the table
    if len(PAGES) != 8 or [p['key'] for p in PAGES] != list('12341234'):
        bad.append('the shader draws eight pages, four and four, with the keys 1 .. 4')
    for p in PAGES:
        if not 1 <= len(p['text']) <= 3 or p['cost'] % 4 or any(how == 'hold' and s != 3 for s, how in p['does']):
            bad.append(f'{p["name"]}: up to three lines, whole sets of squares; only 실드 브레이커 can be held')
    for (s, kind), w in zip(words()[0], wide):
        if w > dict(line=1070, name=420).get(kind, 160):
            bad.append(f'「{s}」 is {w:.0f} units wide: too much')
    if bad:
        sys.exit('build_skill_room: the hand-written commands, the shaders and this file do not agree:\n  ' + '\n  '.join(bad))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', type=Path, default=HERE.parent)
    ap.add_argument('--resourcepack', type=Path)
    a = ap.parse_args()
    rp, g, out = a.resourcepack, a.datapack / FN / 'settings/room/sk/g', {}
    if not g.parent.is_dir() or (rp and not (rp / 'assets').is_dir()):
        sys.exit(f'not the datapack / not an unpacked resource pack: {a.datapack} / {rp}')
    pic, place, wide = picture()
    check_pack(a.datapack, wide)
    if rp:
        out = {rp / 'assets/rlk/textures/item/skill/signs.png': skins.png(pic), rp / 'assets/rlk/shaders/include/show.glsl': SHOW.replace('//WORDS//', table(place, wide)).encode(),
               rp / 'assets/rlk/shaders/include/show_ink.glsl': INK.encode()}
        for f, m in models(pic.shape).items():
            out[rp / f] = (json.dumps(m, separators=(',', ':')) + '\n').encode()
    keep, back, n = keep_back(a.datapack)
    out |= {g / 'act.mcfunction': act().encode(), g / 'keep.mcfunction': keep.encode(), g / 'back.mcfunction': back.encode()}
    for f, data in out.items():
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_bytes(data)
    print(f'build_skill_room: {len(PAGES)} pages, {len(place)} words in a picture of {pic.shape[1]} x {pic.shape[0]}, the longest line {max(wide):.0f} units; {n} scores are kept; {len(out)} files')


if __name__ == '__main__':
    main()
