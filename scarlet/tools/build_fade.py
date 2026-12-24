#!/usr/bin/env python3
"""Round D (lane DS, tools/dev/plan/combat/d_brief.md 4): the screen fade of the death sequence, and the picture of the death room.

    python3 tools/build_fade.py --resourcepack <unpacked RP>

Writes (resource pack only; nothing in the datapack is generated - player/death/** is hand-written and names the glyphs; the numbers it
shares with this file are compared on every run, see check_pack):
  assets/rlk/font/fade.json                 font rlk:fade, one bitmap provider, U+E110
  assets/rlk/textures/font/fade/black.png   8 x 8, opaque black
  assets/rlk/textures/item/fade/black.png   16 x 16, opaque black (a sprite of the items atlas through vanilla's `item/` directory source)
  assets/rlk/models/item/fade/room.json     the death room's black lining: six thin slabs just inside the faces of a 16-unit cube
  assets/rlk/items/fade/room.json           item model rlk:fade/room (an item_display scaled to the room: player/death/ui_draw)
  assets/rlk/font/death.json                font rlk:death, one bitmap provider, U+E111: the pointer
  assets/rlk/textures/font/death/pointer.png   96 x 144, a white arrow with a dark edge
  assets/rlk/shaders/include/room.glsl      the still picture and the pointer's place, for core/text.vsh (tools/build_player_hud.py)
                                            and core/item.vsh (tools/scarlet_item.vsh)
  assets/minecraft/shaders/core/position_tex_color.fsh   the game's own dark corners (textures/misc/vignette.png) leave that room alone

The lining (12-13c; the user: "night vision 때문에 검은 화면이라는 느낌이 안나고 콘크리트의 텍스쳐가 보여"): the pack keeps night
vision on the player (player/tick), and night vision lifts every light level to full, so the room's black concrete shows its
texture. A texture of RGB 0 stays black under any light map (colour x light = 0). One item_display carries the model, scaled
to the room's inside; each wall is a thin slab with both of its big faces, so the face towards the player is a front face
whatever the sheet culls. An item quad whose sprite has no translucent pixel is drawn with Sheets.cutoutItemSheet (26.3
client, BakedQuad$MaterialInfo.of) - in the solid phase, before the translucent phase of the text displays' backgrounds
(FeatureRenderDispatcher.renderAllFeatures: executeSolid, then executeTranslucent), the way the concrete was.

The pointer (12-24e; the user: "커맨드로 가상의 마우스 포인터를 화면에 띄워서 시선 움직이는걸 계산해서 화면에 띄우라"): the player chooses
「돌아가기」 with a pointer that the turning of the view moves. The commands (player/death/ptr, once a tick) add up how far the view has
turned, stop at the edges of the picture, and decide what the pointer is on; this file makes what the eye sees:
  - The picture stands still. While the camera is inside the room, everything drawn there (the lining, the kneeling figure, the words, the
    button: all of them item or text displays) is projected as seen from one eye that looks south, FOV degrees high, instead of the
    player's camera. The view can turn, the player can sneak, the field of view can be any: the picture is the same.
  - The pointer moves with every frame, not with every tick. Its text display carries what the commands know (see PTR_*), and the shader
    adds how far the client's own camera has turned since then: no delay, no steps.
  - The game darkens the corners of the screen where the world is dark, over everything the world draws: the pointer turned grey out there. In that
    room the corners stay as they are (position_tex_color.fsh; nothing else of the game's own screens changes).
  - Without these shaders (a shader mod that replaces them) the room is an ordinary room around the player, and the display itself moves
    along the wall by the commands: the same button under the same pointer, with the delay of a tick.
Facts of the 26.3 client the shaders rest on (read with javap): the corners are pipeline/vignette, the 256 x 256 picture (210 in its corners, 0 in
the middle) with the shader core/position_tex_color, whose blending takes away what the shader gives, and Globals is bound for the screens too; the depth is reversed (1 at the near plane, 0 far away) and the depth test is
GREATER_THAN_OR_EQUAL; Globals (CameraBlockPos, CameraOffset = that block minus the camera, ScreenSize) is bound for the text and the item
pipelines of the world; ModelViewMat of the world is the camera's rotation alone, positions are relative to the camera; a glyph's first
vertex is not always a multiple of four in the world's vertex buffer, so a corner is told from the glyph's place on its font page; the page
of a font begins with two 5 x 8 px special glyphs.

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
Idempotent: fixed bytes (no time stamp, one IDAT), the same files on every run. Vanilla sounds only (none here).
Regeneration order: any place among the --resourcepack generators (it reads nothing of the resource pack and no other generator touches its
files); the lane ran it right after build_combat_fx.py.
"""
import argparse
import json
import math
import re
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
ROOM_MIN, ROOM_MAX = (114, 189, 1), (127, 202, 10)      # the room's inside (player/death/room_build)
# The one eye of the room's picture: the player's own (the seat, player/death/seat), looking south, and how high it sees (degrees)
EYE = (120.5, 196.62, 3.5)
FOV = 70
TAN = math.tan(math.radians(FOV / 2))

