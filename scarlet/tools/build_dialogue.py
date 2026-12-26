#!/usr/bin/env python3
"""The spoken lines on the screen (사용자 12-23: 「자막 디자인도 좀 예쁘게 바꿔봐. 홍련이 말한다는 것도 좀 써놓고」): the speaker's name in gold, a thin gold rule
with a small red lotus in its middle, and under it the line, typed letter by letter; a soft dark ground behind.

    python3 tools/build_dialogue.py [--datapack <pack root>] [--resourcepack <unpacked resource pack>]

What is said, when and by whom: tools/mboss_scarlet/api.py (LINES, LINE_AT, LINE_PAGES, LINE_NAME: 홍련's fight) and tools/talk/story.py (WHO, LINES, PAGES, PAUSE, KEYS: the story).
Nothing is said without a text there.
Datapack (always): data/rlk/function/view/talk/** - all of it is written here:
  load           the empty picture (storage rlk:talk def); called by rlk:load
  l/<id>         line <id> starts (called through boss/scarlet/fx/hud/line {id}, in a cutscene and in the fight alike)
  p/<n>          the text of one page
  tick           one tick of a line that is up (rlk:tick, while #tkA sk is 1): types, fades in and out, sends
  off            the line goes at once (skip, clean-up, death, uninstall)
Resource pack (--resourcepack): assets/rlk/font/talk.json, talk_n.json (the line, the name), talk.ttf (tools/talk/: Noto Sans KR SemiBold, OFL),
  assets/rlk/textures/font/talk/*.png, and the licence LICENSE_talk_font.txt beside pack.mcmeta. The drawing is done by core/text: the shader parts are here
  (VSH_DECL, VSH_MAIN, FSH_DECL) and tools/build_player_hud.py, which owns text.vsh / text.fsh, puts them in.

How it gets to its place
  The line is an action bar text (title .. actionbar): the only text slot of the screen whose opacity nothing else changes (a full-screen overlay is a title).
  In the fight the player's HUD is on the same slot: player/hud/send then sends the line and the HUD together (the line first: under it).
  Every part has a net advance of 0, so all of them start in the middle of the screen. A vertex colour with the red byte 252 marks them: green = the opacity,
  blue = the part (0 ground, 1 line, 2 the line's shadow, 3 name, 4 lotus, 5 rule, 6 the name's shadow) + 8 at the top of the picture. The shader
  puts the parts into a design space of 270 units height around the middle of the picture, so the size is the same share of the picture at every GUI scale.
  In a cutscene the block stands at the bottom; in the fight it stands under her HP bar (the avatar is at the bottom), without the wide ground.
  Letters not typed yet are there with opacity 0: the line never shifts while it is typed.
"""
import argparse
import json
import os
import struct
import sys
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from mboss_scarlet import api  # noqa: E402
from talk import story  # noqa: E402  (tools/talk/story.py: the lines of the opening)

TALK = ROOT / 'tools/talk'
# ------------------------------------------------------------------ the design (units: 1/270 of the picture's height)
LINE_SIZE, NAME_SIZE, OVER = 8, 9.2, 10             # font sizes and texels per unit (12-23e, the user: smaller letters; it was 10, 11.5, 8)
ROW = {'name': -43.0, 'rule': -37.8, 'line': -27.0}  # baselines, from the lower edge of the picture
TOP = -171.0                                        # the whole block moved up by this: in the fight, under her bar at the largest GUI scale
RULE_HALF, RULE_GAP, RULE_THICK = 80.0, 8.6, 0.45
NAME_TRACK = 12                                     # between the name's letters, in 1/OVER unit
LOTUS_W, LOTUS_H, LOTUS_TEX = 16, 8, 13             # the picture's cell in units, texels per unit
LOTUS_BOX = (13.8, 6.9)                             # the flower in it
LOTUS_UP = 4.7                                      # the cell's upper edge above the rule
GROUND_BOTTOM, GROUND_ELL, GROUND_TOP = 0.72, 0.30, 0.42
GROUND_FROM = 0.68                                  # the bottom ground begins at this height of the picture
ELL_BOTTOM, ELL_TOP, ELL_W, ELL_H = 0.862, 0.229, 105.0, 17.0
WIDEST = 340.0                                      # a page wider than this needs api.LINE_PAGES (a 4:3 window is 360 units wide)
RED = 252                                           # the mark
PART = {'ground': 0, 'line': 1, 'line_shadow': 2, 'name': 3, 'lotus': 4, 'rule': 5, 'name_shadow': 6}
STEPS = 4                                           # ticks (and opacity steps) of the fade in and of the fade out
KEEP_GAP = 8                                        # the next line starts within so many ticks after this one's time: this one stays until then (9 and 10; at half a second, 6 and 7, the footage shows the picture without a line)
SND = 'playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0'      # every second letter

GLSL = {
    'NAME': ROW['name'], 'RULE': ROW['rule'], 'LINE': ROW['line'], 'LOTUS': ROW['rule'] - LOTUS_UP + LOTUS_H, 'TOP': TOP, 'HALF': RULE_HALF,
    'FROM': 270.0 * (GROUND_FROM - 1.0), 'ELLTOP': 270.0 * (ELL_TOP - 1.0), 'ELLBOT': 270.0 * (ELL_BOTTOM - 1.0), 'ELLW': ELL_W, 'ELLH': ELL_H,
    'GAP': RULE_GAP, 'THICK': RULE_THICK, 'ALPHA0': GROUND_BOTTOM, 'ALPHA1': GROUND_ELL, 'ALPHA2': GROUND_TOP, 'NAMESIZE': NAME_SIZE,
    'OVER': float(OVER)}


def glsl(text):
    for k, v in GLSL.items():
        text = text.replace(f'@{k}@', f'{v:.4f}'.rstrip('0') + ('0' if f'{v:.4f}'.rstrip('0').endswith('.') else ''))
    assert '@' not in text, text
    return text


