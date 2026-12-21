#!/usr/bin/env python3
"""Round D (lane DS, tools/dev/plan/combat/d_brief.md 4): the screen fade of the death sequence.

    python3 tools/build_fade.py --resourcepack <unpacked RP>

Writes (resource pack only; nothing in the datapack is generated - player/death/fade* are hand-written and name the glyph):
  assets/rlk/font/fade.json                 font rlk:fade, one bitmap provider, U+E110
  assets/rlk/textures/font/fade/black.png   8 x 8, opaque black
  assets/rlk/textures/item/fade/black.png   16 x 16, opaque black (a sprite of the items atlas through vanilla's `item/` directory source)
  assets/rlk/models/item/fade/room.json     the death room's black lining: six thin slabs just inside the faces of a 16-unit cube
  assets/rlk/items/fade/room.json           item model rlk:fade/room (an item_display scaled to the room: player/death/ui_draw)

The lining (12-13c; the user: "night vision 때문에 검은 화면이라는 느낌이 안나고 콘크리트의 텍스쳐가 보여"): the pack keeps night
vision on the player (player/tick), and night vision lifts every light level to full, so the room's black concrete shows its
texture. A texture of RGB 0 stays black under any light map (colour x light = 0). One item_display carries the model, scaled
to the room's inside; each wall is a thin slab with both of its big faces, so the face towards the player is a front face
whatever the sheet culls. An item quad whose sprite has no translucent pixel is drawn with Sheets.cutoutItemSheet (26.3
client, BakedQuad$MaterialInfo.of) - in the solid phase, before the translucent phase of the text displays' backgrounds
(FeatureRenderDispatcher.renderAllFeatures: executeSolid, then executeTranslucent), the way the concrete was.

The glyph is a black square far larger than any screen, drawn by a `title`; `title .. times <in> <stay> <out>` makes the
client blend it frame by frame (26.3 client, read with javap; the facts are in tools/dev/plan/combat/ds_progress.md):
  - Hud.extractTitle draws the title at 4 x the GUI scale around the middle of the screen, at (-width/2, -10), in
    ARGB.white(alpha): alpha runs 0 -> 255 over the fade-in ticks and 255 -> 0 over the fade-out ticks, with the partial tick.
    The glyph's own colour (white, no shadow: shadow_color 0) times the texture (black) = black at that alpha.
  - A bitmap provider scales its cell to `height` font units (BitmapProvider: scale = height / cell height; no upper bound in
    the codec, only ascent <= height). The trap is the cell, not the height: a cell over 256 px does not fit the glyph atlas
    page (FontTexture.SIZE) and becomes the missing glyph. An 8 px cell at height 2048 is one quad of 2048 x 2048 font units.
  - Top of the glyph = text y + 7 - ascent = -10 + 7 - 1021 = -1024, bottom +1024; its advance is 2049, so x runs -1024 ..
    +1024: a square of +-1024 title units = +-4096 GUI pixels around the middle of the screen (an 8K screen at GUI scale 1
    is +-3840).
Idempotent: fixed bytes (no time stamp, one IDAT), the same two files on every run. Vanilla sounds only (none here).
Regeneration order: any place among the --resourcepack generators (it reads nothing and no other generator touches its two
files); the lane ran it right after build_combat_fx.py.
"""
import argparse
import json
import struct
import sys
import zlib
from pathlib import Path

FONT = 'rlk:fade'
CP = 0xE110
CELL = 8                 # px; must stay <= 256 (the client's glyph atlas page)
HEIGHT = 2048            # font units the cell is scaled to
ASCENT = 1021            # -10 (title text y) + 7 - ASCENT = -HEIGHT / 2: centred on the screen's middle
FONT_FILE = 'assets/rlk/font/fade.json'
TEX_FILE = 'assets/rlk/textures/font/fade/black.png'
ROOM_TEX_FILE = 'assets/rlk/textures/item/fade/black.png'
ROOM_MODEL_FILE = 'assets/rlk/models/item/fade/room.json'
ROOM_ITEM_FILE = 'assets/rlk/items/fade/room.json'
# The lining's size in blocks (the item_display's scale in player/death/ui_draw must be these three numbers) and the
# slabs' thickness. The room's inner faces are x 114 / 127, y 189 / 202, z 1 / 10; the lining stands 0.01 inside them, so its
# south face is at z 9.99 - 0.03 = 9.96, behind the UI plane z 9.92.
ROOM_SIZE = (12.98, 12.98, 8.98)
ROOM_SLAB = 0.03


