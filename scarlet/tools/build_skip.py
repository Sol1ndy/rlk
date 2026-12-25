#!/usr/bin/env python3
"""The skip prompt of the cutscenes (사용자 12-24: 「컷신 재생 중 오른쪽 위에 건너뛰기 UI를 넣어줘. space를 길게 누르면 space라 써있는 막대 주위로 원이 시계방향으로 점점 생기며
다 차면 건너뛰기가 되도록」): a key cap with the word SPACE in the upper right corner; while the key is held a thin white cut runs clockwise around it.

    python3 tools/build_skip.py [--datapack <pack root>] [--resourcepack <unpacked resource pack>]

Datapack (always): data/rlk/function/view/skip/** - all of it is written here:
  tick           a scene calls it once a tick while it can be skipped (any executor). It shows the prompt, reads the jump key and returns 1 in the
                 tick the key has been down for HOLD ticks, else 0. It counts only after it has seen the key up once since the prompt came in.
  off            the prompt goes at once; may be called at any time. A closing flash is left to run out (watch takes it off).
  watch          rlk:tick, while anything is shown: a scene that no longer calls tick lets the prompt fade away
  load           the boss bar and the list of hex numbers (rlk:load; on calls it when the list is missing)
  on, idle, press, fill, back, full, out, hide, paint, name, send: the parts of these
  Scores of the objective sk: #spS what it does (0 not shown, 1 coming in, 2 at rest, 3 held, 4 let go, 5 full, 6 going out), #spT ticks of that, #spC ticks
  the key has been down, #spA 1 = the key was seen up, #spK the key now (0 until it was),
  #spL 1 = tick was called in this game tick, #spG start tick, #spB blue byte.
Resource pack (--resourcepack): assets/rlk/font/skip.json and its picture, the word. The drawing is done by core/text: the shader parts are here (VSH_MAIN,
  FSH_DECL, FSH_MAIN) and tools/build_player_hud.py, which owns text.vsh / text.fsh, puts them in behind those of the spoken lines (build_dialogue.py).

How it gets to its place, and how it moves
  The prompt is the name of a boss bar of its own, rlk:skip (a white bar: this pack draws nothing for those): the one text slot no other part of this game uses in a
  scene. The name is one glyph, the word. Its colour carries the mark: red byte RED, green = the game time (mod 240) in which the present movement began, blue = which one:
      0 at rest | c = 1 .. HOLD - 1 held for c ticks (sent every tick) | 32 + c let go after c ticks | 64 full | 96 coming in | 160 + c going out
  The client has the same game time, so the shader draws every movement for each picture, not for each tick. While the key is held the server's count is
  the limit of what the clock may show, a tick to each side. The shader makes the glyph's quad as large as the whole prompt and puts it into the corner by
  itself: where the client would draw the bar does not matter, and it is always the last bar (mboss/bars_show), so it moves no other one.
  Times (ticks): coming in IN, let go BACK, the closing flash FULL, going out OUT. The clock is only good for 200 ticks: tick and watch end all four long before.
Look: one unit is 1/270 of the picture's height (exactly so at 720, 1080, 1440 lines; at others the prompt keeps the nearest whole pixel size, which keeps every
  straight edge on a pixel edge). The middle is 27 units from the top and from the right.
"""
import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from build_dialogue import png, put  # noqa: E402

RED = 249                                           # the mark: the red byte of the glyph's colour
HOLD, IN, BACK, FULL, OUT = 20, 6, 4, 6, 5          # ticks
CENTRE, HALF = 27.0, 19.5                           # the prompt's middle from the top and the right, half its quad (units)
WORD_W, WORD_H = 18.0, 3.0                          # the word: five letters of 3 x 3 units, 0.75 between them
TEX_W, TEX_H = 240, 48                              # its picture (texels)
GLYPH = '\ue001'
MOD = 240                                           # the clock in the green byte (24000, the game's own, is a multiple)