# ------------------------------------------------------------------ the shader parts (GUI text only; put in by build_player_hud.py)
VSH_DECL = 'layout(location = 5) out vec4 rlkTalk;\n'
# follows the HUD's `if (..) {..}` in main(); rlk = the colour's bytes, pos, uv = the corner's place and texture place
VSH_MAIN = glsl('''    // A spoken line (tools/build_dialogue.py): red byte 252, green = opacity, blue = the part, + 8 at the top of the picture.
    // Drawn in units of 1/270 of the picture's height around its middle; rlkTalk = the corner (0 .. 1) and the place in units.
    else if (rlk.r == 252.0 && rlk.b < 16.0) {
        int corner = gl_VertexIndex % 4;
        vec2 q = vec2(corner > 1 ? 1.0 : 0.0, corner == 1 || corner == 2 ? 1.0 : 0.0);
        vec2 gui = 2.0 / abs(vec2(ProjMat[0][0], ProjMat[1][1]));
        float unit = gui.y / 270.0;
        bool top = rlk.b > 7.0;
        float part = rlk.b - (top ? 8.0 : 0.0);
        // the place in the action bar's line: from its start (the middle) and from its baseline
        vec2 at = pos.xy - vec2(floor(ceil(gui.x - 0.01) * 0.5), ceil(gui.y - 0.01) - 65.0);
        float row = part == 3.0 || part == 6.0 ? @NAME@ : @LINE@;
        if (part == 0.0) {
            row = 0.0;
            at = top ? vec2((q.x - 0.5) * 640.0, @ELLTOP@ + (q.y - 0.5) * 110.0) : vec2((q.x - 0.5) * (gui.x / unit + 2.0), mix(@FROM@, 1.0, q.y));
        } else if (part == 5.0) {
            row = @RULE@;
            at = vec2((q.x - 0.5) * 2.0 * (@HALF@ + 2.0), (q.y - 0.5) * 6.0);
        } else if (part == 4.0) {
            row = @LOTUS@;
        } else {
            float edge = part == 2.0 || part == 6.0 ? 2.0 : 0.25;
            at += (q * 2.0 - 1.0) * edge;
            uv += (q * 2.0 - 1.0) * edge * @OVER@ / 256.0;
        }
        rlkTalk = vec4(q, at);
        pos.xy = vec2(gui.x * 0.5, gui.y) + unit * (at + vec2(0.0, row + (top && part > 0.0 ? @TOP@ : 0.0)));
        if (rlk.g == 0.0) {
            pos.x = -10000.0;
        }
        rlkHud = 2.0 + (top && part == 0.0 ? 7.0 : part);
        vertexColor = vec4(vec3(1.0), rlk.g / 255.0 * Color.a);
    }
''')
FSH_DECL = glsl('''layout(location = 5) in vec4 rlkTalk;

// ---- a spoken line (tools/build_dialogue.py; rlkHud = 2 + the part)
vec4 rlkTexel(vec2 place, vec4 cell) {
    // one texel of the glyph's own rectangle: its neighbours in the font's picture are not looked at
    if (place.x < cell.x || place.y < cell.y || place.x >= cell.z || place.y >= cell.w) {
        return vec4(0.0);
    }
    vec4 c = texelFetch(Sampler0, ivec2(place), 0);
    #ifdef IS_GRAYSCALE
    return c.rrrr;
    #else
    return c;
    #endif
}

vec4 rlkTalkColor() {
    int part = int(rlkHud + 0.5) - 2;
    vec2 at = rlkTalk.zw;
    vec2 texel = texCoord0 * 256.0;
    vec2 stepT = vec2(dFdx(texel.x), dFdy(texel.y));
    vec2 stepQ = vec2(dFdx(rlkTalk.x), dFdy(rlkTalk.y));
    float pixel = max(fwidth(at.y), 0.0001);
    float strength = vertexColor.a;
    if (part == 0 || part == 7) {
        // the ground: at the bottom a wide gradient, behind the text a soft ellipse; a little noise against bands
        vec2 e = vec2(at.x / @ELLW@, (at.y - (part == 7 ? @ELLTOP@ : @ELLBOT@)) / @ELLH@);
        float soft = (part == 7 ? @ALPHA2@ : @ALPHA1@) * exp(-dot(e, e));
        float wide = 0.0;
        if (part == 0) {
            float s = clamp(1.0 - at.y / (@FROM@), 0.0, 1.0);
            wide = @ALPHA0@ * pow(s * s * (3.0 - 2.0 * s), 0.8) * (1.0 - 0.55 * pow(abs(rlkTalk.x * 2.0 - 1.0), 2.2));
        }
        float a = 1.0 - (1.0 - wide) * (1.0 - soft);
        float grain = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) - 0.5;
        return vec4(vec3(9.0, 5.0, 11.0) / 255.0, clamp(a * strength + grain * 0.006 * strength, 0.0, 1.0));
    }
    if (part == 5) {
        // the rule: thin, fading to both ends, open around the lotus; it grows outwards while the block fades in
        float d = abs(at.x);
        float half_ = @HALF@ * (0.4 + 0.6 * strength);
        float thick = max(@THICK@ / pixel, 1.0);
        float a = d < @GAP@ ? 0.0 : pow(clamp(1.0 - (d - @GAP@) / (half_ - @GAP@), 0.0, 1.0), 1.4);
        return vec4(vec3(236.0, 190.0, 108.0) / 255.0, 0.95 * strength * a * clamp(thick * 0.5 + 0.5 - abs(at.y) / pixel, 0.0, 1.0));
    }
    // a glyph: its rectangle in the font's picture, from the way the texture place runs over the (widened) quad
    vec2 size = stepT / stepQ;
    vec2 edge = vec2(part == 4 ? 0.0 : (part == 2 || part == 6 ? 2.0 : 0.25) * @OVER@);
    vec4 cell = floor(vec4(texel - rlkTalk.xy * size + edge, texel + (1.0 - rlkTalk.xy) * size - edge) + 0.5);
    if (part == 2 || part == 6) {
        // the shadow: the glyph's own picture, blurred, a quarter unit lower
        float ink = 0.0;
        float sum = 0.0;
        for (int i = -3; i <= 3; i++) {
            for (int j = -3; j <= 3; j++) {
                float w = exp(-0.222 * float(i * i + j * j));
                ink += w * rlkTexel(texel + vec2(float(i) * 4.0, float(j) * 4.0 - 2.0), cell).a;
                sum += w;
            }
        }
        return vec4(vec3(6.0, 3.0, 8.0) / 255.0, 0.75 * strength * min(1.0, 1.5 * ink / sum));
    }
    vec4 all = vec4(0.0);
    for (int i = 0; i < 4; i++) {
        for (int j = 0; j < 4; j++) {
            vec4 c = rlkTexel(texel + stepT * ((vec2(float(i), float(j)) + 0.5) * 0.25 - 0.5), cell);
            all += vec4(c.rgb * c.a, c.a);
        }
    }
    all /= 16.0;
    vec3 ink = vec3(248.0, 244.0, 236.0) / 255.0;
    if (part == 3) {
        ink = mix(vec3(255.0, 236.0, 182.0), vec3(233.0, 178.0, 86.0), clamp((at.y / @NAMESIZE@ + 0.86) / 0.95, 0.0, 1.0)) / 255.0;
    } else if (part == 4) {
        ink = all.rgb / max(all.a, 0.0001);
    }
    return vec4(ink, all.a * strength);
}
''')

