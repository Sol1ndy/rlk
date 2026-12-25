#!/usr/bin/env python3
"""The white room of 「스킨 설정」 (function rlk:settings -> settings/room/**): its lining with everything that is painted on it, the shadow under a
figure, the table of the eight ticks in which one skin slides out and the next one in.

    python3 tools/build_skin_room.py [--datapack .] [--resourcepack <unpacked RP>]        (needs numpy and Pillow; tools/talk/talk.ttf)

Writes, resource pack (only with --resourcepack):
  assets/rlk/textures/item/skin/room.png       256 x 256: red = the three names (how much of a texel a letter covers), green / blue = the texel's own column
                                               / row, so that the shader finds the picture in the items' atlas
  assets/rlk/models/item/skin/room.json, assets/rlk/items/skin/room.json     item model rlk:skin/room: the lining (six slabs like rlk:fade/room)
  assets/rlk/models/item/skin/shadow.json      the ground under a figure; part of rlk:player_motion/<k>/figure (tools/build_player_rig.mjs)
  assets/rlk/shaders/include/studio.glsl       tools/skin_studio.glsl as it is (used by core/item.vsh and .fsh: tools/scarlet_item.vsh, .fsh)
  assets/minecraft/sounds.json                 block.stone.hit is silent: the client plays it every fourth tick while the button is held on the
                                               room's barriers (settings/room/hold), and nothing else in this pack is ever hit like that
datapack (generated):
  settings/room/slide/n1 .. n8 (the next skin), p1 .. p8 (the one before), settings/room/figs
Compares on every run the numbers which the hand-written commands share with the picture (check_pack) and stops when they differ.
The skins and their names: tools/player_motion/cine/skin/skins.json. Regeneration order: any; tools/build_fade.py's numbers are read, not its output.
"""
import argparse
import json
import math
import re
import struct
import sys
import zlib
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFont

import build_fade as fade

HERE = Path(__file__).resolve().parent
SKINS = json.loads((HERE / 'player_motion/cine/skin/skins.json').read_text(encoding='utf-8'))
STUDIO = (HERE / 'skin_studio.glsl').read_text(encoding='utf-8')
ART = 'assets/rlk/textures/item/skin/room.png'
SIZE, ROW, EM = 256, 85, 88                             # the picture, one name's row, the letters' height: 2 texels for a unit (540 units = half the screen)
# the figures' lens (skin_studio.glsl): they stand MID blocks before the eye, HIGH = half the picture's height there; the display's own place
MID, PLACE = 4.0, (120.5, 196.9421, 7.5)
HIGH = MID * fade.TAN
# at rest: how far it is turned (degrees; + = its front to the right of the picture) on the left, in the middle, on the right; the look down on it
REST, DOWN = {-1: -34, 0: -24, 1: 4}, 6
SCALE, SMALL, SIDE, DROP = 2.2, 0.38, 1.14, 0.7858      # its size, how much smaller at the sides, how far out (half pictures), how much lower (blocks: the feet stay on one line)
# the slide, tick 0 .. 8: how much of the way is done; how strong the name is (0 .. 7: it changes at tick 4); the swing of the hanger (degrees)
WAY = (0, .06, .22, .44, .66, .83, .94, .99, 1)
WORD = (7, 5, 2, 0, 2, 5, 7, 7, 7)
SWING = 36
LIGHT = {'fig': (11, 5), 'lining': (12, 5)}             # sky, block: how the displays tell the shader what they are


def num(x, n=3):
    s = f'{x:.{n}f}'.rstrip('0').rstrip('.')
    return '0' if s in ('-0', '') else s


def place(p):
    """p: -1 the left, 0 the middle, 1 the right place -> x, y (blocks), scale"""
    a = abs(p)
    k = min(a, 1.0)
    k = k * k * (3 - 2 * k)
    x = SIDE * a if a <= 1 else SIDE + 1.2 * (a - 1)
    return math.copysign(x, p) * HIGH if p else 0.0, -DROP * k, SCALE * (1 - SMALL * k)