GLSL = {'RED': RED, 'STEPS': HOLD - 1, 'IN': IN, 'BACK': BACK - 0.5, 'FULL': FULL - 1, 'OUT': OUT, 'CENTRE': CENTRE, 'HALF': HALF, 'MOD': MOD,
        'WX': WORD_W / 2, 'WY': WORD_H / 2, 'TX': TEX_W, 'TY': TEX_H}


def glsl(text):
    for k, v in GLSL.items():
        text = text.replace(f'@{k}@', f'{float(v):g}' + ('' if '.' in f'{float(v):g}' else '.0'))
    assert '@' not in text, text
    return text


# ------------------------------------------------------------------ the shader parts (GUI text only; put in by build_player_hud.py)
# follows the spoken lines' branch in main(); rlk = the colour's bytes, pos, uv = the corner's place and texture place
VSH_MAIN = glsl('''    // The skip prompt of a cutscene (tools/build_skip.py): red byte 249, green = the game time (mod 240) the movement began, blue = which one.
    // The word's glyph becomes the quad of the whole prompt in the upper right corner: a unit is 4/3 of a whole number of screen pixels (1/270 of
    // the picture's height), the middle a corner between four pixels. rlkTalk = the place from there in units, how far the circle is, how
    // far the key is down; vertexColor = how far the closing flash is, a pixel in units, -, the opacity; texCoord0 = the glyph's corner.
    else if (rlk.r == @RED@) {
        int corner = gl_VertexIndex % 4;
        vec2 q = vec2(corner > 1 ? 1.0 : 0.0, corner == 1 || corner == 2 ? 1.0 : 0.0);
        vec2 gui = 2.0 / abs(vec2(ProjMat[0][0], ProjMat[1][1]));
        float pixels = max(2.0, floor(ScreenSize.y / 360.0 + 0.5));
        vec2 at = (q * 2.0 - 1.0) * @HALF@;
        pos.xy = vec2(gui.x, 0.0) + (vec2(-@CENTRE@, @CENTRE@) + at) * (pixels * 4.0 / 3.0 * gui.y / ScreenSize.y);
        uv = (floor(uv * 256.0 + 0.5) - q * vec2(@TX@, @TY@)) / 256.0;
        // ticks since the movement began: a client shows a tick's news up to one tick after that tick
        float t = mod(GameTime * 24000.0 - rlk.g + 40.0, @MOD@) - 40.0;
        float turn = 0.0;
        float down = 0.0;
        float full = 0.0;
        float seen = 1.0;
        if (rlk.b >= 160.0) {
            turn = (rlk.b - 160.0) / @STEPS@;
            down = min((rlk.b - 160.0) * 0.5, 1.0);
            seen = 1.0 - clamp(t / @OUT@, 0.0, 1.0);
        } else if (rlk.b == 96.0) {
            seen = clamp(t / @IN@, 0.0, 1.0);
        } else if (rlk.b == 64.0) {
            turn = 1.0;
            down = 1.0;
            full = clamp((t - 0.5) / @FULL@, 0.0, 1.0);
        } else if (rlk.b > 32.0) {
            turn = (rlk.b - 32.0) / @STEPS@ * (1.0 - clamp((t - 0.5) / @BACK@, 0.0, 1.0));
            down = min((rlk.b - 32.0) * 0.5, 1.0) * (1.0 - clamp(t * 0.5, 0.0, 1.0));
        } else if (rlk.b > 0.0) {
            t = clamp(t, rlk.b - 1.0, rlk.b + 1.0);
            turn = clamp((t - 0.5) / @STEPS@, 0.0, 1.0);
            down = clamp(t * 0.5, 0.0, 1.0);
        }
        rlkTalk = vec4(at, turn, down);
        rlkHud = 20.0;
        vertexColor = vec4(full, 0.75 / pixels, 0.0, seen * Color.a);
    }
''')
FSH_DECL = glsl('''
// ---- the skip prompt of a cutscene (tools/build_skip.py; rlkHud = 20)
float rlkBand(float v, float a, float b, float px) {
    // how much of the pixel lies between a and b
    return clamp((v - a) / px + 0.5, 0.0, 1.0) - clamp((v - b) / px + 0.5, 0.0, 1.0);
}

void rlkOver(inout vec4 q, vec3 c, float k) {
    q = mix(q, vec4(c, 1.0), k);
}

vec4 rlkSkipColor() {
    const vec3 INK = vec3(0.02, 0.02, 0.03);
    const vec3 WHITE = vec3(0.97, 0.97, 0.98);
    const vec3 CRIMSON = vec3(0.88, 0.06, 0.16);
    vec2 at = rlkTalk.xy;                                     // units from the prompt's middle, x right, y down
    float p = rlkTalk.z;
    float full = vertexColor.r;
    float px = vertexColor.g;
    float r = length(at);
    float turn = atan(at.x, 0.00001 - at.y) / 6.2831853;      // the angle in turns, clockwise from twelve o'clock
    turn += 1.0 - step(0.0, turn);
    float down = smoothstep(0.0, 1.0, rlkTalk.w);
    float live = max(down, smoothstep(0.0, 0.2, p));          // the circle's glass: while the key is held or the line still runs back
    float away = 1.0 - (1.0 - full) * (1.0 - full);
    float stay = 1.0 - smoothstep(0.1, 0.75, full);           // what goes out in the closing flash
    vec4 q = vec4(0.0);                                       // colour times alpha, alpha
    // the circle: dark glass, its rim, the whole track (very faint)
    rlkOver(q, INK, live * stay * (0.35 * rlkBand(r, -1.0, 15.0, px) + 0.5 * rlkBand(r, 15.0, 15.75, px)));
    rlkOver(q, WHITE, 0.12 * live * stay * rlkBand(r, 14.625, 15.0, px));
    // the line, a cut: a hair at twelve o'clock, wider towards its head, the last 7 units a point (92.4 = the circle's length); crimson light
    // along its outer side behind the head
    float done = clamp(p * 40.0, 0.0, 1.0) * clamp((p * 1.004 - turn) * 92.4 / px + 0.5, 0.0, 1.0);
    float tip = pow(clamp((p - turn) * 92.4 / min(7.0, 0.6 * p * 92.4 + 0.01), 0.0, 1.0), 0.62);
    float wide = smoothstep(0.0, 0.3, p);
    float thick = max(px, 0.38 + 0.9 * wide * pow(clamp(turn / max(p, 0.001), 0.0, 1.0), 1.7) * tip);
    thick = mix(thick, 0.6, smoothstep(0.0, 0.2, full));
    float behind = clamp(1.0 - (p - turn) / 0.25, 0.0, 1.0) * step(turn, p);
    rlkOver(q, CRIMSON, 0.95 * done * pow(behind, 0.6) * (1.0 - smoothstep(0.0, 0.2, full)) * rlkBand(r, 14.9, 15.0 + 0.8 * wide * behind * tip, px));
    // the closing flash: a soft crimson light leaves the closed circle
    float beyond = max(r - 15.0, 0.0) / (0.6 + 2.6 * (1.0 - pow(1.0 - full, 3.0)));
    rlkOver(q, CRIMSON, 0.55 * step(0.001, full) * pow(1.0 - full, 1.6) * step(15.0, r) * (1.0 - smoothstep(16.5, 19.5, r)) * exp(-pow(beyond, 1.3)));
    rlkOver(q, WHITE, 0.94 * done * (1.0 - full) * rlkBand(r, 15.0 - thick, 15.0, px));
    // the key: a dark plate and four hairlines, open at the corners; pressed it is smaller, brighter and closed; it flies open in the flash
    vec2 side = abs(at);
    vec2 cap = vec2(11.25, 3.75) - 0.75 * down;
    float hair = max(0.25, px);
    float gap = mix(0.75, hair, down) + 0.75 * away;
    rlkOver(q, INK, mix(0.68, 0.78, down) * stay * rlkBand(side.x, -1.0, cap.x + 0.75, px) * rlkBand(side.y, -1.0, cap.y + 0.75, px));
    rlkOver(q, WHITE, 0.08 * down * stay * rlkBand(side.x, -1.0, cap.x, px) * rlkBand(side.y, -1.0, cap.y, px));
    rlkOver(q, WHITE, mix(0.5, 0.8, down) * stay * (rlkBand(side.y, cap.y - hair, cap.y, px) * rlkBand(side.x, -1.0, cap.x - gap, px)
        + rlkBand(side.x, cap.x - hair, cap.x, px) * rlkBand(side.y, -1.0, cap.y - gap, px)));
    // the word: the glyph's own texels, 4 x 4 samples a pixel; the steep edge gives strokes of whole pixels
    vec4 cell = floor(texCoord0 * 256.0 + 0.5).xyxy + vec4(0.0, 0.0, @TX@, @TY@);
    float ink = 0.0;
    for (int i = 0; i < 4; i++) {
        for (int j = 0; j < 4; j++) {
            vec2 place = at + px * (vec2(float(i), float(j)) * 0.25 - 0.375) + vec2(@WX@, @WY@);
            ink += rlkTexel(cell.xy + place * vec2(@TX@, @TY@) / vec2(@WX@ * 2.0, @WY@ * 2.0), cell).a / 16.0;
        }
    }
    float stroke = min(1.0, 0.375 / px);
    rlkOver(q, WHITE, mix(0.92, 1.0, down) * stay * smoothstep(0.25 * stroke, 0.55 * stroke, ink));
    return vec4(q.rgb / max(q.a, 0.0001), q.a * vertexColor.a);
}
''')
FSH_MAIN = '''    #ifdef IS_GUI
    if (rlkHud > 19.5) {
        vec4 prompt = rlkSkipColor() * ColorModulator;
        if (prompt.a < 0.002) {
            discard;
        }
        #ifdef OIT_ALPHA_ONLY
        executeAlphaOnlyPhase(gl_FragCoord.z, prompt.a);
        #else
        fragColor = calculateFinalColor(prompt);
        #endif
        return;
    }
    #endif

'''