FSH_MAIN = '''    #ifdef IS_GUI
    if (rlkHud > 1.5) {
        vec4 talk = rlkTalkColor() * ColorModulator;
        if (talk.a < 0.002) {
            discard;
        }
        #ifdef OIT_ALPHA_ONLY
        executeAlphaOnlyPhase(gl_FragCoord.z, talk.a);
        #else
        fragColor = calculateFinalColor(talk);
        #endif
        return;
    }
    #endif

'''

# ------------------------------------------------------------------ text (widths in 1/OVER unit = the font's texels)
ADV = json.loads((TALK / 'advance.json').read_text(encoding='utf-8'))
SYLLABLES = set(ADV['syllables'])
LINE_PX, NAME_PX = round(LINE_SIZE * OVER), round(NAME_SIZE * OVER)      # the two sizes advance.json knows (make_font.py)
CARRIER, LOTUS, GEM = '\ue001', '\ue002', '\ue003'
BACK_CP, FORTH_CP, BITS = 0xE010, 0xE030, 13        # spaces of -/+ 2^i / OVER unit


# the pictures of keys: name -> (glyph, cell w, cell h, ascent). 'under' a line (its upper edge KEY_UNDER units below the baseline) or inside one
KEY_UNDER = 6
KEYS = {'space': ('\ue050', 24, 9, -KEY_UNDER), 'in_space': ('\ue060', 24, 9, 7)}
KEY_ADV = {g: (w + 1) * OVER for g, w, _h, _a in KEYS.values()}         # the last column carries a pixel: the advance is the cell + 1


def width(text, px):
    t = {**ADV[str(px)], **KEY_ADV}
    w = 0
    for ch in text:
        assert ch in SYLLABLES or (ch != '가' and ch in t), (text, ch, 'is not in tools/talk/talk.ttf (make_font.py)')
        w += t['가'] if ch in SYLLABLES else t[ch]
    return w


def space(n):
    """a string without a picture, n / OVER unit wide (n may be negative)"""
    base, n = (FORTH_CP, n) if n >= 0 else (BACK_CP, -n)
    assert n < 1 << BITS, n
    return ''.join(chr(base + i) for i in range(BITS) if n >> i & 1)


def told(lid):
    """(who, text, pages, hold) of a line of the bosses' table or of the opening"""
    if lid in api.LINES:
        return 'hr', api.LINES[lid], api.LINE_PAGES.get(lid) or (api.LINES[lid],), api.LINE_AT[lid][2]
    who, text, _ticks = story.LINES[lid]
    assert not (lid in story.PAGES and lid in story.PAUSE), (lid, 'pauses in a line of several pages')
    return who, text, story.PAGES.get(lid) or (text,), story.hold(lid)


def pages(lid):
    """[(text, first tick)] of line lid: api.LINE_PAGES one after the other, the time split by their widths"""
    _who, whole, parts, hold = told(lid)
    assert ' '.join(parts) == whole and all('"' not in p and '\\' not in p for p in parts), lid
    ws = [width(p.replace('{p}', 'W' * LONGEST), LINE_PX) for p in parts]
    out, acc = [], 0
    for p, w in zip(parts, ws):
        assert w <= WIDEST * OVER, (lid, p, w / OVER, 'too wide: split it in api.LINE_PAGES (the fight) or story.PAGES (tools/talk/story.py)')
        out.append((p, round(hold * acc / sum(ws))))
        acc += w
    return out


def typing(text, pauses=()):
    """the steps of a page, one a tick: how many of its characters stand at full (a), two thirds (b) and one third (c) opacity; s = the sound.
    pauses: ((text before which it waits, ticks), ...): nothing changes in those steps"""
    ends = [i + 1 for i, ch in enumerate(text) if ch != ' ']
    begins = [n + sum(w for before, w in pauses if text.index(before) < i) for n, i in enumerate(ends, 1)]       # the step in which each letter comes
    at = lambda k: ([0] + ends)[sum(b <= k for b in begins)]        # noqa: E731
    return [{'a': at(k - 2), 'b': at(k - 1), 'c': at(k), **({'s': 1} if k in begins and begins.index(k) % 2 == 0 else {})} for k in range(1, begins[-1] + 3)]


