#!/usr/bin/env python3
"""The boss bar at the top of the screen, drawn like the player's corner HUD (사용자 12-25: 「보스 체력바랑 플레이어 체력바 디자인 좀 맞춰봐. 숫자
표기는 없어도됨」, 「보스 체력바 위에 보스 이름 있어야할듯」): over it, in the middle, the boss's name between two marks of four squares, as in the game
this fight comes from; the HP is three rows of small white squares, dim where it is gone, red for a moment where it has just been lost; under
it the gauge (홍련's 궁극기 게이지: five groups of violet squares); under that the balance row, which tools/build_balance.py makes with the
same squares and marks. No numbers.

    python3 tools/build_bossbar.py [--datapack <pack root>] [--resourcepack <unpacked resource pack>]

Resource pack (--resourcepack): font rlk:bossbar (assets/rlk/font/bossbar.json, textures/font/bossbar/*.png) and the vanilla white
boss bar, transparent: the bars of the game are kept only for their text. The glyphs carry the mark of the player's HUD (red byte 248,
tools/build_player_hud.py: brightness and colour from its PALETTE, soft edges, in its place), so both are drawn by one rule.

How the line lies: the client centres a bar's text by its width and draws the second bar's (rlk:mboss_state) at 22 GUI px, so a glyph
whose top is to be T px under the screen's upper edge has the ascent LINE - T. Every part of the line ends where it began; the last one
moves on by BAR, the width the client centres. The balance row comes after it, goes back by BAR and ends where it began.
  name    `name` of the boss in tools/mboss_registry.json (none = nothing over the bar): a picture of NAME_W x NAME_H px, a long name in two or more of
          them side by side, the letters of the subtitles (tools/talk/talk.ttf; needs Pillow)
  HP      a square of SQ px every PITCH px, ROWS high, COLS wide; a column fills from below, the columns from the left (as the player's)
  gauge   SEGS groups of SEG_COLS columns, one column free between them, two rows
  drums   the same place and squares as a shield of five drums (라이덴's second phase): it empties square by square from the LEFT, a column from its
          upper square, and the HP, which stands still behind it, is grey. From the left because the ring behind her turns that way: as the player
          sees it the torn rims hang to the left of the drum in play and the whole ones to its right, so the row is that ring laid flat and the
          leftmost cell with squares is the drum at the top
Whole columns come as pieces of 16, 8, 4, 2 and 1 columns: a piece of w columns is 3 w - 1 px wide and its advance is 3 w, so the pieces
follow each other without a gap.

Datapack: data/rlk/function/bossui/**. A boss calls every tick, as itself, with
  #buHp #buMax bu               its HP (squares are rounded up: a boss that lives has one)
  #buSub #buSubMax #buSubCol bu the gauge (#buSubCol 0 = none, 1 = the gauge, 2 = the drums and the HP grey; #buSub = what is left of all of it)
  function rlk:bossui/draw
and shows storage rlk:bu line: bossbar set <id> name {nbt:"line[]",storage:"rlk:bu",interpret:true,separator:""}
The line is one component whose parts are PARTS; only the part that changed is written (#hN #hT #hS bu = what was drawn last, #hW bu = whose name:
#mbId mb, the number of the boss). The red
squares are kept on the boss (buTrail = their end, buLast, buT), so a new boss starts without them.
"""
import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import numpy as np  # noqa: E402
from build_player_hud import HP_ROWS as ROWS, SQ, TEX, Cell, blank, mark, png, snbt, write  # noqa: E402