def row(d, k, base):
    """d = 1: the next one comes (all go to the left); base = where the figure stood -> x, y, scale, yaw, whether it changes sides at this tick.
    Three figures on a ring of three: the one that leaves the picture comes back in on the other side"""
    e = WAY[k]
    p, jump = base - d * e, False
    if p * d < -1.5 + 1e-9 or (p * d < -1 and e >= .5):
        p, jump = p + 3 * d, k > 0 and WAY[k - 1] < .5
    to = base - d if abs(base - d) <= 1 else -base
    yaw = REST[base] + (REST[to] - REST[base]) * e - (0 if to == -base else d * SWING * math.sin(math.pi * e))
    return (*place(p), yaw, jump)


def pose(x, y, s, yaw):
    return (f'translation:[{num(x)}f,{num(y)}f,0f],scale:[{num(s)}f,{num(s)}f,{num(s)}f],left_rotation:{{angle:{num(math.radians(DOWN), 5)}f,axis:[1f,0f,0f]}},'
            f'right_rotation:{{angle:{num(math.radians(yaw), 5)}f,axis:[0f,1f,0f]}}')


def slide(d, k):
    way = '다음 스킨으로: 모두 왼쪽으로' if d == 1 else '앞 스킨으로: 모두 오른쪽으로'
    out = [f'# {way} 밀린다, 8틱 가운데 {k}번째 (생성: tools/build_skin_room.py; settings/room/slide)', f'scoreboard players set #wdNm tmp {WORD[k]}']
    for tag, base in (('r', 1), ('l', -1)):
        x, y, s, yaw, jump = row(d, k, base)
        out.append(f'data merge entity @e[type=minecraft:item_display,tag=rlk_wd_{tag},limit=1] {{start_interpolation:0,interpolation_duration:{0 if jump else 1},'
                   f'transformation:{{{pose(x, y, s, yaw)}}}}}')
    x, y, s, yaw, _ = row(d, k, 0)
    out += [f'data modify storage rlk:skin v merge value {{x:{num(x)},h:{num(y)},s:{num(s)}}}', f'scoreboard players set #wdT tmp {round(yaw * 100)}',
            f'scoreboard players set #wdE tmp {round(100 * (1 - WAY[k]))}', 'function rlk:settings/room/slide_own']
    if k == len(WAY) - 1:
        a, b = ('l', 'r') if d == 1 else ('r', 'l')     # the middle one goes to a, b comes to the middle, a goes round to b
        out.append('# 자리표를 바꾸어 단다')
        for old, new in ((a, 't'), ('c', a), (b, 'c'), ('t', b)):
            out += [f'tag @e[tag=rlk_wd_{old}] add rlk_wd_{new}', f'tag @e[tag=rlk_wd_{old}] remove rlk_wd_{old}']
    return '\n'.join(out) + '\n'


def figs():
    out = ['# (매크로 c r l = 가운데 · 오른쪽 · 왼쪽 스킨; settings/room/ui_draw) 스킨 셋. 넘긴 뒤에도 표시는 제 스킨을 그대로 두고 태그만 바꾼다 (생성: tools/build_skin_room.py)']
    for tag, base in (('c', 0), ('r', 1), ('l', -1)):
        x, y, s = place(base)
        out.append(f'$summon minecraft:item_display {num(PLACE[0])} {num(PLACE[1], 4)} {num(PLACE[2])} {{Tags:["rlk_wd","rlk_wd_{tag}"],Rotation:[180f,0f],item:{{id:"minecraft:paper",count:1,'
                   f'components:{{"minecraft:item_model":"rlk:player_motion/$({tag})/figure"}}}},item_display:"none",brightness:{{sky:{LIGHT["fig"][0]},block:{LIGHT["fig"][1]}}},view_range:4f,'
                   f'transformation:{{{pose(x, y, s, REST[base])}}}}}')
    return '\n'.join(out) + '\n'