def ends(lid):
    """the tick (of its own clock) from which line lid fades out; a line soon followed by another of the same scene stays up until that one replaces it"""
    if lid not in api.LINES:
        return told(lid)[3]
    where, at, hold = api.LINE_AT[lid]
    nxt = [a for i, (w, a, _) in api.LINE_AT.items() if w == where and api.LINES[i] and a > at]
    gap = min(nxt) - at - hold if nxt else None
    return hold + gap + 2 if gap is not None and gap <= KEEP_GAP else hold


# ------------------------------------------------------------------ the text component (storage rlk:talk d; the parts by number)
I = {'ground': 0, 'rule': 1, 'lotus': 2, 'name_shadow': 3, 'name': 4, 'half': 5, 'shadow': 6, 'back': 10, 'line': 11, 'end': 15, 'key_shadow': 16, 'key': 17}
LONGEST = 16                                        # letters of a player's name (ExtraCodecs.PLAYER_NAME)
RUNS = (1.0, 2 / 3, 1 / 3, 0.0)                     # typed, the last two letters, not yet


def colour(part, top, opacity):
    return f'#{RED:02X}{round(255 * opacity):02X}{PART[part] + (8 if top else 0):02X}'


def frame(top, k):
    """[(index, colour)] of the picture at opacity step k (0 .. STEPS)"""
    o = k / STEPS
    out = [(I[p], colour(p, top, o)) for p in ('ground', 'rule', 'lotus', 'name_shadow', 'name')]
    for r, f in enumerate(RUNS):
        out += [(I['shadow'] + r, colour('line_shadow', top, o * f)), (I['line'] + r, colour('line', top, o * f))]
    out += [(I['key_shadow'], colour('line_shadow', top, o)), (I['key'], colour('line', top, o))]
    return sorted(out)


