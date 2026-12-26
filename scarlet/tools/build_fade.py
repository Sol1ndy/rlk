#!/usr/bin/env python3
"""Round D (lane DS, tools/dev/plan/combat/d_brief.md 4): the screen fade of the death sequence, and the picture of the death room.

    python3 tools/build_fade.py --resourcepack <unpacked RP>        (needs numpy: tools/pointer_paint.py)

Writes (resource pack only; nothing in the datapack is generated - player/death/** and player/ptr/** are hand-written and name the glyphs; the
numbers they share with this file are compared on every run, see check_pack):
  assets/rlk/font/fade.json                 font rlk:fade, two bitmap providers: U+E110 black, U+E112 white (settings/room/white)
  assets/rlk/textures/font/fade/{black,white}.png   8 x 8, opaque
  assets/rlk/textures/item/fade/black.png   16 x 16, opaque black (a sprite of the items atlas through vanilla's `item/` directory source)
  assets/rlk/models/item/fade/room.json     the death room's black lining: six thin slabs just inside the faces of a 16-unit cube
  assets/rlk/items/fade/room.json           item model rlk:fade/room (an item_display scaled to the room: player/death/ui_draw)
  assets/rlk/font/death.json                font rlk:death, one bitmap provider, U+E111: the pointer
  assets/rlk/textures/font/death/pointer.png   250 x 250, the pointer's three pieces (tools/pointer_paint.py)
  assets/rlk/shaders/include/room.glsl      the still picture, for core/text.vsh (tools/build_player_hud.py) and core/item.vsh (tools/scarlet_item.vsh)
  assets/rlk/shaders/include/pointer.glsl   the pointer's place, for core/text.vsh
  assets/rlk/shaders/include/pointer_paint.glsl   the pointer's picture out of the three pieces, and the light behind its tip, for core/text.fsh
  assets/minecraft/shaders/core/position_tex_color.fsh   the game's own dark corners (textures/misc/vignette.png) leave that room alone
  assets/minecraft/shaders/core/gui.vsh     the dark bands behind the lines of the chat are not drawn in that room

The lining (12-13c; the user: "night vision 때문에 검은 화면이라는 느낌이 안나고 콘크리트의 텍스쳐가 보여"): the pack keeps night
vision on the player (player/tick), and night vision lifts every light level to full, so the room's black concrete shows its
texture. A texture of RGB 0 stays black under any light map (colour x light = 0). One item_display carries the model, scaled
to the room's inside; each wall is a thin slab with both of its big faces, so the face towards the player is a front face
whatever the sheet culls. An item quad whose sprite has no translucent pixel is drawn with Sheets.cutoutItemSheet (26.3
client, BakedQuad$MaterialInfo.of) - in the solid phase, before the translucent phase of the text displays' backgrounds
(FeatureRenderDispatcher.renderAllFeatures: executeSolid, then executeTranslucent), the way the concrete was.

The pointer (12-24e; the user: "커맨드로 가상의 마우스 포인터를 화면에 띄워서 시선 움직이는걸 계산해서 화면에 띄우라"): the player chooses
「돌아가기」 with a pointer that the turning of the view moves. The commands (player/ptr/tick, once a tick) add up how far the view has turned and
stop at the edges of the picture; player/death/ui_tick tells what the pointer is on; player/ptr/show writes all of it into one text display;
this file makes what the eye sees:
  - The picture stands still. While the camera is inside the room, everything drawn there (the lining, the kneeling figure, the words, the
    button: all of them item or text displays) is projected as seen from one eye that looks south, FOV degrees high, instead of the
    player's camera. The view can turn, the player can sneak, the field of view can be any: the picture is the same.
  - The pointer moves with every frame, not with every tick. Its display carries what the commands know (see PTR_*), and the shader
    adds how far the client's own camera has turned since then: no delay, no steps. The camera of F5 that looks back at the player is known by
    that turn alone (half a circle, the pitch mirrored), and in doubt it is the usual view: from behind and in the first person every turn of up to
    180 degrees since the last word of the commands is right (the whole picture lies 8 degrees or more below the level: PTR_PITCH); from the front,
    a turn of more than 50 degrees within a tenth of a second (850 units; fewer near the upper edge) puts it at a wrong place for a few frames.
  - Its look (12-24f; the user: "마우스 포인터 좀 밋밋해. 홍련 보스전의 분위기에 맞게 새롭게 디자인해줘"): the broken-off front of a katana. While it lies on
    something to press, the steel brightens and the light on its edge swings open like a petal, over a tenth of a second (the display's opacity,
    which the client moves smoothly).
  - The light behind the moving tip: the display's place is where the pointer was about a tenth of a second ago (the view's turn reaches the
    commands late, and the client moves a display over a tick), so the shader draws a thin line from there to the tip. It closes by itself when the
    hand rests, and it needs no memory of its own.
  - Its display is see-through text: the client draws that after all the rest of the world, whatever stands before it, and blends its soft edges.
  - The game darkens the corners of the screen where the world is dark, over everything the world draws: the pointer turned grey out there. In that
    room the corners stay as they are (position_tex_color.fsh; nothing else of the game's own screens changes).
  - The chat's last lines stay up for ten seconds over everything else, each on a dark band: over the white room of the skins, which is entered by a click
    in the chat, they looked like a fault. In that room the bands are not drawn (gui.vsh), nor are the two lines of the settings (core/text.vsh knows
    them by their colours: tools/build_player_hud.py). The line the player types into stays. The same in 일심정토: its first scene follows on a click
    on one of those lines (flow/op/ask).
  - Nothing here knows the death screen but the room's eye: another room with a fixed eye that looks south can use the same display and player/ptr/**.
  - Without these shaders (a shader mod that replaces core/text) there is neither the still picture nor the pointer; the button still answers to the view.
Facts of the 26.3 client the shaders rest on (read with javap): the corners are pipeline/vignette, the 256 x 256 picture (210 in its corners, 0 in the
middle) with the shader core/position_tex_color, whose blending takes away what the shader gives, and Globals is bound for the screens too; the depth
is reversed (1 at the near plane, 0 far away) and the depth test is GREATER_THAN_OR_EQUAL; see-through text (pipeline TEXT_SEE_THROUGH: core/text with
IS_SEE_THROUGH) has no depth test at all and is drawn last; a glyph's shadow is a quad of its own, before the glyph's, in the style's shadow_color
(its bytes arrive as they are, its alpha times the text's), and the colour and the start of a new interpolation reach the screen in the same client
tick; Globals (CameraBlockPos, CameraOffset = that block minus the camera, ScreenSize) is bound for the text and the item pipelines of the world;
ModelViewMat of the world is the camera's rotation alone, positions are relative to the camera; a glyph's first vertex is not always a multiple of
four in the world's vertex buffer, so a corner is told from the glyph's place on its font page; the page of a font begins with two 5 x 8 px special
glyphs.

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

import pointer_paint as paint

FONT = 'rlk:fade'
CP = 0xE110
CP_WHITE = 0xE112        # the same square in white: the way into and out of the white room of the skins (settings/room/white)
CELL = 8                 # px; must stay <= 256 (the client's glyph atlas page)
HEIGHT = 2048            # font units the cell is scaled to
ASCENT = 1021            # -10 (title text y) + 7 - ASCENT = -HEIGHT / 2: centred on the screen's middle
FONT_FILE = 'assets/rlk/font/fade.json'
TEX_FILE = 'assets/rlk/textures/font/fade/black.png'
WHITE_FILE = 'assets/rlk/textures/font/fade/white.png'
ROOM_TEX_FILE = 'assets/rlk/textures/item/fade/black.png'
ROOM_MODEL_FILE = 'assets/rlk/models/item/fade/room.json'
ROOM_ITEM_FILE = 'assets/rlk/items/fade/room.json'
# The lining's size in blocks (the item_display's scale in player/death/ui_draw must be these three numbers) and the
# slabs' thickness. The room's inner faces are x 114 / 127, y 189 / 202, z 1 / 10; the lining stands 0.01 inside them, so its
# south face is at z 9.99 - 0.03 = 9.96, behind the UI plane z 9.92.
ROOM_SIZE = (12.98, 12.98, 8.98)
ROOM_SLAB = 0.03
ROOM_MIN, ROOM_MAX = (114, 189, 1), (127, 202, 10)      # the room's inside (player/death/room_build)
PLANE_MIN, PLANE_MAX = (192, 190, 352), (368, 251, 528) # 일심정토 (rlk:field/sky/tick: the player is in it while it is drawn)
# The one eye of the room's picture: the player's own (the seat, player/death/seat), looking south, and how high it sees (degrees)
EYE = (120.5, 196.62, 3.5)
FOV = 70
TAN = math.tan(math.radians(FOV / 2))

# The pointer. Places in the picture are told as tangents: 0 = the middle, TAN = the upper and lower edge, TAN x 16 / 9 the sides of a wide window.
PTR_FONT, PTR_CP = 'rlk:death', 0xE111
PTR_FONT_FILE = 'assets/rlk/font/death.json'
PTR_TEX_FILE = 'assets/rlk/textures/font/death/pointer.png'
GLSL_FILE = 'assets/rlk/shaders/include/room.glsl'
PTR_GLSL_FILE = 'assets/rlk/shaders/include/pointer.glsl'
PTR_PAINT_FILE = 'assets/rlk/shaders/include/pointer_paint.glsl'
CORNER_FILE = 'assets/minecraft/shaders/core/position_tex_color.fsh'
BAND_FILE = 'assets/minecraft/shaders/core/gui.vsh'
UNIT = TAN / 540                                        # the pointer is drawn in units: pixels of a picture 1080 lines high (tools/pointer_paint.py)
PTR_PER_DEG = 0.022                                     # one degree of turning (17 units: about 2.5 for one count of the mouse at the normal sensitivity)
PTR_HIGH, PTR_ASCENT = 10, 8                            # its cell in font units
# its display (scale 1) stands PTR_FAR blocks before the room's eye; what its data say (player/ptr/show): translation x, y = the pointer's place,
# PTR_B blocks for a degree of turning; z = how far the view's yaw is ahead of it (stopped at an edge), PTR_YAW_B for a degree. The glyph comes
# twice, first its shadow, then itself: the red byte of their colours tells the shader which is which, and the shadow's own colour carries two
# more numbers: how far the pitch is ahead (green, PTR_MID = 0, degrees) and how far the yaw turns on until the next word (blue, PTR_MID = 0,
# PTR_LEAD degrees each). text_opacity: usual .. lit
PTR_FAR, PTR_B, PTR_YAW_B, PTR_MARK, PTR_SELF, PTR_MID, PTR_LEAD, PTR_LIT = 6.2, 0.01, 0.001, 250, 249, 128, 4, (130, 250)
PTR_PITCH = 42                                          # the pitch of the view while the pointer is in the middle (player/ptr/on): the picture spans 10 .. 70, below the level and above 90
# the button's plate in font units (12-24e: 「 돌아가기 」 is 40 wide): left, right, height above its display's own place
BTN_PLATE = (-20, 21, 10)


def black_png(w=CELL, h=CELL, pixel=b'\x00\x00\x00\xff'):
    """An RGBA PNG of w x h pixels of one colour, opaque black (fixed bytes)."""
    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xFFFFFFFF)
    raw = b''.join(b'\x00' + pixel * w for _ in range(h))
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b''))


def font_json():
    assert CELL <= 256 and ASCENT <= HEIGHT and -10 + 7 - ASCENT == -HEIGHT // 2
    prov = [{'type': 'bitmap', 'file': f'rlk:font/fade/{n}.png', 'ascent': ASCENT, 'height': HEIGHT, 'chars': [chr(c)]} for n, c in (('black', CP), ('white', CP_WHITE))]
    return json.dumps({'providers': prov}, ensure_ascii=False, indent=1) + '\n'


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


def pointer_png(pic):
    return png(pic.shape[1], pic.shape[0], [row.tobytes() for row in pic])


def pointer_font():
    prov = {'type': 'bitmap', 'file': 'rlk:font/death/pointer.png', 'ascent': PTR_ASCENT, 'height': PTR_HIGH, 'chars': [chr(PTR_CP)]}
    return json.dumps({'providers': [prov]}, ensure_ascii=False, indent=1) + '\n'


def pointer_quad(pic):
    """the quad of the glyph's shadow in blocks: its left and upper edge (to the right of and below the display's own place, seen from its front), its
    size. The 26.3 client (TextDisplayRenderer, BitmapProvider): one font unit = 0.025 b, the glyph is as wide as its pixels reach, the line starts at
    1 - width / 2 and its lower edge is at the place, the shadow lies one unit to the right and down"""
    wide = 0.5 + (pic[..., 3].any(0).nonzero()[0].max() + 1) * PTR_HIGH / paint.CELL
    assert 0.02 < wide % 1 < 0.98
    return (2 - (int(wide) + 1) / 2) * 0.025, (7 - 9 - PTR_ASCENT + 1) * 0.025, PTR_HIGH * 0.025


def num(x):
    """a number the way GLSL wants a float"""
    s = f'{x:.8g}'
    return s if '.' in s or 'e' in s else s + '.0'


def vec(*a):
    return f'vec{len(a)}(' + ', '.join(map(num, a)) + ')'


def glsl():
    block = [math.floor(x) for x in EYE]
    lo, hi = ([round(a - e, 4) for a, e in zip(r, EYE)] for r in (ROOM_MIN, ROOM_MAX))
    first, last = (', '.join(map(str, p)) for p in (ROOM_MIN, [x - 1 for x in ROOM_MAX]))
    return f"""// The still picture of the death room (rlk, tools/build_fade.py writes this file; the commands: player/death/**).