def png(a):
    """fixed bytes; every row as its difference from the one above (the picture is mostly two ramps: 5 KB instead of 97)"""
    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data))
    d = a.copy()
    d[1:] -= a[:-1]
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', a.shape[1], a.shape[0], 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(b''.join(b'\x02' + r.tobytes() for r in d), 9)) + chunk(b'IEND', b''))


def picture():
    """-> the picture and half the width of every name in units"""
    font, big = ImageFont.truetype(str(HERE / 'talk/talk.ttf'), EM * 4), 4
    a = np.zeros((SIZE, SIZE, 4), np.uint8)
    a[..., 1], a[..., 2], a[..., 3] = np.arange(SIZE)[None], np.arange(SIZE)[:, None], 255
    wide = []
    for k, s in enumerate(SKINS):
        box = font.getbbox(s['name'])
        w, h = box[2] - box[0], box[3] - box[1]
        if w > (SIZE - 4) * big or h > (ROW - 2) * big:
            sys.exit(f'build_skin_room: the name {s["name"]} does not fit its row ({w / big:.0f} x {h / big:.0f} of {SIZE - 4} x {ROW - 2} texels)')
        m = Image.new('L', (SIZE * big, ROW * big))
        ImageDraw.Draw(m).text(((SIZE * big - w) / 2 - box[0], (ROW * big - h) / 2 - box[1]), s['name'], font=font, fill=255)
        a[ROW * k:ROW * (k + 1), :, 0] = np.rint(np.asarray(m, float).reshape(ROW, big, SIZE, big).mean((1, 3)))
        wide.append(w / big / 4)
    return a, wide


def models():
    lining = json.loads(fade.room_model())
    for e in lining['elements']:
        for f in list(e['faces']):
            e['faces'][f] = {**e['faces'][f], 'tintindex': 0}
    lining['textures'] = {'0': 'rlk:item/skin/room', 'particle': 'rlk:item/skin/room'}
    # the ground: 1.44 blocks wide, one block under the middle of the figure (its soles)
    r = round(8 - 0.72 * 16, 2)
    ground = {'ambientocclusion': False, 'textures': lining['textures'], 'elements': [
        {'from': [r, -8, r], 'to': [round(16 - r, 2), -8, round(16 - r, 2)], 'shade': False, 'faces': {'up': {'uv': [0, 0, 16, 16], 'texture': '#0', 'tintindex': 0}}}]}
    item = {'model': {'type': 'minecraft:model', 'model': 'rlk:item/skin/room', 'tints': [{'type': 'minecraft:custom_model_data', 'index': 0, 'default': 0}]}}
    return {'assets/rlk/models/item/skin/room.json': lining, 'assets/rlk/models/item/skin/shadow.json': ground, 'assets/rlk/items/skin/room.json': item}