# The pointer. Places in the picture are told as tangents: 0 = the middle, TAN = the upper and lower edge, TAN x 16 / 9 the sides of a wide window.
PTR_FONT, PTR_CP = 'rlk:death', 0xE111
PTR_FONT_FILE = 'assets/rlk/font/death.json'
PTR_TEX_FILE = 'assets/rlk/textures/font/death/pointer.png'
GLSL_FILE = 'assets/rlk/shaders/include/room.glsl'
CORNER_FILE = 'assets/minecraft/shaders/core/position_tex_color.fsh'
PTR_MARK = 250                                          # the red byte of its colour: what text.vsh knows it by
PTR_PER_DEG = 0.012                                     # one degree of turning (at 1080 lines 9.3 px: about 1.4 px for one count of the mouse at the normal sensitivity)
PTR_SIZE = 0.045                                        # its cell, in heights of the picture
# its cell: px of the picture, height and ascent in font units, the tip (the place it points at) in px; the arrow from its tip, in px of the cell,
# and the dark edge that goes round it
PTR_W, PTR_H, PTR_UNITS, PTR_ASCENT, PTR_TIP = 96, 144, 18, 16, (6, 6)
ARROW = [(0, 0), (0, 104), (24, 81), (41, 122), (59, 114.5), (42, 74.5), (75, 74.5)]
ARROW_EDGE, ARROW_DARK = 6, (16, 13, 17)
# how far the arrow reaches from its tip to the right and down (tangents): it stops there before the picture's edges, so all of it is always seen
PTR_SEEN = [2 * TAN * PTR_SIZE * (max(p[k] for p in ARROW) + ARROW_EDGE) / PTR_H for k in (0, 1)]
# its display: the plane it stands in (z) and what its data say. translation x, y = the place the commands know, on that plane; z = how far the
# view's yaw is ahead of the pointer (stopped at an edge), blocks for a degree; text_opacity = the same for the pitch, in whole degrees around PTR_MID.
# PTR_PITCH: the pitch of the view while the pointer is in the middle (player/death/ptr_on); the lower edge has to stay above 90
PTR_Z, PTR_YAW_B, PTR_MID, PTR_PITCH = 9.7, 0.001, 216, 36
# the button's plate in font units (12-24e: 「 돌아가기 」 is 40 wide): left, right, height above its display's own place
BTN_PLATE = (-20, 21, 10)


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


def png(w, h, rows):
    """an RGBA PNG of the rows' bytes (fixed bytes)"""
    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(b''.join(b'\x00' + r for r in rows), 9)) + chunk(b'IEND', b''))


def arrow_png(taps=4):
    x0, y0 = PTR_TIP
    seg = list(zip(ARROW, ARROW[1:] + ARROW[:1]))

    def dist(x, y):
        """to the arrow's outline, negative inside"""
        d, inside = 1e9, False
        for (ax, ay), (bx, by) in seg:
            ux, uy, vx, vy = bx - ax, by - ay, x - ax, y - ay
            k = max(0.0, min(1.0, (vx * ux + vy * uy) / (ux * ux + uy * uy)))
            d = min(d, math.hypot(vx - k * ux, vy - k * uy))
            if (ay > y) != (by > y) and x < ax + (y - ay) * ux / uy:
                inside = not inside
        return -d if inside else d

    rows = []
    for j in range(PTR_H):
        row = bytearray()
        for i in range(PTR_W):
            ds = [dist(i + (a + 0.5) / taps - x0, j + (b + 0.5) / taps - y0) for a in range(taps) for b in range(taps)]
            on, white = sum(d < ARROW_EDGE for d in ds), sum(d < 0 for d in ds)
            row += bytes([round(c + (255 - c) * white / on) if on else 0 for c in ARROW_DARK] + [round(255 * on / taps ** 2)])
        rows.append(bytes(row))
    assert all(r[3] == 0 for r in rows[-1:]) and all(r[-1] == 0 for r in rows), 'the arrow does not fit its cell'
    return png(PTR_W, PTR_H, rows)