# ------------------------------------------------------------------ functions
NS = 'rlk:view/skip/'


def functions():
    s = 'scoreboard players set '
    state = 'execute if score #spS sk matches '
    out = {}
    out['load'] = [
        f'# 컷신의 건너뛰기 표시의 준비(rlk:load). tools/build_skip.py 가 만든다. 그림은 보스바 rlk:skip 의 이름에 적은 글자 하나이고, 글자의 색을 받아 셰이더(core/text)가 오른쪽 위에 그린다',
        '# 색 #F9GGBB: GG = 시작한 틱(gametime 을 240 으로 나눈 나머지) · BB = 할 일. hex = 두 자리 16진수의 목록',
        'bossbar add rlk:skip ""', 'bossbar set rlk:skip color white', 'bossbar set rlk:skip style progress',
        f'data modify storage rlk:skip hex set value [{",".join(chr(34) + f"{i:02X}" + chr(34) for i in range(MOD))}]',
        f'{s}#spM sk {MOD}', f'{s}#spC sk 0', f'function {NS}hide']
    out['tick'] = [
        '# 컷신이 건너뛸 수 있는 동안 틱마다 한 번 부른다(누가 불러도 된다). 표시를 켜고 점프 키(스페이스바)를 본다.',
        f'# {HOLD}틱을 누르고 있어 원이 다 찬 틱에만 1, 그 밖에는 0 을 돌려준다. 표시가 켜진 뒤 키가 한 번 떨어진 것을 보고 나서야 센다',
        f'{s}#spL sk 1', 'scoreboard players add #spT sk 1',
        '# 다 찬 뒤의 번쩍임은 끝까지 둔다(마지막 결투를 건너뛰면 바로 엔딩이 이어서 부른다)',
        f'{state}5 if score #spT sk matches ..{FULL - 1} run return 0',
        f'execute unless score #spS sk matches 1..4 run function {NS}on',
        f'{s}#spK sk 0', f'execute as @a[tag=player,limit=1] if predicate rlk:in_jump run {s}#spK sk 1',
        f'execute if score #spK sk matches 0 run {s}#spA sk 1',
        '# 누른 채로 들어온 키는 떨어질 때까지 누르지 않은 것으로 본다',
        f'execute if score #spA sk matches 0 run {s}#spK sk 0',
        '# 누르는 중',
        f'{state}3 if score #spK sk matches 1 run return run function {NS}fill',
        f'{state}3 run function {NS}back',
        '# 나타나는 중에 누르면 바로 센다. 원이 되돌아가는 중이면 다 돌아간 뒤부터 센다',
        f'{state}1 if score #spT sk matches ..{IN - 1} if score #spK sk matches 0 run return 0',
        f'{state}4 if score #spT sk matches ..{BACK - 1} run return 0',
        f'execute unless score #spS sk matches 2 run function {NS}idle',
        f'execute if score #spK sk matches 1 run function {NS}press',
        'return 0']
    out['on'] = ['# 켠다: 나타난다. 누른 채로 들어왔으면 놓았다가 다시 눌러야 한다(#spA 0)',
                 f'execute unless data storage rlk:skip hex run function {NS}load',
                 f'{s}#spS sk 1', f'{s}#spT sk 0', f'{s}#spC sk 0', f'{s}#spA sk 0', f'{s}#spB sk 96', f'function {NS}paint',
                 'bossbar set rlk:skip players @a[tag=player]', 'bossbar set rlk:skip visible true']
    out['idle'] = ['# 가만히 떠 있다', f'{s}#spS sk 2', f'{s}#spC sk 0', f'{s}#spB sk 0', f'function {NS}paint']
    out['press'] = ['# 누르기 시작한 틱', f'{s}#spS sk 3', f'{s}#spT sk 0', f'{s}#spC sk 1', f'{s}#spB sk 1', f'function {NS}paint']
    out['fill'] = ['# 누르고 있는 틱: 세어서 보낸다. 다 찼으면 1', 'scoreboard players add #spC sk 1',
                   f'execute if score #spC sk matches {HOLD}.. run return run function {NS}full',
                   'scoreboard players operation #spB sk = #spC sk', f'function {NS}paint', 'return 0']
    out['full'] = ['# 다 찼다: 번쩍이고 사라진다', f'{s}#spS sk 5', f'{s}#spT sk 0', f'{s}#spC sk 0', f'{s}#spB sk 64', f'function {NS}paint', 'return 1']
    out['back'] = ['# 놓았다: 원이 되돌아간다', f'{s}#spS sk 4', f'{s}#spT sk 0', f'{s}#spB sk 32', 'scoreboard players operation #spB sk += #spC sk',
                   f'{s}#spC sk 0', f'function {NS}paint']
    out['out'] = ['# 건너뛸 수 있는 때가 지났다: 흐려진다(누르던 중이면 그때의 원과 함께)', f'{s}#spS sk 6', f'{s}#spT sk 0', f'{s}#spB sk 160',
                  'scoreboard players operation #spB sk += #spC sk', f'function {NS}paint']
    out['watch'] = [
        '# 표시가 있는 동안 rlk:tick 이 틱마다 부른다(홍련의 줄 뒤). 장면이 이번 틱에 tick 을 불렀으면 할 일이 없다',
        'execute if score #spL sk matches 1 run return run scoreboard players set #spL sk 0',
        'scoreboard players add #spT sk 1',
        '# 장면이 끝나 가거나 멈췄다: 되돌아가던 원은 마저 되돌리고 흐려진다',
        f'{state}4 if score #spT sk matches ..{BACK - 1} run return 0',
        f'{state}2..4 run return run function {NS}out',
        '# 번쩍임 · 흐려짐이 끝나면 없앤다',
        f'{state}5 if score #spT sk matches ..{FULL - 1} run return 0',
        f'{state}6 if score #spT sk matches ..{OUT - 1} run return 0',
        f'function {NS}hide']
    out['off'] = ['# 바로 없앤다(장면의 끝 · 취소 · 카메라를 놓을 때). 없으면 아무 일도 없다. 다 찬 뒤의 번쩍임은 두면 watch 가 끝에 없앤다',
                  f'{state}1..4 run function {NS}hide', f'{state}6 run function {NS}hide']
    out['hide'] = [f'{s}#spS sk 0', 'bossbar set rlk:skip visible false']
    out['paint'] = [
        '# 색을 보낸다: 할 일 #spB, 막 시작했으면(#spT 0) 이번 틱을 시작한 틱으로',
        'execute if score #spT sk matches 0 store result score #spG sk run time query gametime',
        'execute if score #spT sk matches 0 run scoreboard players operation #spG sk %= #spM sk',
        'execute store result storage rlk:skip n.g int 1 run scoreboard players get #spG sk',
        'execute store result storage rlk:skip n.b int 1 run scoreboard players get #spB sk',
        f'function {NS}name with storage rlk:skip n']
    out['name'] = ['# (매크로 g, b = 0..239) 두 자리 16진수로', *[f'$data modify storage rlk:skip c.{k} set from storage rlk:skip hex[$({k})]' for k in 'gb'],
                   f'function {NS}send with storage rlk:skip c']
    out['send'] = ['# (매크로 g, b = 16진수)', f'$bossbar set rlk:skip name {{text:"{GLYPH}",font:"rlk:skip",color:"#{RED:02X}$(g)$(b)",shadow_color:0}}']
    return out