// While the camera is inside the room, everything drawn there stands still: it is projected as seen from one eye that looks south, {FOV} degrees
// high, whatever the player's own view does. The player's view moves the pointer instead (pointer.glsl).
#ifndef RLK_ROOM_GLSL
#define RLK_ROOM_GLSL

#include <minecraft:globals.glsl>

const float RLK_TAN = {TAN:.7f};                // half the picture's height

// the camera, seen from the room's eye ({EYE[0]:g} {EYE[1]:g} {EYE[2]:g})
vec3 rlk_room_camera() {{
    return vec3(CameraBlockPos - ivec3({block[0]}, {block[1]}, {block[2]})) - CameraOffset - {vec(*(round(e - b, 4) for e, b in zip(EYE, block)))};
}}

// Inside the room's walls? (The items of the player's screens are drawn with an orthographic projection: not those.)
bool rlk_in_room(vec3 camera) {{
    return ProjMat[3][3] == 0.0 && all(greaterThan(camera, {vec(*lo)})) && all(lessThan(camera, {vec(*hi)}));
}}

// The same for what is drawn on the screen, over the world's picture: is the game's camera in the room
bool rlk_screen_in_room() {{
    return all(greaterThanEqual(CameraBlockPos, ivec3({first}))) && all(lessThanEqual(CameraBlockPos, ivec3({last})));
}}