def pointer_font():
    prov = {'type': 'bitmap', 'file': 'rlk:font/death/pointer.png', 'ascent': PTR_ASCENT, 'height': PTR_UNITS, 'chars': [chr(PTR_CP)]}
    return json.dumps({'providers': [prov]}, ensure_ascii=False, indent=1) + '\n'


def pointer_cell():
    """the cell of the pointer's text display (scale 1) in blocks, seen from its front: left, bottom, width, height from the display's own place. The
    26.3 client (TextDisplayRenderer, BitmapProvider): one font unit = 0.025 b, the line starts at 1 - width / 2, its lower edge is at the place"""
    w = PTR_W * PTR_UNITS / PTR_H
    adv = int(0.5 + w) + 1
    return (1 - adv / 2) * 0.025, (9 - 7 + PTR_ASCENT - PTR_UNITS) * 0.025, w * 0.025, PTR_UNITS * 0.025


def pointer_place():
    """where the display stands so that the tip is in the middle of the picture, and blocks on its plane for a hundredth of a degree"""
    x, y, w, h = pointer_cell()
    tx, ty = x + PTR_TIP[0] / PTR_W * w, y + (1 - PTR_TIP[1] / PTR_H) * h
    return (round(EYE[0] + tx, 5), round(EYE[1] - ty, 5), PTR_Z), PTR_PER_DEG * (PTR_Z - EYE[2]) / 100


def glsl():
    v = lambda a: 'vec3(' + ', '.join(f'{x:g}' if '.' in f'{x:g}' else f'{x:g}.0' for x in a) + ')'
    block = [math.floor(x) for x in EYE]
    lo, hi = ([round(a - e, 4) for a, e in zip(r, EYE)] for r in (ROOM_MIN, ROOM_MAX))
    x, y, w, h = pointer_cell()
    return f"""// The picture of the death room and its pointer (rlk, tools/build_fade.py writes this file; the commands: player/death/**).
// While the camera is inside the room, everything drawn there stands still: it is projected as seen from one eye that looks south, {FOV} degrees
// high, whatever the player's own view does. The player's view moves the pointer instead.
#ifndef RLK_ROOM_GLSL
#define RLK_ROOM_GLSL

#include <minecraft:globals.glsl>

const float RLK_TAN = {TAN:.7f};                // half the picture's height

// the camera, seen from the room's eye ({EYE[0]:g} {EYE[1]:g} {EYE[2]:g})
vec3 rlk_room_camera() {{
    return vec3(CameraBlockPos - ivec3({block[0]}, {block[1]}, {block[2]})) - CameraOffset - {v([e - b for e, b in zip(EYE, block)])};
}}

// Inside the room's walls? (The items of the player's screens are drawn with an orthographic projection: not those.)
bool rlk_in_room(vec3 camera) {{
    return ProjMat[3][3] == 0.0 && all(greaterThan(camera, {v(lo)})) && all(lessThan(camera, {v(hi)}));
}}

// p: a place seen from that eye, in the world's axes. Its depth goes into the nearer half (1 = near): the picture stands before the room's blocks.
vec4 rlk_still(vec3 p) {{
    float z = ProjMat[3][2] - ProjMat[2][2] * p.z;
    return vec4(-p.x * ScreenSize.y / ScreenSize.x / RLK_TAN, p.y / RLK_TAN, 0.5 * (z + p.z), p.z);
}}

// The pointer: a corner of its glyph. p = that corner as the commands placed it, q = which corner (0 .. 1 from the upper left),
// opacity = its opacity byte. It stops at the picture's edges, all of it still seen. Its display tells three things (player/death/ptr): along the picture, where
// the pointer was at the last tick (from side to side: where it goes on to with that tick's turn); towards the eye, how far the view's yaw is ahead of it since
// it was stopped at an edge ({PTR_YAW_B:g} b for a degree); in the opacity, the same for the pitch (degrees, {PTR_MID} = 0). The rest comes from the camera of this very frame.
vec4 rlk_pointer(vec3 p, vec2 q, float opacity) {{
    vec2 at = (-p.xy - vec2({w:g}, {h:g}) * (q - vec2({PTR_TIP[0] / PTR_W:.7g}, {PTR_TIP[1] / PTR_H:.7g}))) / {PTR_PER_DEG * (PTR_Z - EYE[2]):.6g};
    float ahead = ({PTR_Z - EYE[2]:g} - p.z) / {PTR_YAW_B:g};
    float yaw = degrees(atan(-ModelViewMat[2][0], -ModelViewMat[0][0]));
    float pitch = degrees(asin(clamp(ModelViewMat[1][2], -1.0, 1.0)));
    float middle = opacity - {PTR_MID - PTR_PITCH}.0;    // the pitch at which the pointer is in the middle
    // The turn since that place, the short way round. The camera of F5 that looks back at the player sees the other way, and its pitch has the other sign:
    // the turn is near half a circle. A fast hand turns that far, too, but keeps the sign of the pitch
    float turn = yaw - ahead - at.x;
    turn -= 360.0 * round(turn / 360.0);
    float was = at.y + middle;
    if (abs(turn) > 165.0 + clamp(abs(pitch + was) - abs(pitch - was), -35.0, 15.0)) {{
        turn -= 180.0 * sign(turn);
        pitch = -pitch;
    }}
    vec2 edge = RLK_TAN * vec2(ScreenSize.x / ScreenSize.y, 1.0);
    vec2 tip = clamp({PTR_PER_DEG:g} * vec2(at.x + turn, pitch - middle), -edge, edge - vec2({PTR_SEEN[0]:.6g}, {PTR_SEEN[1]:.6g})) / edge;
    vec2 cell = 2.0 * {PTR_SIZE:g} * vec2({PTR_W / PTR_H:.7g} * ScreenSize.y / ScreenSize.x, 1.0);
    tip += (q - vec2({PTR_TIP[0] / PTR_W:.7g}, {PTR_TIP[1] / PTR_H:.7g})) * cell;
    return vec4(tip.x, -tip.y, 0.999, 1.0);
}}

#endif
"""