LINE = 29                                   # GUI px from the screen's upper edge to the baseline of the second boss bar's text
PITCH = SQ + 1
COLS = 69
N = COLS * ROWS                             # the squares of the HP
BAR = COLS * PITCH - 1                      # px
GAP = 3                                     # between the rows of the cluster
SEGS, SEG_COLS, SUB_ROWS = 5, 13, 2
assert SEGS * SEG_COLS + SEGS - 1 == COLS
SUB_N = SEGS * SEG_COLS
HP_H, SUB_H = ROWS * PITCH - 1, SUB_ROWS * PITCH - 1
TOP = {'hp': 17, 'name': 2}                 # the rows' upper edges under the screen's upper edge
TOP['sub'] = TOP['hp'] + HP_H + GAP
TOP['bal'] = TOP['sub'] + SUB_H + GAP       # the balance row (tools/build_balance.py)
PLATE = (254, 62, 25, 13, .5)               # the soft dark ground: width, height, px above the HP's row, px of its soft edge above and below, darkness; even behind the whole cluster
NAME_W, NAME_H = 64, 13                     # one piece of the name: a picture is at most 256 texels wide, a longer name is cut (name_pieces)
NAME_SIZE, NAME_TRACK, NAME_GAP = 10.5, 2.5, 7      # the letters' size, the room between them, from the letters to the marks (px)
HOLD, STEP = 12, 3                          # what has been lost stays red for HOLD ticks, then goes by STEP squares a tick (player/hud/tick)
DIM, DIM_SUB = 62, 92                       # the brightness of an empty square of the HP and of a gauge (as in the player's HUD)
STILL = 0xAA                                # that of the HP while it stands still: the light grey of the settings' second line (settings/lv: #AAABAD)
DRUM_N = SUB_N * SUB_ROWS                   # the squares of the drums
PIECES = (16, 8, 4, 2, 1)
SPACES = (256, 128, 64, 32, 16, 8, 4, 2, 1)
BASE = 0xE400
FONT = 'rlk:bossbar'
PARTS = ('plate', 'name', 'hp_e', 'hp_t', 'hp_f', 'sub_e', 'sub_f', 'width')

G, CPS, SP = {}, {}, {}                     # glyph: (cell w, h, top, alpha), its character; the characters that only move


def glyph(name, w, h, top, alpha):
    """a cell of w x h px whose top is `top` px under the screen's upper edge (4 texels a px, the plate one)"""
    a = np.clip(np.rint(np.asarray(alpha) * 255), 0, 255).astype(np.uint8)
    k = a.shape[1] // w
    assert a.shape == (h * k, w * k) and w * k <= 256, (name, a.shape)
    pad = max(0, LINE - top - h)            # the client refuses a font whose glyph has an ascent above its height: empty rows below
    if pad:
        a, h = np.vstack([a, np.zeros((pad * k, w * k), np.uint8)]), h + pad
    if a[:, -1].max() == 0:                 # the advance is the last column that is not empty + 1
        a[0, -1] = 1
    G[name] = (w, h, top, a)
    CPS[name] = chr(BASE + len(CPS))


def names():
    """number of the boss -> (its id, the name over its bar)"""
    return {b['n']: (b['id'], b['name']) for b in json.loads((ROOT / 'tools/mboss_registry.json').read_text(encoding='utf-8'))['boss'] if b.get('name')}