// ... or in 일심정토, where the first scene of the story begins? Both follow on a click on the chat's lines of the settings
bool rlk_screen_after_settings() {{
    return rlk_screen_in_room()
        || all(greaterThanEqual(CameraBlockPos, ivec3({', '.join(map(str, PLANE_MIN))}))) && all(lessThan(CameraBlockPos, ivec3({', '.join(map(str, PLANE_MAX))})));
}}

// p: a place seen from that eye, in the world's axes. Its depth goes into the nearer half (1 = near): the picture stands before the room's blocks.
vec4 rlk_still(vec3 p) {{
    float z = ProjMat[3][2] - ProjMat[2][2] * p.z;
    return vec4(-p.x * ScreenSize.y / ScreenSize.x / RLK_TAN, p.y / RLK_TAN, 0.5 * (z + p.z), p.z);
}}

#endif
"""


def pointer_glsl(pic):
    left, top, size = pointer_quad(pic)
    axis = math.radians(paint.AXIS)
    x0, y0, x1, y1 = paint.BOX
    return f"""// The pointer's place (rlk, tools/build_fade.py writes this file; the commands: player/ptr/**; its picture: pointer_paint.glsl).
// The player's view moves it: it is a glyph of a see-through text display that stands {PTR_FAR:g} blocks before the room's eye. One unit is one pixel of a
// picture 1080 lines high.
#ifndef RLK_POINTER_GLSL
#define RLK_POINTER_GLSL