def corners():
    """the game's core/position_tex_color.fsh (26.3) and the lines marked rlk"""
    first, last = (', '.join(map(str, p)) for p in (ROOM_MIN, [x - 1 for x in ROOM_MAX]))
    return f"""#version 330
#extension GL_ARB_separate_shader_objects : require

// Can't moj_import in things used during startup, when resource packs don't exist.
// This is a copy of dynamicimports.glsl
layout(std140) uniform DynamicTransforms {{
    mat4 ModelViewMat;
    mat4 TextureMat;
    vec4 ColorModulator;
    vec3 ModelOffset;
}};
// rlk: and of globals.glsl
layout(std140) uniform Globals {{
    ivec3 CameraBlockPos;
    float GlintAlpha;
    vec3 CameraOffset;
    float GameTime;
    vec2 ScreenSize;
    int MenuBlurRadius;
    int UseRgss;
}};

uniform sampler2D Sampler0;

layout(location = 0) in vec2 texCoord0;
layout(location = 1) in vec4 vertexColor;

layout(location = 0) out vec4 fragColor;

// rlk (tools/build_fade.py): the dark corners the game lays over the screen (textures/misc/vignette.png: 256 x 256, bright in its corners, black in the
// middle), while the camera is in the death room. They would darken its pointer
bool rlk_corners() {{
    return all(greaterThanEqual(CameraBlockPos, ivec3({first}))) && all(lessThanEqual(CameraBlockPos, ivec3({last}))) && textureSize(Sampler0, 0) == ivec2(256)
        && texelFetch(Sampler0, ivec2(0), 0).r > 0.7 && texelFetch(Sampler0, ivec2(255), 0).r > 0.7 && texelFetch(Sampler0, ivec2(128), 0).r == 0.0;
}}

void main() {{
    vec4 color = texture(Sampler0, texCoord0) * vertexColor;
    if (color.a == 0.0 || rlk_corners()) {{
        discard;
    }}
    fragColor = color * ColorModulator;
}}
"""