def spell(name):
    nw = width(name, NAME_PX) + NAME_TRACK * (len(name) - 1)
    return space(-(nw // 2)) + space(NAME_TRACK).join(name) + space(-(nw - nw // 2))


def emblem(who):
    return space(-LOTUS_W * OVER // 2) + (LOTUS if who == 'hr' else GEM) + space(-(LOTUS_W * OVER // 2 + OVER))


def keycap(name):
    g, w, _h, _a = KEYS[name]
    return space(-w * OVER // 2) + g + space(-(w * OVER // 2 + OVER))


def picture():
    spelled = spell(api.LINE_NAME)
    carrier = CARRIER + space(-5 * OVER)
    lotus = emblem('hr')
    text = {I['ground']: carrier, I['rule']: carrier, I['lotus']: lotus, I['name_shadow']: spelled, I['name']: spelled}
    cols = dict(frame(False, 0))
    parts = []
    for i in range(max(I.values()) + 1):
        font = 'rlk:talk_n' if i in (I['name_shadow'], I['name']) else 'rlk:talk'
        parts.append(f'{{text:"{text.get(i, "")}",font:"{font}",color:"{cols.get(i, "#FFFFFF")}"}}')
    return '{text:"",font:"rlk:talk",shadow_color:0,extra:[' + ','.join(parts) + ']}'


# ------------------------------------------------------------------ functions
NS = 'rlk:view/talk/'
HEAD = '# (tools/build_dialogue.py 가 만든다)'
D = 'data modify storage rlk:talk d.extra'


def written(q):
    return ','.join('{' + ','.join(f'{k}:{v}' for k, v in s.items()) + '}' for s in q)


def named(number, lid, j, text, start, stop):
    """the functions of a page with the player's name in it: the text and its place from the name (view/talk/name/set), the typing by its number of letters"""
    w = width(text.replace('{p}', ''), LINE_PX)
    at = lambda n: typing(text.replace('{p}', 'W' * n), story.PAUSE.get(lid, ()))             # noqa: E731
    assert start + len(at(LONGEST)) + 8 <= stop, (lid, text, 'too short on the screen')
    return {f'p/{number}': [f'# 대사 {lid} 의 {j + 1}쪽: 「{text}」 ({{p}} = 플레이어의 이름; 그 밖의 너비 {w / OVER:g})', f'function {NS}p/{number}_t with storage rlk:talk nm',
                            *[f'execute if score #tkL sk matches {n} run data modify storage rlk:talk l.q set value [{written(at(n))}]' for n in range(1, LONGEST + 1)],
                            'scoreboard players set #tkN sk -1', f'scoreboard players set #tkI sk {number + 1}'],
            f'p/{number}_t': ['# (매크로 n 이름, lh · lb · le 이름의 폭만큼의 빈칸)', f'$data modify storage rlk:talk l set value {{t:"{text.replace("{p}", "$(n)")}",q:[]}}',
                              f'${D}[{I["half"]}].text set value "{space(-(w // 2))}$(lh)"', f'${D}[{I["back"]}].text set value "{space(-w)}$(lb)"',
                              f'${D}[{I["end"]}].text set value "{space(-(w - w // 2))}$(le)"']}


def functions():
    out = {}
    lines = [i for i in sorted(api.LINES) if api.LINES[i]] + sorted(story.LINES)
    letters = [chr(c) for c in range(33, 127) if chr(c) not in '"\\']          # what a name can be made of (an account's: A-Z a-z 0-9 _)
    out['load'] = [f'# 대사 표시의 준비(rlk:load): 떠 있던 것을 지우고, 빈 그림을 저장소 rlk:talk def 에 둔다. d = 지금 그림, l = 지금 쪽(t 글, q 남은 단계) {HEAD}',
                   f'function {NS}off', 'data remove storage rlk:talk l', 'data remove storage rlk:talk d',
                   f'data modify storage rlk:talk def set value {picture()}',
                   '# 말하는 이: who.<이름표> = 가운데에 놓이는 글자열, em.<이름표> = 줄 가운데의 무늬. who.me 는 플레이어의 이름(name/get 이 적는다: 지우지 않는다)',
                   *[f'data modify storage rlk:talk who.{k} set value "{spell(v)}"' for k, v in story.WHO.items() if v],
                   *[f'data modify storage rlk:talk em.{k} set value "{emblem(k)}"' for k in story.WHO],
                   '# 플레이어 이름의 재료: adv = 글자마다의 폭 [줄, 이름표], neg = 빈칸의 글자(h: 64 씩, l: 1 씩, 1/10 단위)',
                   'data modify storage rlk:talk adv set value {' + ','.join(f'"{c}":[{width(c, LINE_PX)},{width(c, NAME_PX)}]' for c in letters) + '}',
                   'data modify storage rlk:talk neg set value {h:[' + ','.join(f'"{space(-64 * i)}"' for i in range(48)) + '],l:[' + ','.join(f'"{space(-i)}"' for i in range(64)) + ']}',
                   f'execute if entity @a[tag=player,limit=1] as @a[tag=player,limit=1] at @s run function {NS}name/get']
    out['name/get'] = ['# (@s = 플레이어, at @s) 플레이어의 이름을 저장소로: 글 표시(text_display)가 선택자를 풀면 그 글의 insertion 이 이름이다(팀의 머리말과 상관없다)',
                       f'execute summon minecraft:text_display run function {NS}name/read', f'execute if data storage rlk:talk nm.raw run function {NS}name/set']
    out['name/read'] = ['data modify entity @s text set value {selector:"@a[tag=player,limit=1]"}', 'data modify storage rlk:talk nm.raw set from entity @s text.insertion', 'kill @s']
    out['name/set'] = ['# nm.raw 에서: nm.n 이름 · #tkL 글자 수 · 줄에서의 폭의 빈칸 nm.lh(-반) nm.lb(-전부) nm.le(-나머지 반) · who.me 이름표의 글자열',
                       'data modify storage rlk:talk nm.n set value ""', 'data modify storage rlk:talk nm.s set value ""',
                       *[f'scoreboard players set {v} sk 0' for v in ('#tkL', '#tkW')], f'scoreboard players set #tkX sk {-NAME_TRACK}',
                       'execute store result score #tkY sk run data get storage rlk:talk nm.raw']
    for i in range(LONGEST):
        out['name/set'] += [f'execute if score #tkY sk matches {i + 1}.. run data modify storage rlk:talk nm.c set string storage rlk:talk nm.raw {i} {i + 1}',
                            f'execute if score #tkY sk matches {i + 1}.. run function {NS}name/add with storage rlk:talk nm']
    out['name/set'] += ['scoreboard players set #tkC sk 64', 'scoreboard players set #tkD sk 2']
    for key, src, how in (('lb', '#tkW', 'all'), ('lh', '#tkW', 'half'), ('le', '#tkW', 'rest'), ('sh', '#tkX', 'half'), ('se', '#tkX', 'rest')):
        cmds = [f'scoreboard players operation #tkM sk = {src} sk']
        if how != 'all':
            cmds.append('scoreboard players operation #tkM sk /= #tkD sk')
        if how == 'rest':
            cmds += ['scoreboard players operation #tkM sk *= #tkMinus sk', f'scoreboard players operation #tkM sk += {src} sk']
        if key == 'se':
            cmds.append(f'scoreboard players add #tkM sk {NAME_TRACK}')
        cmds += ['scoreboard players operation #tkH sk = #tkM sk', 'scoreboard players operation #tkH sk /= #tkC sk', 'scoreboard players operation #tkM sk %= #tkC sk',
                 'execute store result storage rlk:talk nm.h int 1 run scoreboard players get #tkH sk', 'execute store result storage rlk:talk nm.l int 1 run scoreboard players get #tkM sk',
                 f'data modify storage rlk:talk nm.k set value "{key}"', f'function {NS}name/gap with storage rlk:talk nm', f'function {NS}name/join with storage rlk:talk nm']
        out['name/set'] += cmds
    out['name/set'].insert(1, 'scoreboard players set #tkMinus sk -1')
    out['name/set'].append(f'function {NS}name/tag with storage rlk:talk nm')
    out['name/add'] = ['# (매크로 n, s, c) 글자 하나를 잇는다. 이름에 있을 수 없는 글자면(adv 에 없음) 건너뛴다',
                       '$execute unless data storage rlk:talk adv."$(c)" run return 0',
                       '$data modify storage rlk:talk nm.n set value "$(n)$(c)"', f'$data modify storage rlk:talk nm.s set value "$(s)$(c){space(NAME_TRACK)}"',
                       '$execute store result score #tkZ sk run data get storage rlk:talk adv."$(c)"[0]', 'scoreboard players operation #tkW sk += #tkZ sk',
                       '$execute store result score #tkZ sk run data get storage rlk:talk adv."$(c)"[1]', 'scoreboard players operation #tkX sk += #tkZ sk',
                       f'scoreboard players add #tkX sk {NAME_TRACK}', 'scoreboard players add #tkL sk 1']
    out['name/gap'] = ['$data modify storage rlk:talk nm.a set from storage rlk:talk neg.h[$(h)]', '$data modify storage rlk:talk nm.b set from storage rlk:talk neg.l[$(l)]']
    out['name/join'] = ['$data modify storage rlk:talk nm.$(k) set value "$(a)$(b)"']
    out['name/tag'] = ['$data modify storage rlk:talk who.me set value "$(sh)$(s)$(se)"']
    out['end'] = ['# 떠 있는 줄을 지금부터 흐려지게 한다(키를 누른 뒤 등)', 'execute if score #tkA sk matches 1 if score #tkE sk > #tkT sk run scoreboard players operation #tkE sk = #tkT sk']
    out['key/space'] = ['# 글 없이 스페이스 키의 그림만(누를 때까지). 없앨 때: view/talk/end(흐려짐) 또는 view/talk/off(바로)',
                        'scoreboard players set #tkA sk 0', f'function {NS}on', 'data remove storage rlk:talk l',
                        *[f'{D}[{i}].text set value ""' for i in range(5)],
                        *[f'{D}[{I[k]}].text set value "{keycap("space")}"' for k in ('key_shadow', 'key')],
                        'scoreboard players set #tkK sk 1', 'scoreboard players set #tkT sk 0', 'scoreboard players set #tkE sk 1000000', 'scoreboard players set #tkN sk -1']
    out['on'] = ['# 그림을 연다. 자리(#tkP sk): 컷신(hudHold 1~)에서는 0 = 화면 아래, 전투 중에는 1 = 홍련의 체력바 아래. 같은 자리에 이미 떠 있으면 그대로 이어 쓴다',
                 'scoreboard players set #tkQ sk 1',
                 'execute if entity @a[tag=player,scores={hudHold=1..}] run scoreboard players set #tkQ sk 0',
                 '# (그림이 키뿐이던 것이면 새로 연다)', 'execute if score #tkK sk matches 1 run scoreboard players set #tkA sk 0', 'scoreboard players set #tkK sk 0',
                 'execute if score #tkA sk matches 1 if score #tkP sk = #tkQ sk run return 0',
                 'scoreboard players operation #tkP sk = #tkQ sk',
                 'data modify storage rlk:talk d set from storage rlk:talk def',
                 'scoreboard players set #tkF sk 0', 'scoreboard players set #tkA sk 1']
    number, second = 0, []
    for lid in lines:
        ps = pages(lid)
        who, whole, _parts, hold = told(lid)
        where = '{} {}틱'.format(*api.LINE_AT[lid][:2]) if lid in api.LINES else story.WHO[who] or '플레이어'
        first = number + 1
        out[f'l/{lid}'] = [f'# 대사 {lid} ({where}, {hold}틱 동안): 「{whole}」 {HEAD}',
                           f'function {NS}on', *[f'{D}[{I[k]}].text set from storage rlk:talk {src}.{who}' for k, src in (('name_shadow', 'who'), ('name', 'who'), ('lotus', 'em'))],
                           *[f'{D}[{I[k]}].text set value "{keycap(story.KEYS[lid]) if lid in story.KEYS else ""}"' for k in ('key_shadow', 'key')], 'scoreboard players set #tkT sk 0', f'scoreboard players set #tkE sk {ends(lid)}', f'function {NS}p/{first}']
        for j, (text, start) in enumerate(ps):
            number += 1
            stop = ps[j + 1][1] if j + 1 < len(ps) else hold
            if '{p}' in text:
                out |= named(number, lid, j, text, start, stop)
                if j:
                    second.append(number)
                continue
            w = width(text, LINE_PX)
            q = typing(text, story.PAUSE.get(lid, ()))
            assert start + len(q) + 8 <= stop, (lid, text, 'too short on the screen')
            out[f'p/{number}'] = [f'# 대사 {lid} 의 {j + 1}쪽: 「{text}」 (너비 {w / OVER:g})',
                                  f'data modify storage rlk:talk l set value {{t:"{text}",q:[{written(q)}]}}',
                                  f'{D}[{I["half"]}].text set value "{space(-(w // 2))}"', f'{D}[{I["back"]}].text set value "{space(-w)}"',
                                  f'{D}[{I["end"]}].text set value "{space(-(w - w // 2))}"',
                                  f'scoreboard players set #tkN sk {ps[j + 1][1] if j + 1 < len(ps) else -1}', f'scoreboard players set #tkI sk {number + 1}']
            if j:
                second.append(number)
    out['next'] = ['# 다음 쪽', *[f'execute if score #tkI sk matches {n} run return run function {NS}p/{n}' for n in second]]
    out['tick'] = [
        f'# (@s = 플레이어, at @s) 떠 있는 대사의 한 틱: rlk:tick 이 #tkA sk 가 1 인 동안 부른다(mboss/main 뒤). #tkT 틱 · #tkE 사라지기 시작하는 틱 · #tkF 진하기 0..{STEPS} · #tkR 보낸 뒤의 틱',
        '# 쓰러짐 · 사망 공간, 전투 중의 대사가 떠 있는데 컷신이 시작됨: 바로 지운다',
        f'execute if score @s dead matches 1 run return run function {NS}off',
        f'execute if score @s dthP matches 2.. run return run function {NS}off',
        f'execute if score #tkP sk matches 1 if score @s hudHold matches 1.. run return run function {NS}off',
        '# 컷신이 먼저 끝남: 그때부터 사라진다',
        'execute if score #tkP sk matches 0 unless score @s hudHold matches 1.. if score #tkE sk > #tkT sk run scoreboard players operation #tkE sk = #tkT sk',
        'scoreboard players set #tkS sk 0',
        f'execute if score #tkT sk = #tkN sk run function {NS}next',
        f'execute if data storage rlk:talk l.q[0] run function {NS}type',
        f'execute if score #tkT sk < #tkE sk if score #tkF sk matches ..{STEPS - 1} run function {NS}up',
        f'execute if score #tkT sk >= #tkE sk run scoreboard players remove #tkF sk 1',
        f'execute if score #tkF sk matches ..0 run return run function {NS}off',
        f'execute if score #tkT sk >= #tkE sk run function {NS}frame',
        'scoreboard players add #tkT sk 1', 'scoreboard players add #tkR sk 1',
        '# 액션바는 60틱 뒤에 흐려진다: 바뀐 틱과 10틱마다 보낸다',
        f'execute if score #tkS sk matches 0 if score #tkR sk matches ..9 run return 0',
        f'function {NS}send']
    out['type'] = ['# 글자 한 단계', f'execute if data storage rlk:talk l.q[0].s run {SND}', f'function {NS}cut with storage rlk:talk l.q[0]',
                   'data remove storage rlk:talk l.q[0]', 'scoreboard players set #tkS sk 1']
    cut = ['# (매크로 a, b, c = 글자 수) 글을 넷으로 나눈다: 다 뜬 글자 · 2/3 · 1/3 · 아직(투명)']
    for r, (a, b) in enumerate((('0', '$(a)'), ('$(a)', '$(b)'), ('$(b)', '$(c)'), ('$(c)', ''))):
        cut.append(f'${D}[{I["line"] + r}].text set string storage rlk:talk l.t {a} {b}'.rstrip())
    cut += [f'{D}[{I["shadow"] + r}].text set from storage rlk:talk d.extra[{I["line"] + r}].text' for r in range(len(RUNS))]
    out['cut'] = cut
    out['up'] = ['scoreboard players add #tkF sk 1', f'function {NS}frame']
    out['frame'] = ['# 진하기 #tkF 의 색으로', 'scoreboard players set #tkS sk 1',
                    *[f'execute if score #tkP sk matches {p} if score #tkF sk matches {k} run return run function {NS}f/{p}_{k}' for p in (0, 1) for k in range(1, STEPS + 1)]]
    for p in (0, 1):
        for k in range(1, STEPS + 1):
            out[f'f/{p}_{k}'] = [f'# 자리 {p}({"화면 아래" if not p else "체력바 아래"}), 진하기 {k}/{STEPS}', *[f'{D}[{i}].color set value "{c}"' for i, c in frame(bool(p), k)]]
    out['send'] = ['# (@s = 플레이어) 보낸다: 컷신에서는 대사만, 전투 중에는 HUD 와 한 줄로(player/hud/send)', 'scoreboard players set #tkR sk 0',
                   'execute if score @s hudHold matches 1.. run return run title @s actionbar {nbt:"d",storage:"rlk:talk",interpret:true}',
                   'function rlk:player/hud/send']
    out['off'] = ['# 떠 있는 대사를 바로 지운다(건너뛰기 · 정리 · 사망 · /reload · 제거). 없으면 아무 일도 없다',
                  'execute unless score #tkA sk matches 1 run return 0', 'scoreboard players set #tkA sk 0', 'data remove storage rlk:talk l',
                  f'execute as @a[tag=player] run function {NS}blank']
    out['blank'] = ['# (@s = 플레이어) 컷신 · 사망 공간에서는 빈 줄, 아니면 HUD 만', 'execute if score @s hudHold matches 1.. run return run title @s actionbar ""',
                    'execute if score @s dthP matches 2.. run return run title @s actionbar ""', 'function rlk:player/hud/send']
    return out


# ------------------------------------------------------------------ resource pack
def png(w, h, rgba):
    raw = b''.join(b'\0' + bytes(rgba[y * w * 4:(y + 1) * w * 4]) for y in range(h))

    def chunk(kind, data):
        return struct.pack('>I', len(data)) + kind + data + struct.pack('>I', zlib.crc32(kind + data))
    return b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 6, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(raw, 9)) + chunk(b'IEND', b'')


def lotus_picture():
    """the lotus: seven petals from one foot, dark red at the foot, light red at the tips, thin gaps between them (RGBA bytes, w, h)"""
    import math

    import numpy as np
    ss = 4
    W, H = LOTUS_W * LOTUS_TEX, LOTUS_H * LOTUS_TEX
    w, h = LOTUS_BOX                                            # in the middle of the cell
    n = LOTUS_TEX * ss
    ys, xs = np.mgrid[0:LOTUS_H * n, 0:LOTUS_W * n]
    x, y = (xs + .5) / n - LOTUS_W / 2, (ys + .5) / n - (LOTUS_H - h) / 2
    foot, long_ = h * .90, h * .86
    mask = np.zeros(x.shape, bool)
    t = np.linspace(0, 1, 40)
    for angle, length, wide in ((80, .70, .27), (-80, .70, .27), (52, .86, .33), (-52, .86, .33), (25, .95, .36), (-25, .95, .36), (0, 1.0, .40)):
        side = wide * long_ / 2 * np.sin(np.pi * t ** .62) * (1 - t * .15)
        px, py = np.concatenate([side, -side[::-1]]), np.concatenate([-length * long_ * t, -length * long_ * t[::-1]])
        r = math.radians(angle)
        px, py = px * math.cos(r) - py * math.sin(r), foot + px * math.sin(r) + py * math.cos(r)
        inside, near = np.zeros(x.shape, bool), np.full(x.shape, 1e9)
        for (x0, y0), (x1, y1) in zip(zip(px, py), zip(np.roll(px, -1), np.roll(py, -1))):
            hit = (y >= min(y0, y1)) & (y < max(y0, y1))
            if y0 != y1:
                inside ^= hit & (x < x0 + (y - y0) * (x1 - x0) / (y1 - y0))
            dx, dy = x1 - x0, y1 - y0
            u = np.clip(((x - x0) * dx + (y - y0) * dy) / max(dx * dx + dy * dy, 1e-12), 0, 1)
            near = np.minimum(near, np.hypot(x - x0 - u * dx, y - y0 - u * dy))
        mask &= ~(near < h * .0275)                              # the gap around this petal, cut out of those behind it
        mask |= inside
    q = np.clip(np.hypot(x / (w / 2), 1 - y / h), 0, 1)[..., None]
    rgb = np.array((150., 22, 40)) * (1 - q) + np.array((236., 92, 100)) * q
    a = mask.astype(float)[..., None]
    box = lambda v: v.reshape(H, ss, W, ss, -1).mean((1, 3))    # noqa: E731
    al = box(a)
    col = box(rgb * a) / np.maximum(al, 1e-6)
    out = np.concatenate([np.where(al > 0, col, rgb.reshape(H, ss, W, ss, 3).mean((1, 3))), al * 255], 2)
    out[-1, -1, 3] = max(out[-1, -1, 3], 1)                     # (the last column carries a pixel: the advance is the whole cell)
    return np.rint(out).astype(np.uint8).tobytes(), W, H


def gem_picture():
    """a small lozenge in the lotus' cell, for whoever is not 홍련 (RGBA bytes, w, h)"""
    import numpy as np
    W, H, ss = LOTUS_W * LOTUS_TEX, LOTUS_H * LOTUS_TEX, 4
    ys, xs = np.mgrid[0:H * ss, 0:W * ss]
    x, y = (xs + .5) / (LOTUS_TEX * ss) - LOTUS_W / 2, (ys + .5) / (LOTUS_TEX * ss) - LOTUS_UP          # LOTUS_UP: the rule's height in the cell
    d = np.abs(x) / 2.3 + np.abs(y) / 2.3
    a = (((d < 1) & (d > .72)) | (d < .42)).reshape(H, ss, W, ss).mean((1, 3)) * 255
    a[-1, -1] = max(a[-1, -1], 1)
    out = np.dstack([np.broadcast_to(np.array((246., 214, 142)), (H, W, 3)), a])
    return np.rint(out).astype(np.uint8).tobytes(), W, H


def key_picture():
    """the space bar as a key cap: a hairline and the word of the skip prompt (build_skip.word), white; OVER texels a unit"""
    import numpy as np

    import build_skip
    w, h = KEYS['space'][1] * OVER, KEYS['space'][2] * OVER
    word = np.frombuffer(build_skip.word(), np.uint8).reshape(build_skip.TEX_H, build_skip.TEX_W, 4)[..., 3] / 255.0
    tw, th = 160, 32                                            # the word in the cap: 16 x 3.2 units
    sy, sx = (np.arange(th * 4) + .5) * build_skip.TEX_H / (th * 4), (np.arange(tw * 4) + .5) * build_skip.TEX_W / (tw * 4)
    small = word[sy.astype(int)][:, sx.astype(int)].reshape(th, 4, tw, 4).mean((1, 3))
    ys, xs = np.mgrid[0:h * 4, 0:w * 4]
    x, y = np.abs((xs + .5) / 4 - w / 2), np.abs((ys + .5) / 4 - h / 2)
    ring = lambda m, r: np.hypot(np.maximum(x - (w / 2 - m - r), 0), np.maximum(y - (h / 2 - m - r), 0)) <= r       # noqa: E731
    a = (ring(4, 14) & ~ring(11, 8)).reshape(h, 4, w, 4).mean((1, 3))
    a[(h - th) // 2:(h + th) // 2, (w - tw) // 2:(w + tw) // 2] = np.maximum(a[(h - th) // 2:(h + th) // 2, (w - tw) // 2:(w + tw) // 2], small)
    a = np.rint(a * 255).astype(np.uint8)
    a[-1, -1] = max(a[-1, -1], 1)
    return np.dstack([np.full((h, w, 3), 255, np.uint8), a]).tobytes(), w, h


def fonts():
    spaces = {'type': 'space', 'advances': {**{chr(BACK_CP + i): -(1 << i) / OVER for i in range(BITS)}, **{chr(FORTH_CP + i): (1 << i) / OVER for i in range(BITS)}}}

    def ttf(size):
        return {'type': 'ttf', 'file': 'rlk:talk.ttf', 'size': size, 'oversample': OVER, 'shift': [0.0, 0.0]}
    pictures = [{'type': 'bitmap', 'file': 'rlk:font/talk/carrier.png', 'height': 4, 'ascent': 4, 'chars': [CARRIER]},
                {'type': 'bitmap', 'file': 'rlk:font/talk/lotus.png', 'height': LOTUS_H, 'ascent': LOTUS_H, 'chars': [LOTUS]},
                {'type': 'bitmap', 'file': 'rlk:font/talk/gem.png', 'height': LOTUS_H, 'ascent': LOTUS_H, 'chars': [GEM]},
                *[{'type': 'bitmap', 'file': 'rlk:font/talk/key_space.png', 'height': h, 'ascent': a, 'chars': [g]} for g, _w, h, a in KEYS.values()]]
    return {'talk': {'providers': [spaces, *pictures, ttf(LINE_SIZE)]}, 'talk_n': {'providers': [spaces, ttf(NAME_SIZE)]}}


def put(path, data):
    data = data if isinstance(data, bytes) else data.encode('utf-8')
    if path.exists() and path.read_bytes() == data:
        return 0
    path.parent.mkdir(parents=True, exist_ok=True)
    new = path.with_name(path.name + '.new')                  # (whoever reads it meanwhile gets the old one or the new one)
    new.write_bytes(data)
    os.replace(new, path)
    return 1


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--datapack', type=Path, default=ROOT)
    ap.add_argument('--resourcepack', type=Path)
    a = ap.parse_args()
    base = a.datapack / 'data/rlk/function/view/talk'
    out = functions() if any(api.LINES.values()) else {}
    n = sum(put(base / f'{k}.mcfunction', '\n'.join(v) + '\n') for k, v in out.items())
    old = [f for f in base.rglob('*.mcfunction') if str(f.relative_to(base))[:-len('.mcfunction')] not in out] if base.exists() else []
    for f in old:
        f.unlink()
    print(f'view/talk: {len(out)} functions, {n} written, {len(old)} removed')
    if a.resourcepack:
        rp = a.resourcepack
        assert (rp / 'pack.mcmeta').exists(), rp
        n = 0
        for name, j in fonts().items():
            n += put(rp / f'assets/rlk/font/{name}.json', json.dumps(j, ensure_ascii=True, indent=1) + '\n')
        n += put(rp / 'assets/rlk/font/talk.ttf', (TALK / 'talk.ttf').read_bytes())
        n += put(rp / 'LICENSE_talk_font.txt', 'assets/rlk/font/talk.ttf = Noto Sans KR SemiBold, reduced to the characters this game can use.\n\n' + (TALK / 'OFL.txt').read_text(encoding='utf-8'))
        data, w, h = lotus_picture()
        n += put(rp / 'assets/rlk/textures/font/talk/lotus.png', png(w, h, data))
        for file, (data, w, h) in (('gem', gem_picture()), ('key_space', key_picture())):
            n += put(rp / f'assets/rlk/textures/font/talk/{file}.png', png(w, h, data))
        n += put(rp / 'assets/rlk/textures/font/talk/carrier.png', png(4, 4, bytes((255, 255, 255, 1)) * 16))
        print(f'resource pack: {n} files written (the shader: build_player_hud.py)')


if __name__ == '__main__':
    main()