#include <rlk:room.glsl>

// A corner p (seen from the room's eye) of the glyph ({PTR_SELF}) or of its shadow ({PTR_MARK})? Both are looked for near the room only.
bool rlk_is_pointer(vec3 p, vec4 color) {{
    float mark = floor(color.r * 255.0 + 0.5);
    return (mark == {PTR_MARK}.0 || mark == {PTR_SELF}.0) && all(lessThan(abs(p), vec3(12.0)));
}}

// The shadow is what is drawn, the glyph itself is not. Its display tells: along the picture, where the pointer was about a tenth of a second ago ({PTR_B:g} b for
// a degree of turning); towards the eye, how far the view's yaw is ahead of it since it was stopped at an edge ({PTR_YAW_B:g} b for a degree); in the
// shadow's colour, the same for the pitch (green, degrees, {PTR_MID} = 0) and how far the view will have turned on by now (blue, {PTR_LEAD} degrees each, {PTR_MID} = 0);
// in the opacity, how far its light is on. The rest comes from the camera of this very frame. It stops at the picture's edges, all of it still seen.
// cell: the glyph's place on its font page. at: this corner from the tip (units), the light 0 .. 1, 1 = it is the pointer.
// way: from the place told to the tip (units), how strong the light on that way is, units for a pixel of the screen.
vec4 rlk_pointer(vec3 p, vec4 color, vec2 uv, out vec2 cell, out vec4 at, out vec4 way) {{
    vec3 told = floor(color.gba * 255.0 + 0.5);
    // which corner: the glyph is large and near the page's upper left corner
    vec2 q = step(vec2({paint.CELL / 2:.1f} / 256.0), uv);
    cell = floor(uv * 256.0 - q * {paint.CELL:.1f} + 0.5) / 256.0;
    vec2 place = (-p.xy - {vec(left, top)} - {num(size)} * q) / {PTR_B:g};
    float ahead = ({PTR_FAR:g} - p.z) / {PTR_YAW_B:g};
    float middle = {PTR_PITCH}.0 + told.x - {PTR_MID}.0;            // the pitch at which the pointer is in the middle
    float yaw = degrees(atan(-ModelViewMat[2][0], -ModelViewMat[0][0]));
    float pitch = degrees(asin(clamp(ModelViewMat[1][2], -1.0, 1.0)));
    // The turn since then, the short way round. The camera of F5 that looks back at the player sees the other way, and its pitch has the other sign:
    // the turn is near half a circle. A fast hand turns that far, too, but keeps the sign of the pitch
    float by = place.x + {PTR_LEAD}.0 * (told.y - {PTR_MID}.0);
    float turn = yaw - ahead - by;
    turn -= 360.0 * round(turn / 360.0);
    float was = place.y + middle;
    if (abs(turn) > 165.0 + clamp(abs(pitch + was) - abs(pitch - was), -35.0, 15.0)) {{
        turn -= 180.0 * sign(turn);
        pitch = -pitch;
    }}
    // the commands stop it at the sides of a 16:9 picture
    vec2 edge = vec2(min(540.0 * ScreenSize.x / ScreenSize.y, 960.0), 540.0);
    vec2 stop = edge - {vec(*paint.SEEN)};
    vec2 tip = clamp({num(PTR_PER_DEG / UNIT)} * vec2(by + turn, pitch - middle), -edge, stop);
    vec2 go = tip - clamp({num(PTR_PER_DEG / UNIT)} * place, -edge, stop);
    // no light for a small step, nor along the pointer's own body: it would stick out beside it
    float far = length(go);
    float glow = smoothstep(8.0, 60.0, far) * (1.0 - smoothstep(0.81, 0.90, dot(go, {vec(round(-math.sin(axis), 4), round(-math.cos(axis), 4))}) / max(far, 1.0)));
    vec2 lo = {vec(x0, y0)}, hi = {vec(x1, y1)};
    if (glow > 0.0) {{
        lo = min(lo, -go - 6.0);
        hi = max(hi, -go + 6.0);
    }}
    at = vec4(mix(lo, hi, q), clamp((told.z - {PTR_LIT[0]}.0) / {PTR_LIT[1] - PTR_LIT[0] - 1}.0, 0.0, 1.0), 1.0);
    way = vec4(go, glow, 1080.0 / ScreenSize.y);
    if (floor(color.r * 255.0 + 0.5) != {PTR_MARK}.0 || !rlk_in_room(rlk_room_camera())) {{
        return vec4(0.0, 0.0, 0.0, 1.0);
    }}
    vec2 screen = (tip + at.xy) / 540.0;
    return vec4(screen.x * ScreenSize.y / ScreenSize.x, -screen.y, 0.5, 1.0);
}}