# ------------------------------------------------------------------ resource pack
def word():
    """the picture of the word, white, its strokes in the alpha (RGBA bytes): square capitals of 40 x 48 texels, 10 between them, strokes of 5 and 6 (0.375 unit)"""
    top, foot, left, right, bar = (0, 0, 40, 6), (0, 42, 40, 48), (0, 0, 5, 48), (35, 0, 40, 48), (0, 20, 40, 26)
    letters = {'S': (top, (0, 0, 5, 26), bar, (35, 20, 40, 48), foot), 'P': (top, left, (35, 0, 40, 26), bar), 'A': (top, left, right, bar),
               'C': (top, left, foot), 'E': (top, left, foot, (0, 20, 30, 26))}
    out = bytearray(b'\xff\xff\xff\0' * (TEX_W * TEX_H))
    for i, ch in enumerate('SPACE'):
        for x0, y0, x1, y1 in letters[ch]:
            for y in range(y0, y1):
                for x in range(i * 50 + x0, i * 50 + x1):
                    out[(y * TEX_W + x) * 4 + 3] = 255
    return bytes(out)


FONT = {'providers': [{'type': 'bitmap', 'file': 'rlk:font/skip/space.png', 'height': 8, 'ascent': 7, 'chars': [GLYPH]}]}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', type=Path, default=ROOT)
    ap.add_argument('--resourcepack', type=Path)
    a = ap.parse_args()
    base = a.datapack / 'data/rlk/function/view/skip'
    out = functions()
    n = sum(put(base / f'{k}.mcfunction', '\n'.join(v) + '\n') for k, v in out.items())
    old = [f for f in base.rglob('*.mcfunction') if str(f.relative_to(base))[:-len('.mcfunction')] not in out]
    for f in old:
        f.unlink()
    print(f'view/skip: {len(out)} functions, {n} written, {len(old)} removed')
    if a.resourcepack:
        rp = a.resourcepack
        assert (rp / 'pack.mcmeta').exists(), rp
        n = put(rp / 'assets/rlk/font/skip.json', json.dumps(FONT, ensure_ascii=True, indent=1) + '\n')
        n += put(rp / 'assets/rlk/textures/font/skip/space.png', png(TEX_W, TEX_H, word()))
        print(f'resource pack: font rlk:skip, {n} files written (the shader: build_player_hud.py)')


if __name__ == '__main__':
    main()