def check_pack(dp):
    """the numbers the commands share with this file"""
    fn = dp / 'data/rlk/function/player/death'
    if not fn.is_dir():
        return
    draw, ptr, seat, on, tick, lit = ((fn / f'{n}.mcfunction').read_text(encoding='utf-8') for n in ('ui_draw', 'ptr', 'seat', 'ptr_on', 'ui_tick', 'hl_on'))
    (x, y, z), per = pointer_place()
    num = lambda *a: ' '.join(f'{x:.5f}'.rstrip('0') for x in a)
    want = [(draw, 'summon minecraft:text_display %s {Tags:["rlk_dth","rlk_dth_ptr"]' % num(x, y, z), 'the place of the pointer\'s display'),
            (draw, 'text:{text:"%s",font:"%s",color:"#%02XFFFF",shadow_color:0}' % ('\\u%04x' % PTR_CP, PTR_FONT, PTR_MARK), 'its glyph and its mark'),
            (draw, f'text_opacity:{PTR_MID - 256}b,text:{{text:"', 'its opacity at the start'),
            (draw, 'scale:[%sf,%sf,%sf]' % ROOM_SIZE, 'the size of the lining'),
            (ptr, f'translation[0] float {per:.6f} ', 'blocks for the yaw'), (ptr, f'translation[1] float -{per:.6f} ', 'blocks for the pitch'),
            (ptr, f'translation[2] float {PTR_YAW_B / 100:.5f} ', 'blocks for what the yaw is ahead'),
            (ptr, f'scoreboard players add #ptE tmp {PTR_MID}\n', 'the middle of the opacity'),
            (on, f'\nrotate @s 0 {PTR_PITCH}\n', 'the pitch at the start'), (on, f'scoreboard players set #ptPit tmp {PTR_PITCH * 100}\n', 'the pitch at the start'),
            (seat, 'summon minecraft:item_display %s ' % num(EYE[0], EYE[1] - 0.06375, EYE[2]), 'the seat under the eye')]
    # the edges of the picture for the pointer's tip: the sides of a 16:9 window and its upper and lower edge, hundredths of a degree
    left, up, right, low = (round(100 * a / PTR_PER_DEG) for a in (TAN * 16 / 9, TAN, TAN * 16 / 9 - PTR_SEEN[0], TAN - PTR_SEEN[1]))
    want += [(ptr, f'if score #ptX tmp matches {right + 1}.. run scoreboard players set #ptX tmp {right}\n', 'the right edge'),
             (ptr, f'if score #ptX tmp matches ..-{left + 1} run scoreboard players set #ptX tmp -{left}\n', 'the left edge'),
             (ptr, f'if score #ptY tmp matches {low + 100}.. ', 'the lower edge'), (ptr, f'scoreboard players remove #ptE tmp {low}\n', 'the lower edge'),
             (ptr, f'if score #ptY tmp matches ..-{up + 100} ', 'the upper edge'), (ptr, f'scoreboard players add #ptE tmp {up + 99}\n', 'the upper edge')]
    # where the pointer is on the button: its plate as it is drawn, usual and lit
    m = re.search(r'text_display ([\d.]+) ([\d.]+) ([\d.]+) \{Tags:\["rlk_dth","rlk_dth_btn","rlk_dth_b2"\].*scale:\[([\d.]+)f', draw)
    bx, by, bz, usual = map(float, m.groups())
    for state, scale in ((0, usual), (1, float(re.search(r'scale:\[([\d.]+)f', lit)[1]))):
        x0, x1, y0, y1 = (round(100 * d / (bz - EYE[2]) / PTR_PER_DEG) for d in (
            EYE[0] - bx + BTN_PLATE[0] * 0.025 * scale, EYE[0] - bx + BTN_PLATE[1] * 0.025 * scale, EYE[1] - by - BTN_PLATE[2] * 0.025 * scale, EYE[1] - by))
        want.append((tick, f'if score #dthHov tmp matches {state} if score #ptX tmp matches {x0}..{x1} if score #ptY tmp matches {y0}..{y1} run', 'the place of the button'))
    bad = [f'{what}: 「{s.strip()}」 is not in the commands' for text, s, what in want if s not in text]
    if bad:
        sys.exit('build_fade: player/death/** and this file do not agree:\n  ' + '\n  '.join(bad))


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
    check_pack(Path(__file__).resolve().parent.parent)
    for f, data in ((PTR_TEX_FILE, arrow_png()), (PTR_FONT_FILE, pointer_font().encode()), (GLSL_FILE, glsl().encode()), (CORNER_FILE, corners().encode())):
        (rp / f).parent.mkdir(parents=True, exist_ok=True)
        (rp / f).write_bytes(data)
    print(f'build_fade: {FONT} U+{CP:04X} ({CELL} px cell at height {HEIGHT}, ascent {ASCENT}) -> {FONT_FILE}, {TEX_FILE}; '
          f'the room lining rlk:fade/room ({ROOM_SIZE[0]} x {ROOM_SIZE[1]} x {ROOM_SIZE[2]} b) -> {ROOM_ITEM_FILE}, {ROOM_MODEL_FILE}, {ROOM_TEX_FILE}; '
          f'the pointer {PTR_FONT} U+{PTR_CP:04X} -> {PTR_FONT_FILE}, {PTR_TEX_FILE}, {GLSL_FILE}, {CORNER_FILE}')


if __name__ == '__main__':
    main()