#endif
"""


def pointer_paint_glsl():
    k, b, (x0, y0, x1, y1) = paint.K, paint.borders(), paint.BOX
    piece = lambda n: vec(round(paint.TIPS[n] * k, 4), b[n], b[n + 1])
    a, s = (round(f(math.radians(paint.TILT)), 7) for f in (math.cos, math.sin))
    edge = num(paint.EDGE[-1])
    for c in paint.EDGE[-2::-1]:
        edge = f'({edge} * v + {num(c)})' if c is not paint.EDGE[0] else f'{edge} * v + {num(c)}'
    colour = lambda h: vec(*(round(x / 255, 4) for x in bytes.fromhex(h)))
    return f"""// The pointer's picture (rlk, tools/build_fade.py writes this file; the three upright pieces on its cell: tools/pointer_paint.py; its place:
// pointer.glsl). One unit is one pixel of a picture 1080 lines high.
#ifndef RLK_POINTER_PAINT_GLSL
#define RLK_POINTER_PAINT_GLSL

// One of the pieces at a place seen from its tip (units). piece: where its tip and its two borders are on the cell (texels). Premultiplied
vec4 rlk_piece(sampler2D page, vec2 cell, vec2 p, vec3 piece) {{
    vec2 t = floor(p * {num(k)} + vec2(piece.x, {num(round(paint.TOP * k, 4))}));
    if (t.x < piece.y || t.x >= piece.z || t.y < 0.0 || t.y >= {paint.CELL:.1f}) {{
        return vec4(0.0);
    }}
    vec4 c = texelFetch(page, ivec2(cell * 256.0 + t + 0.5), 0);
    return vec4(c.rgb * c.a, c.a);
}}