def black_png(w=CELL, h=CELL):
    """An RGBA PNG of w x h opaque black pixels (fixed bytes)."""
    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF)
    raw = b''.join(b'\x00' + b'\x00\x00\x00\xff' * w for _ in range(h))
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


def font_json():
    assert CELL <= 256 and ASCENT <= HEIGHT and -10 + 7 - ASCENT == -HEIGHT // 2
    prov = {'type': 'bitmap', 'file': 'rlk:font/fade/black.png', 'ascent': ASCENT, 'height': HEIGHT, 'chars': [chr(CP)]}
    return json.dumps({'providers': [prov]}, ensure_ascii=False, indent=1) + '\n'


def room_model():
    """The lining: per axis two slabs of ROOM_SLAB blocks at the ends of the 0..16 cube, each with its two big faces."""
    tx, ty, tz = (round(ROOM_SLAB / n * 16, 5) for n in ROOM_SIZE)
    face = {'uv': [0, 0, 16, 16], 'texture': '#0'}
    def slab(lo, hi, a, b):
        return {'from': lo, 'to': hi, 'shade': False, 'faces': {a: face, b: face}}
    el = [slab([0, 0, 0], [tx, 16, 16], 'east', 'west'), slab([16 - tx, 0, 0], [16, 16, 16], 'west', 'east'),
          slab([0, 0, 0], [16, ty, 16], 'up', 'down'), slab([0, 16 - ty, 0], [16, 16, 16], 'down', 'up'),
          slab([0, 0, 0], [16, 16, tz], 'south', 'north'), slab([0, 0, 16 - tz], [16, 16, 16], 'north', 'south')]
    model = {'ambientocclusion': False, 'textures': {'0': 'rlk:item/fade/black', 'particle': 'rlk:item/fade/black'}, 'elements': el}
    return json.dumps(model, separators=(',', ':')) + '\n'


def room_item():
    return json.dumps({'model': {'type': 'minecraft:model', 'model': 'rlk:item/fade/room'}}, separators=(',', ':')) + '\n'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--resourcepack', type=Path, required=True)
    a = ap.parse_args()
    rp = a.resourcepack
    if not (rp / 'assets').is_dir():
        sys.exit(f'not an unpacked resource pack: {rp}')
    (rp / TEX_FILE).parent.mkdir(parents=True, exist_ok=True)
    (rp / TEX_FILE).write_bytes(black_png())
    (rp / FONT_FILE).parent.mkdir(parents=True, exist_ok=True)
    (rp / FONT_FILE).write_text(font_json(), encoding='utf-8')
    for f, text in ((ROOM_MODEL_FILE, room_model()), (ROOM_ITEM_FILE, room_item())):
        (rp / f).parent.mkdir(parents=True, exist_ok=True)
        (rp / f).write_text(text, encoding='utf-8')
    (rp / ROOM_TEX_FILE).parent.mkdir(parents=True, exist_ok=True)
    (rp / ROOM_TEX_FILE).write_bytes(black_png(16, 16))
    print(f'build_fade: {FONT} U+{CP:04X} ({CELL} px cell at height {HEIGHT}, ascent {ASCENT}) -> {FONT_FILE}, {TEX_FILE}; '
          f'the room lining rlk:fade/room ({ROOM_SIZE[0]} x {ROOM_SIZE[1]} x {ROOM_SIZE[2]} b) -> {ROOM_ITEM_FILE}, {ROOM_MODEL_FILE}, {ROOM_TEX_FILE}')


if __name__ == '__main__':
    main()