def name_pieces(text):
    """how many pictures side by side the name needs (counted by letters, so that the datapack's side needs no font)"""
    return -(-round(len(text) * (NAME_SIZE + NAME_TRACK) + 2 * NAME_GAP + 4 * PITCH) // NAME_W)


def name_alpha(text, ss=8):
    """the name in the middle of its pieces, a mark of 2 x 2 squares on both sides; the squares lie on whole px, as those of the bar"""
    wide = NAME_W * name_pieces(text)
    c = Cell(wide, NAME_H)
    try:
        from PIL import Image, ImageDraw, ImageFont
    except ImportError:                     # the datapack needs only the size of the cell; resourcepack() asks for the picture
        return np.zeros((NAME_H * TEX, wide * TEX))
    k = TEX * ss
    f, x, im = ImageFont.truetype(str(ROOT / 'tools/talk/talk.ttf'), NAME_SIZE * k), 0, Image.new('L', (wide * k * 2, NAME_H * k * 2))
    for ch in text:
        ImageDraw.Draw(im).text((x, 0), ch, font=f, fill=255)
        x += f.getlength(ch) + NAME_TRACK * k
    im = im.crop(im.getbbox())
    half = (im.width / k + 2 * NAME_GAP) / 2 + 2 * PITCH - 1
    assert half * 2 <= wide and im.height <= NAME_H * k, (text, im.size)
    out = Image.new('L', (wide * k, NAME_H * k))
    out.paste(im, ((out.width - im.width) // 2, (out.height - im.height) // 2))
    a = np.asarray(out, dtype=float).reshape(NAME_H * TEX, ss, wide * TEX, ss).mean((1, 3)) / 255
    lo, y0 = round(wide / 2 - half), (NAME_H - 2 * PITCH + 1) // 2
    for x0 in (lo, wide - lo - 2 * PITCH + 1):
        dx, dy = c.x - x0, c.y - y0
        a = np.maximum(a, c.alpha((dx >= 0) & (dx < 2 * PITCH) & (dx % PITCH < SQ) & (dy >= 0) & (dy < 2 * PITCH) & (dy % PITCH < SQ)))
    return a


def name(who):
    ps = [ch for k, ch in CPS.items() if k == f'name_{who}' or k.startswith(f'name_{who}_')]
    x = (BAR - len(ps) * NAME_W) // 2       # (every piece moves on by its width + 1)
    return move(x) + move(-1).join(ps) + move(-x - len(ps) * NAME_W - 1)


def glyphs():
    for kind, rows, top in (('hp', ROWS, TOP['hp']), ('sub', SUB_ROWS, TOP['sub'])):
        h = rows * PITCH - 1
        for w in PIECES:
            if w > (COLS if kind == 'hp' else SEG_COLS):
                continue
            c = Cell(w * PITCH - 1, h)
            glyph(f'{kind}_{w}', c.w, h, top, c.alpha((c.x % PITCH < SQ) & (c.y % PITCH < SQ)))
    for k in range(1, ROWS):                # a column of the HP with its lowest k squares
        c = Cell(SQ, HP_H)
        glyph(f'part_{k}', SQ, HP_H, TOP['hp'], c.alpha((c.y % PITCH < SQ) & (c.y >= (ROWS - k) * PITCH)))
    w, h, up, fade, dark = PLATE
    ys, xs = np.mgrid[0:h, 0:w]
    soft = lambda t, edge: (lambda u: u * u * (3 - 2 * u))(np.clip(np.minimum(t, 1 - t) / edge, 0, 1))
    glyph('plate', w, h, TOP['hp'] - up, soft((xs + .5) / w, (w - BAR) / 2 / w) * soft((ys + .5) / h, fade / h) * dark)
    for sign in (1, -1):
        for w in SPACES:
            SP[sign * w] = chr(BASE + 0x20 + len(SP))
    for who, text in names().values():      # (after the moves: the characters of the 12-25c pack keep their places)
        for i, a in enumerate(np.split(name_alpha(text), name_pieces(text), 1)):
            k = f'name_{who}' + (f'_{i}' if i else '')
            glyph(k, NAME_W, NAME_H, TOP['name'], a)
            CPS[k] = chr(BASE + 0x40 + sum(q.startswith('name_') for q in CPS) - 1)
    c = Cell(SQ, SUB_H)                     # a column of the drums with its lower square only
    glyph('drum_part', SQ, SUB_H, TOP['sub'], c.alpha((c.y % PITCH < SQ) & (c.y >= PITCH)))
    CPS['drum_part'] = chr(BASE + 0x60)


def move(n):
    out = ''
    for w in SPACES:
        while abs(n) >= w:
            out += SP[w if n > 0 else -w]
            n -= w if n > 0 else -w
    return out


def columns(kind, n):
    """n whole columns from where the line is; the line ends n * PITCH px further on"""
    out = ''
    for w in PIECES:
        while n >= w and f'{kind}_{w}' in G:
            out += CPS[f'{kind}_{w}']
            n -= w
    return out


def hp(n):
    c, r = divmod(n, ROWS)
    return columns('hp', c) + (CPS[f'part_{r}'] if r else '') + move(-PITCH * (c + (r > 0)))


def sub(n):
    out, x = '', 0
    for g in range(SEGS):
        k = min(SEG_COLS, n - g * SEG_COLS)
        if k <= 0:
            break
        at = PITCH * g * (SEG_COLS + 1)
        out += move(at - x) + columns('sub', k)
        x = at + PITCH * k
    return out + move(-x)


def drums(n):
    """the last n squares of the drums: the right end of the row stays, the left one is eaten away"""
    out, x, (c, r) = '', 0, divmod(n, SUB_ROWS)
    for g in range(SEGS):
        end = (g + 1) * SEG_COLS            # the columns up to the end of this drum
        k = min(SEG_COLS, c - (SUB_N - end))
        half = r and 0 <= k < SEG_COLS      # its first column is the one that is being eaten
        if k <= 0 and not half:
            continue
        at = PITCH * (end + g - max(k, 0) - half)
        out += move(at - x) + (CPS['drum_part'] if half else '') + columns('sub', k)
        x = PITCH * (end + g)
    return out + move(-x)


def strings():
    """storage rlk:bu def (the HP by number of squares; the gauge by number of columns, behind it the drums by number of squares) and the line before anything
    is drawn"""
    x = (BAR - PLATE[0]) // 2
    text = {'plate': move(x) + CPS['plate'] + move(-x - PLATE[0] - 1), 'hp_e': hp(N), 'width': move(BAR)}
    col = {'plate': mark('c', 0), 'name': mark('c', 255), 'hp_e': mark('c', DIM), 'hp_t': mark('c', 255, 'trail'), 'hp_f': mark('c', 255), 'sub_e': mark('c', DIM_SUB),
           'sub_f': mark('c', 255, 'violet'), 'width': mark('c', 255)}
    line = [{'text': '', 'font': FONT, 'shadow_color': 0, 'extra': [{'text': text.get(p, ''), 'color': col[p]} for p in PARTS]}]
    return {'hp': [hp(n) for n in range(N + 1)], 'sub': [sub(n) for n in range(SUB_N + 1)] + [drums(n) for n in range(DRUM_N + 1)]}, line


def functions(d, line):
    part = lambda p, key='text': f'storage rlk:bu line[0].extra[{PARTS.index(p)}].{key}'
    up = lambda dst, val, top, n: [f'scoreboard players operation {dst} bu = {val} bu', f'scoreboard players operation {dst} bu *= #{n} bu',
                                   f'scoreboard players operation {dst} bu += {top} bu', f'scoreboard players remove {dst} bu 1',
                                   f'scoreboard players operation {dst} bu /= {top} bu',
                                   f'execute if score {dst} bu matches {n + 1}.. run scoreboard players set {dst} bu {n}']
    f = {}
    f['init'] = [
        '# load 가 부른다: 점수판, 막대의 글자열(rlk:bu def: 번호 = 네모 수 · 게이지의 줄 수, 그 뒤에 북의 네모 수)과 한 줄(rlk:bu line: ' + ' '.join(f'{i} {p}' for i, p in enumerate(PARTS)) + ')',
        *[f'scoreboard objectives add {o} dummy' for o in ('bu', 'buTrail', 'buLast', 'buT')],
        f'scoreboard players set #{N} bu {N}', f'scoreboard players set #{SUB_N} bu {SUB_N}', f'scoreboard players set #{DRUM_N} bu {DRUM_N}',
        '# 예전 판(12-25b 까지)의 점수는 체력이었다: 지금은 네모 수',
        'scoreboard players reset * buTrail', 'scoreboard players reset * buLast',
        '# 마지막에 그린 값을 비운다: 다음 draw 가 모두 다시 그린다',
        *[f'scoreboard players set {o} bu -2' for o in ('#hN', '#hT', '#hS', '#hW')],
        'data modify storage rlk:bu def set value ' + snbt(d),
        'data modify storage rlk:bu line set value ' + snbt(line)]
    f['draw'] = [
        '# (@s = 보스, 매 틱) #buHp #buMax = 체력, #buSub #buSubMax #buSubCol = 그 아래의 게이지(#buSubCol 0 = 없음, 2 = 북 다섯: 체력은 잿빛): 저장소 rlk:bu line 에서 바뀐 곳만 다시 쓴다.',
        '# 모양은 플레이어의 HUD 와 같다(player/hud/tick): 흰 네모, 잃은 만큼은 잠깐 붉게 남는다. 숫자는 없고, 위에 보스의 이름이 있다(사용자 12-25)',
        'execute unless score #hW bu = #mbId mb run function rlk:bossui/name',
        'execute if score #buMax bu matches ..0 run scoreboard players set #buMax bu 1',
        'execute if score #buHp bu matches ..-1 run scoreboard players set #buHp bu 0',
        f'# #n = 네모 수(0 .. {N}): 올림이라 살아 있으면 하나는 남는다', *up('#n', '#buHp', '#buMax', N),
        'function rlk:bossui/trail',
        'execute unless score #n bu = #hN bu run function rlk:bossui/hp',
        'execute unless score #t bu = #hT bu run function rlk:bossui/lost',
        f'# 게이지: #s = 줄 수(0 .. {SUB_N}), {SUB_N + 1} 부터는 북의 네모 수(+ {SUB_N + 1}), -1 = 없음',
        'scoreboard players set #s bu -1',
        'execute if score #buSubCol bu matches 1.. if score #buSubMax bu matches 1.. run function rlk:bossui/sub_n',
        'execute unless score #s bu = #hS bu run function rlk:bossui/sub']
    f['name'] = [
        '# 보스가 바뀜(#mbId mb = 등록부의 번호): 막대 위의 이름. 이름이 없는 보스는 빈 글',
        'scoreboard players operation #hW bu = #mbId mb',
        f'data modify {part("name")} set value ""',
        *[f'execute if score #mbId mb matches {n} run data modify {part("name")} set value ' + snbt(name(who)) for n, (who, _) in names().items()]]
    f['trail'] = [
        f'# (@s = 보스) 잃은 체력의 끝(@s buTrail, 네모 수): 맞은 뒤 {HOLD}틱 동안 그대로 있다가 틱마다 {STEP}개씩 줄어든다(플레이어의 HUD 와 같다). #t = 지금의 끝',
        'execute unless score @s buTrail matches 0.. run scoreboard players operation @s buTrail = #n bu',
        'execute unless score @s buLast matches 0.. run scoreboard players operation @s buLast = #n bu',
        f'execute if score #n bu < @s buLast run scoreboard players set @s buT {HOLD}',
        'scoreboard players operation @s buLast = #n bu',
        'execute if score @s buT matches 1.. run scoreboard players remove @s buT 1',
        f'execute unless score @s buT matches 1.. if score @s buTrail > #n bu run scoreboard players remove @s buTrail {STEP}',
        'execute if score @s buTrail < #n bu run scoreboard players operation @s buTrail = #n bu',
        'scoreboard players operation #t bu = @s buTrail']
    f['hp'] = [
        '# 체력의 네모 수(#n)가 바뀜. 붉은 네모도 이 틱에 다시: 그 끝(#t)이 그대로여도 이제 흰 네모 밖으로 나온다',
        'scoreboard players operation #hN bu = #n bu', 'scoreboard players set #hT bu -2',
        'execute store result storage rlk:bu a.n int 1 run scoreboard players get #n bu',
        'function rlk:bossui/hp_set with storage rlk:bu a']
    f['hp_set'] = [f'$data modify {part("hp_f")} set from storage rlk:bu def.hp[$(n)]']
    f['lost'] = [
        '# 붉은 네모의 끝(#t)이 바뀜. 흰 네모 아래에 깔려 있으므로 흰 것보다 많을 때만 있다',
        'scoreboard players operation #hT bu = #t bu',
        f'execute if score #t bu <= #n bu run return run data modify {part("hp_t")} set value ""',
        'execute store result storage rlk:bu a.n int 1 run scoreboard players get #t bu',
        'function rlk:bossui/lost_set with storage rlk:bu a']
    f['lost_set'] = [f'$data modify {part("hp_t")} set from storage rlk:bu def.hp[$(n)]']
    f['sub_n'] = ['# 게이지의 줄 수: #buSub / #buSubMax 의 올림', 'execute if score #buSub bu matches ..-1 run scoreboard players set #buSub bu 0',
                  'execute if score #buSubCol bu matches 2 run return run function rlk:bossui/drum_n', *up('#s', '#buSub', '#buSubMax', SUB_N)]
    f['drum_n'] = [f'# 북 다섯에 남은 네모 수(0 .. {DRUM_N}, 올림: 다 찢어지기 전에는 하나가 남는다) + {SUB_N + 1}(글자열의 표에서 게이지 뒤)',
                   *up('#s', '#buSub', '#buSubMax', DRUM_N), f'scoreboard players add #s bu {SUB_N + 1}']
    f['sub'] = [
        '# 게이지가 바뀜(#s, -1 = 없음). 북이 걸려 있는 동안에는 체력이 멎어 있으므로 그 네모가 잿빛이다', 'scoreboard players operation #hS bu = #s bu',
        f'execute if score #s bu matches ..{SUB_N} run data modify {part("hp_f", "color")} set value "{mark("c", 255)}"',
        f'execute if score #s bu matches {SUB_N + 1}.. run data modify {part("hp_f", "color")} set value "{mark("c", STILL)}"',
        f'execute if score #s bu matches -1 run data modify {part("sub_e")} set value ""',
        f'execute if score #s bu matches -1 run return run data modify {part("sub_f")} set value ""',
        f'data modify {part("sub_e")} set from storage rlk:bu def.sub[{SUB_N}]',
        'execute store result storage rlk:bu a.n int 1 run scoreboard players get #s bu',
        'function rlk:bossui/sub_set with storage rlk:bu a']
    f['sub_set'] = [f'$data modify {part("sub_f")} set from storage rlk:bu def.sub[$(n)]']
    return f


def sweep(folder, keep, pattern):
    """files of an earlier version that are not made any more"""
    gone = [p for p in folder.glob(pattern) if p.name not in keep] if folder.is_dir() else []
    for p in gone:
        p.unlink()
    return len(gone)


def resourcepack(rp):
    n = 0
    if any(G[f'name_{who}'][3].max() < 2 for who, _ in names().values()):
        sys.exit('the pictures of the names need Pillow')
    providers = [{'type': 'space', 'advances': {ch: w for w, ch in SP.items()}}]
    for name, (w, h, top, a) in G.items():
        n += write(rp / f'assets/rlk/textures/font/bossbar/{name}.png', png(a))
        providers.append({'type': 'bitmap', 'file': f'rlk:font/bossbar/{name}.png', 'ascent': LINE - top, 'height': h, 'chars': [CPS[name]]})
    n += sweep(rp / 'assets/rlk/textures/font/bossbar', {f'{k}.png' for k in G}, '*.png')
    n += write(rp / 'assets/rlk/font/bossbar.json', json.dumps({'providers': providers}, ensure_ascii=True, indent=1) + '\n')
    for name in ('white_background', 'white_progress'):
        n += write(rp / f'assets/minecraft/textures/gui/sprites/boss_bar/{name}.png', blank(182, 5))
    return n


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', default=str(ROOT))
    ap.add_argument('--resourcepack')
    a = ap.parse_args()
    glyphs()
    fn = functions(*strings())
    out = Path(a.datapack) / 'data/rlk/function/bossui'
    head = '# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것\n'
    n = sum(write(out / f'{k}.mcfunction', head + '\n'.join(v) + '\n') for k, v in fn.items()) + sweep(out, {f'{k}.mcfunction' for k in fn}, '*.mcfunction')
    print(f'boss bar: {BAR} px, {N} squares and {SUB_N} columns of the gauge; {len(fn)} functions ({n} files changed)')
    if a.resourcepack:
        rp = Path(a.resourcepack)
        if not (rp / 'assets').is_dir():
            sys.exit(f'{rp}: not a resource pack root (no assets/)')
        print(f'resource pack: font {FONT} ({len(G)} glyphs), blank white boss bar ({resourcepack(rp)} files changed)')


if __name__ == '__main__':
    main()