// cell, at, way: from rlk_pointer
vec4 rlk_pointer_paint(sampler2D page, vec2 cell, vec4 at, vec4 way) {{
    vec4 sum = vec4(0.0);
    if (all(greaterThan(at.xy, {vec(x0, y0)})) && all(lessThan(at.xy, {vec(x1, y1)}))) {{
        // The mean of the pieces, leaned back by {paint.TILT} degrees, over two pixels (6 x 6 taps, the middle ones count most). As the light comes on, the steel
        // brightens; the closed petal soon turns into the open one, still folded, and that swings out from the cutting edge, below the steel
        float petal = smoothstep(0.0, 0.5, at.z);
        float open = 0.2 + 0.8 * smoothstep(0.15, 1.0, at.z);
        for (int i = 0; i < 6; i++) {{
            for (int j = 0; j < 6; j++) {{
                vec2 o = (vec2(i, j) - 2.5) / 3.0;
                vec2 d = at.xy + o * way.w;
                vec2 p = vec2({a} * d.x - {s} * d.y, {s} * d.x + {a} * d.y);
                float v = clamp(p.y, 0.0, 90.0);
                float edge = {edge};
                vec4 c = (1.0 - (p.x > edge || p.y > {num(paint.END)} ? petal : at.z)) * rlk_piece(page, cell, p, {piece(0)});
                if (at.z > 0.0) {{
                    c += at.z * rlk_piece(page, cell, p, {piece(1)});
                    p.x = p.x > edge ? edge + (p.x - edge) / open : p.x;
                    c += petal * (1.0 - c.a) * rlk_piece(page, cell, p, {piece(2)});
                }}
                sum += (1.0 - abs(o.x)) * (1.0 - abs(o.y)) / 9.0 * c;
            }}
        }}
    }}
    // the light on the way of the tip: a pale line that runs to a point at both ends, crimson on the side that is turned away from the steel
    float far = length(way.xy);
    if (way.z > 0.0 && far > 1.0) {{
        vec2 along = way.xy / far;
        vec2 side = vec2(-along.y, along.x);
        side *= dot(side, {vec(-a, s)}) < 0.0 ? -1.0 : 1.0;
        float back = -dot(at.xy, along);
        float t = 1.0 - back / far;
        if (back > 0.0 && t > 0.0) {{
            float y = dot(at.xy, side);
            float wide = 1.5 * pow(t, 1.7) * sqrt(min(back / 12.0, 1.0));
            float half_ = 0.8 * wide;
            float var = half_ * half_ / 3.0 + 0.42 * way.w * way.w;     // of a line of that width, blurred for the pixels
            float line = min(2.0 * half_ / sqrt(6.2832 * var), 1.0) * exp(-0.5 * y * y / var);
            float low = 3.2 * wide;
            float veil = clamp(y / way.w + 0.7, 0.0, 1.0) * clamp((low - y) / way.w + 0.7, 0.0, 1.0) * min(low / way.w, 1.0)
                * clamp(0.95 - 0.7 * y / max(low, 0.01), 0.0, 1.0);
            vec3 c = mix({colour('8e0a20')}, {colour('e0203c')}, clamp(1.0 - y / max(low, 0.01), 0.0, 1.0));
            c = mix(c, {colour('ffeef0')}, line * smoothstep(0.05, 0.7, t));
            float a = max(line, veil) * smoothstep(0.0, 0.55, t) * way.z;
            sum += (1.0 - sum.a) * vec4(c * a, a);
        }}
    }}
    return vec4(sum.rgb / max(sum.a, 0.001), sum.a);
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


def bands():
    """the game's core/gui.vsh (26.3) and the lines marked rlk"""
    first, last = (', '.join(map(str, p)) for p in (ROOM_MIN, [x - 1 for x in ROOM_MAX]))
    return f"""#version 330
#extension GL_ARB_separate_shader_objects : require

// Can't moj_import in things used during startup, when resource packs don't exist.
// This is a copy of dynamicimports.glsl and projection.glsl
layout(std140) uniform DynamicTransforms {{
    mat4 ModelViewMat;
    mat4 TextureMat;
    vec4 ColorModulator;
    vec3 ModelOffset;
}};
layout(std140) uniform Projection {{
    mat4 ProjMat;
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

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;

layout(location = 0) out vec4 vertexColor;

// rlk (tools/build_fade.py): the black band behind a line of the chat and the light mark before it, while the camera is in the room of the death screen and
// of the skins or in 일심정토 (ChatComponent: from the screen's left edge, 332 px wide at most, above the lowest 40 px, where the line the player types
// into lies)
bool rlk_chat_band() {{
    bool band = Color.rgb == vec3(0.0) && Position.x < 340.0;
    bool mark = all(lessThan(abs(Color.rgb * 255.0 - 208.0), vec3(0.5))) && Position.x < 2.5;
    return (band || mark) && Position.y < 2.0 / abs(ProjMat[1][1]) - 39.0
        && (all(greaterThanEqual(CameraBlockPos, ivec3({first}))) && all(lessThanEqual(CameraBlockPos, ivec3({last})))
            || all(greaterThanEqual(CameraBlockPos, ivec3({', '.join(map(str, PLANE_MIN))}))) && all(lessThan(CameraBlockPos, ivec3({', '.join(map(str, PLANE_MAX))}))));
}}

void main() {{
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    vertexColor = Color;
    if (rlk_chat_band()) {{
        vertexColor.a = 0.0;                                  // core/gui.fsh leaves it out
    }}
}}
"""


def check_pack(dp):
    """the numbers the commands share with this file"""
    fn = dp / 'data/rlk/function/player'
    if not fn.is_dir():
        return
    draw, seat, tick, lit, on, ptr, show = ((fn / f'{n}.mcfunction').read_text(encoding='utf-8') for n in (
        'death/ui_draw', 'death/seat', 'death/ui_tick', 'death/hl_on', 'ptr/on', 'ptr/tick', 'ptr/show'))
    at = lambda *a: ' '.join(f'{x:.5f}'.rstrip('0') for x in a)
    shadow = int.from_bytes(bytes((255, PTR_MARK, PTR_MID, PTR_MID)), 'big', signed=True)
    want = [(draw, 'summon minecraft:text_display %s {Tags:["rlk_dth","rlk_ptr"],' % at(EYE[0], EYE[1], EYE[2] + PTR_FAR), 'the place of the pointer\'s display'),
            (draw, 'text:{text:"%s",font:"%s",color:"#%02XFFFF",shadow_color:0}' % ('\\u%04x' % PTR_CP, PTR_FONT, PTR_SELF), 'its glyph and its mark'),
            (draw, f'see_through:1b,background:0,text_opacity:{PTR_LIT[0] - 256}b,', 'its opacity at the start'),
            (draw, 'scale:[%sf,%sf,%sf]' % ROOM_SIZE, 'the size of the lining'),
            (show, f'translation[0] float {PTR_B / 100:.4f} ', 'blocks for the yaw'), (show, f'translation[1] float -{PTR_B / 100:.4f} ', 'blocks for the pitch'),
            (show, f'translation[2] float {PTR_YAW_B / 100:.5f} ', 'blocks for what the yaw is ahead'),
            (show, f'if score #ptLit tmp matches 2 run scoreboard players set #ptE tmp {PTR_LIT[1] - PTR_LIT[0]}\nscoreboard players add #ptE tmp {PTR_LIT[0]}\n', 'its opacity'),
            (show, f'scoreboard players operation #ptE tmp /= #{PTR_LEAD * 100} tmp\n', 'the yaw\'s lead in the shadow\'s colour'),
            (show, f'scoreboard players remove #ptE tmp {-shadow}\n', 'the shadow\'s colour'),
            (on, f'\nrotate @s 0 {PTR_PITCH}\n', 'the pitch at the start'), (on, f'scoreboard players set #ptPit tmp {PTR_PITCH * 100}\n', 'the pitch at the start'),
            (seat, 'summon minecraft:item_display %s ' % at(EYE[0], EYE[1] - 0.06375, EYE[2]), 'the seat under the eye')]
    # the edges of the picture for the pointer's tip: the sides of a 16:9 window and its upper and lower edge, hundredths of a degree
    left, up, right, low = (round(100 * a / PTR_PER_DEG) for a in (960 * UNIT, 540 * UNIT, (960 - paint.SEEN[0]) * UNIT, (540 - paint.SEEN[1]) * UNIT))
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
        sys.exit('build_fade: player/death/** · player/ptr/** and this file do not agree:\n  ' + '\n  '.join(bad))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--resourcepack', type=Path, required=True)
    a = ap.parse_args()
    rp = a.resourcepack
    if not (rp / 'assets').is_dir():
        sys.exit(f'not an unpacked resource pack: {rp}')
    (rp / TEX_FILE).parent.mkdir(parents=True, exist_ok=True)
    (rp / TEX_FILE).write_bytes(black_png())
    (rp / WHITE_FILE).write_bytes(black_png(pixel=b'\xff' * 4))
    (rp / FONT_FILE).parent.mkdir(parents=True, exist_ok=True)
    (rp / FONT_FILE).write_text(font_json(), encoding='utf-8')
    for f, text in ((ROOM_MODEL_FILE, room_model()), (ROOM_ITEM_FILE, room_item())):
        (rp / f).parent.mkdir(parents=True, exist_ok=True)
        (rp / f).write_text(text, encoding='utf-8')
    (rp / ROOM_TEX_FILE).parent.mkdir(parents=True, exist_ok=True)
    (rp / ROOM_TEX_FILE).write_bytes(black_png(16, 16))
    check_pack(Path(__file__).resolve().parent.parent)
    pic = paint.cell()
    paint.check(pic)
    for f, data in ((PTR_TEX_FILE, pointer_png(pic)), (PTR_FONT_FILE, pointer_font().encode()), (GLSL_FILE, glsl().encode()),
                    (PTR_GLSL_FILE, pointer_glsl(pic).encode()), (PTR_PAINT_FILE, pointer_paint_glsl().encode()), (CORNER_FILE, corners().encode()), (BAND_FILE, bands().encode())):
        (rp / f).parent.mkdir(parents=True, exist_ok=True)
        (rp / f).write_bytes(data)
    print(f'build_fade: {FONT} U+{CP:04X} ({CELL} px cell at height {HEIGHT}, ascent {ASCENT}) -> {FONT_FILE}, {TEX_FILE}; '
          f'the room lining rlk:fade/room ({ROOM_SIZE[0]} x {ROOM_SIZE[1]} x {ROOM_SIZE[2]} b) -> {ROOM_ITEM_FILE}, {ROOM_MODEL_FILE}, {ROOM_TEX_FILE}; '
          f'the pointer {PTR_FONT} U+{PTR_CP:04X} -> {PTR_FONT_FILE}, {PTR_TEX_FILE}, {GLSL_FILE}, {PTR_GLSL_FILE}, {PTR_PAINT_FILE}, {CORNER_FILE}, {BAND_FILE}')


if __name__ == '__main__':
    main()
