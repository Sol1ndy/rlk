#!/usr/bin/env python3
"""Round D (lane DS, tools/dev/plan/combat/d_brief.md 4): the screen fade of the death sequence.

    python3 tools/build_fade.py --resourcepack <unpacked RP>

Writes (resource pack only; nothing in the datapack is generated - player/death/fade* are hand-written and name the glyph):
  assets/rlk/font/fade.json                 font rlk:fade, one bitmap provider, U+E110
  assets/rlk/textures/font/fade/black.png   8 x 8, opaque black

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
    print(f'build_fade: {FONT} U+{CP:04X} ({CELL} px cell at height {HEIGHT}, ascent {ASCENT}) -> {FONT_FILE}, {TEX_FILE}')


if __name__ == '__main__':
    main()