def check_pack(dp, wide):
    """the numbers the hand-written commands and the shader's source share with this file"""
    f = dp / 'data/rlk/function'
    draw, zone, turn, cur, own, dth = ((f / f'{n}.mcfunction').read_text(encoding='utf-8') for n in (
        'settings/room/ui_draw', 'settings/room/zone', 'settings/room/turn', 'char/load_cur', 'settings/room/slide_own', 'player/death/ui_draw'))
    bad = []
    def want(text, s, what):
        if s not in text:
            bad.append(f'{what}: 「{s.strip()}」 is not in the commands')
    def glsl(pattern, what):
        m = re.search(pattern, STUDIO)
        if not m:
            sys.exit(f'build_skin_room: skin_studio.glsl no longer says {what}')
        return [float(x) for x in m.groups()]
    mid = [(a + b) / 2 for a, b in zip(fade.ROOM_MIN, fade.ROOM_MAX)]
    want(draw, 'summon minecraft:item_display %s {Tags:["rlk_wd","rlk_wd_bg"],' % ' '.join(num(x) for x in mid), 'the middle of the room')
    want(draw, 'scale:[%sf,%sf,%sf]' % fade.ROOM_SIZE, 'the size of the lining (tools/build_fade.py)')
    want(draw, 'brightness:{sky:%d,block:%d}' % LIGHT['lining'], 'the light that tells the lining')
    n = len(SKINS)
    for i, s in enumerate(SKINS):
        want(draw, f'if score #wdN tmp matches {i + 1} in minecraft:overworld run function rlk:settings/room/figs {{c:"{s["k"]}",r:"{SKINS[(i + 1) % n]["k"]}",l:"{SKINS[(i - 1) % n]["k"]}"}}\n',
             f'the order of the skins ({s["name"]})')
        if i:
            want(cur, f'if score #skin opt matches {i + 1} run data modify storage rlk:chars cur.k set value "{s["k"]}"\n', f'the number of the skin {s["name"]}')
        else:
            want(cur, f'cur set value {{k:"{s["k"]}",', f'the number of the skin {s["name"]}')
    line = lambda t: next((x for x in t.split('\n') if 'tag=' not in x and '"rlk_ptr"]' in x), '')
    if line(draw).split('summon ')[-1] != line(dth).split('summon ')[-1]:
        bad.append('the pointer\'s display is not the one of player/death/ui_draw')
    want(turn, f'scoreboard players remove #wdT tmp {-REST[0] * 100}\n', 'the turn at rest')
    for t in (turn, own):
        want(t, f'scoreboard players add #wdT tmp {DOWN * 100}\n', 'the look down at rest')
    want(turn, f'if score #wdPch tmp matches {8500 - DOWN * 100 + 1}.. run scoreboard players set #wdPch tmp {8500 - DOWN * 100}\n', 'the highest look (85 degrees)')
    want(turn, f'if score #wdPch tmp matches ..-{8500 + DOWN * 100 + 1} run scoreboard players set #wdPch tmp -{8500 + DOWN * 100}\n', 'the lowest look (85 degrees)')
    far, mid_, high = glsl(r'RLK_FAR = ([\d.]+), RLK_MID = ([\d.]+), RLK_HIGH = ([\d.]+);', 'the lens')
    if abs(mid_ - MID) > 1e-6 or abs(high - HIGH) > 1e-4 or abs(PLACE[2] - fade.EYE[2] - MID) > 1e-9:
        bad.append(f'the lens of skin_studio.glsl ({mid_}, {high}) is not the one of the table ({MID}, {HIGH:.5f})')
    a, b = glsl(r'wide = \(say\.r & 3\) == 1 \? ([\d.]+) : ([\d.]+)', 'the names\' widths')
    if [round(x, 1) for x in wide] != [b, a, b]:
        bad.append(f'half the widths of the names are {[round(x, 1) for x in wide]}, skin_studio.glsl has {[b, a, b]}')
    vsh = (HERE / 'scarlet_item.vsh').read_text(encoding='utf-8')
    for k, (sky, block) in LIGHT.items():
        want(vsh, f'UV2 == ivec2({block * 16}, {sky * 16})', f'the light of the {k} in tools/scarlet_item.vsh')
    # what can be clicked: the pointer's hundredths of a degree -> units (540 = half the picture). Every sign lies inside its place, with room round it but not too much
    unit = lambda v: v / 100 * fade.PTR_PER_DEG / fade.UNIT
    px, py = glsl(r'abs\(q\) - vec2\(([\d.]+), ([\d.]+)\);\s*\n\s*float edge', 'the plate')
    down, = glsl(r'q = vec2\(p\.x, p\.y \+ ([\d.]+)\);', 'the plate\'s place')
    ax, ay = glsl(r'abs\(p\.x\) - ([\d.]+), p\.y - ([\d.]+)\);', 'the arrows')
    side, cy = glsl(r', 1\.75\) - ([\d.]+)\) \* 540\.0, p\.y - ([\d.]+)\)\);', 'the cross')
    def span(pattern, what):
        m = re.search(pattern, zone)
        if not m:
            sys.exit(f'build_skin_room: settings/room/zone no longer says {what}')
        return [unit(float(x)) for x in m.groups()]
    y0, y1, x0, x1 = span(r'#ptY tmp matches (-?\d+)\.\.(-?\d+) if score #ptX tmp matches (-?\d+)\.\.(-?\d+) unless score #wdSl', 'the plate')
    for lo, hi, a, b, what in ((x0, x1, -px, px, 'the plate, sideways'), (y0, y1, down - py, down + py, 'the plate, up and down')):
        if not (0 <= a - lo + 0.1 and a - lo <= 12 and 0 <= hi - b + 0.1 and hi - b <= 12):
            bad.append(f'{what}: zone has {lo:.1f} .. {hi:.1f}, the picture {a:.1f} .. {b:.1f}')
    y0, y1, x0 = span(r'#ptY tmp matches (-?\d+)\.\.(-?\d+) if score #ptX tmp matches (\d+)\.\. run', 'the arrows')
    if not (x0 < ax - 14 and y0 < -ay - 50 and y1 > -ay + 50):
        bad.append(f'the arrows at {ax} {ay} are outside of zone\'s {x0:.1f} .. / {y0:.1f} .. {y1:.1f}')
    y0, x0 = span(r'#ptY tmp matches \.\.(-?\d+) if score #ptX tmp matches (\d+)\.\. run', 'the cross')
    for asp in (4 / 3, 16 / 10, 16 / 9, 64 / 27):       # (narrower than 4 : 3 the cross would come too near to the arrow)
        cx = (min(asp, 1.75) - side) * 540
        if not (x0 < cx - 16 and y0 > -cy + 16):
            bad.append(f'the cross at {cx:.1f} {cy} is outside of zone\'s {x0:.1f} .. / .. {y0:.1f}')
    if bad:
        sys.exit('build_skin_room: the hand-written commands, the shader and this file do not agree:\n  ' + '\n  '.join(bad))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', type=Path, default=HERE.parent)
    ap.add_argument('--resourcepack', type=Path)
    a = ap.parse_args()
    rp, fn, out = a.resourcepack, a.datapack / 'data/rlk/function/settings/room', {}
    if not fn.is_dir() or (rp and not (rp / 'assets').is_dir()):
        sys.exit(f'not the datapack / not an unpacked resource pack: {a.datapack} / {rp}')
    pic, wide = picture()
    check_pack(a.datapack, wide)
    if rp:
        out = {rp / ART: png(pic), rp / 'assets/rlk/shaders/include/studio.glsl': STUDIO.encode()}
        for f, m in models().items():
            out[rp / f] = (json.dumps(m, separators=(',', ':')) + '\n').encode()
        sounds = rp / 'assets/minecraft/sounds.json'
        mute = {'block.stone.hit': {'replace': True, 'sounds': []}}
        if sounds.is_file() and set(json.loads(sounds.read_text(encoding='utf-8'))) - set(mute):
            sys.exit(f'build_skin_room: {sounds} holds sounds of somebody else: put block.stone.hit there and take it out of here')
        out[sounds] = (json.dumps(mute, separators=(',', ':')) + '\n').encode()
    for d, c in ((1, 'n'), (-1, 'p')):
        for k in range(1, len(WAY)):
            out[fn / f'slide/{c}{k}.mcfunction'] = slide(d, k).encode()
    out[fn / 'figs.mcfunction'] = figs().encode()
    for f in (fn / 'slide').glob('*.mcfunction') if (fn / 'slide').is_dir() else ():
        if f not in out:
            f.unlink()
    for f, data in out.items():
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_bytes(data)
    print(f'build_skin_room: {len(SKINS)} skins ({", ".join(s["name"] for s in SKINS)}), {len(out)} files; half the names\' widths {[round(x, 1) for x in wide]} units')


if __name__ == '__main__':
    main()
