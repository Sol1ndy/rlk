"""test_talk.py [<pack>] [<unpacked resource pack>]: 홍련의 대사 표시 (tools/build_dialogue.py; README 7절 게이트 8). 팩은 읽기만 한다.
액션바에 보낸 글을 클라이언트처럼 풀어 틱마다 무엇이 보이는지 본다: 글자 · 이름 · 진하기 · 자리 · 너비. 진짜 화면은 tools/dev/client."""
import copy, json, re, sys
RP = sys.argv[2] if len(sys.argv) > 2 else None
sys.argv = sys.argv[:2]
from full import *
sys.path.insert(0, str(DP / 'tools'))
import build_dialogue as B
from mboss_scarlet import api
OK = []; FN = DP / 'data/rlk/function'
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i)
def code(f): return [l for l in (FN / (f + '.mcfunction')).read_text(encoding='utf-8').split('\n') if l.strip() and l[0] != '#']
SAID = [i for i in sorted(api.LINES) if api.LINES[i]]

# ---------------------------------------------------------------- 정적
want = {f'view/talk/{k}': '\n'.join(v) + '\n' for k, v in B.functions().items()}
have = {p.relative_to(FN).as_posix()[:-len('.mcfunction')]: p.read_text(encoding='utf-8') for p in (FN / 'view/talk').rglob('*.mcfunction')}
ck('static: view/talk/** is what the generator writes', have == want, sorted(k for k in set(have) | set(want) if have.get(k) != want.get(k))[:4])
texts = {i: [re.search(r'\{t:"([^"]*)"', l).group(1) for n in range(1, 99) if f'view/talk/p/{n}' in have and re.match(rf'# 대사 {i} 의', have[f'view/talk/p/{n}']) for l in have[f'view/talk/p/{n}'].split('\n') if '{t:"' in l] for i in SAID}
ck('static: every line verbatim, its pages in order', all(' '.join(texts[i]) == api.LINES[i] for i in SAID), [i for i in SAID if ' '.join(texts[i]) != api.LINES[i]])
names = re.findall(r'text:"([^"]*)",font:"rlk:talk_n"', have['view/talk/load'])
ck('static: the name over every line is api.LINE_NAME', len(names) == 2 and all(''.join(c for c in n if not 0xE000 <= ord(c) <= 0xF8FF) == api.LINE_NAME for n in names))
ck('static: rlk:tick calls it while a line is up, after the boss and the camera', next(i for i, l in enumerate(TICK) if 'view/talk/tick' in l) > next(i for i, l in enumerate(TICK) if 'mboss/cam/release' in l and 'unless score' in l) and any('if score #tkA sk matches 1' in l for l in TICK if 'view/talk/tick' in l))
ck('static: the kit\'s fx/hud/line {id} starts a line, fx/hud/clear takes it off (her module calls only these)', code('boss/scarlet/fx/hud/line') == ['$function rlk:view/talk/l/$(id)'] and 'function rlk:view/talk/off' in code('boss/scarlet/fx/hud/clear') and api.K.hud('line', id=3) == 'function rlk:boss/scarlet/fx/hud/line {id:3}')
ck('static: load prepares it after the objective sk, uninstall removes the storage', code('load').index('function rlk:view/talk/load') > code('load').index('function rlk:player/sk/load') and all(f'data remove storage rlk:talk {k}' in code('uninstall') for k in ('def', 'd', 'l')))
if RP:
    from pathlib import Path
    font = {n: json.loads((Path(RP) / f'assets/rlk/font/{n}.json').read_text(encoding='utf-8')) for n in ('talk', 'talk_n')}
    ck('resource pack: the two fonts, the letters, the pictures and the licence are the generator\'s', font == json.loads(json.dumps(B.fonts())) and all((Path(RP) / f).exists() for f in ('assets/rlk/font/talk.ttf', 'assets/rlk/textures/font/talk/lotus.png', 'assets/rlk/textures/font/talk/carrier.png', 'LICENSE_talk_font.txt')))
    sh = (Path(RP) / 'assets/minecraft/shaders/core/text.vsh').read_text(), (Path(RP) / 'assets/minecraft/shaders/core/text.fsh').read_text()
    ck('resource pack: core/text carries the parts of the lines', B.VSH_MAIN in sh[0] and B.VSH_DECL in sh[0] and B.FSH_DECL in sh[1] and B.FSH_MAIN in sh[1] and 'TALK_' not in sh[0] + sh[1])

# ---------------------------------------------------------------- 화면: 보낸 글을 클라이언트처럼 (바뀌지 않으면 60틱, 마지막 20틱은 흐려진다)
s, pl = begin(); me = ('e', pl.id)
def ctx(): return Ctx(pl, tuple(pl.pos), tuple(pl.rot))
def P(o, v=None): return s.sc(me, o) if v is None else s.setsc(me, o, v)
class Titles(list):
    def append(self, x): super().append((*x, copy.deepcopy(s.storage.get('rlk:talk', {}).get('d'))))
s.titles = Titles()
s.call('rlk:player/hud/def', C0); s.call('rlk:view/talk/load', C0)
LINE_TICK = next(l for l in TICK if 'view/talk/tick' in l)
SPACE = {c: w for p in B.fonts()['talk']['providers'] if p['type'] == 'space' for c, w in p['advances'].items()}
def adv(c, font):
    if c in SPACE: return SPACE[c]
    if c == B.CARRIER: return 5
    if c == B.LOTUS: return B.LOTUS_W + 1
    return B.width(c, B.NAME_PX if font.endswith('_n') else B.LINE_PX) / B.OVER
def picture(d):
    """{part: [(text, x of its start, opacity, top place)]} and the net advance of the whole"""
    x, out, back = 0.0, {}, {v: k for k, v in B.PART.items()}
    for e in d['extra']:
        m = re.fullmatch(r'#FC([0-9A-F]{2})([0-9A-F]{2})', e['color']); t = e['text']; w0 = x; first = None
        for c in t:
            if first is None and c not in SPACE: first = x
            x += adv(c, e['font'])
        if m:
            b = int(m[2], 16); seen = ''.join(c for c in t if c not in SPACE)
            out.setdefault(back[b % 8], []).append((seen, w0 if first is None else first, int(m[1], 16) / 255, b >= 8))
        else: assert not t or all(c in SPACE for c in t), e
    return out, x
def step(scene, before=None, after=None):
    """one tick in the order of rlk:tick: the HUD, the scene (which holds the HUD and may start a line), the line"""
    s.t += 1; n = len(s.titles)
    s.call('rlk:player/hud/tick', ctx())
    if scene: P('hudHold', 2)
    if before: before()
    s.cmd(split(LINE_TICK), C0)
    return s.titles[n:]
bar = dict(t=-99, d=None, hud=False)
def look(sent):
    """what the action bar shows after this tick's packets: (picture or None, with the HUD)"""
    for t, c, d in sent:
        if ' actionbar ' not in c: continue
        k = c.split(' actionbar ', 1)[1]
        talk = 'rlk:talk' in k
        bar.update(t=t, d=picture(d) if talk else None, hud='rlk:hud' in k)
    if s.t - bar['t'] >= 60: bar.update(d=None, hud=False)
    return bar['d'], bar['hud'], s.t - bar['t']
def start(i): return lambda: s.call(f'rlk:view/talk/l/{i}', C0)
def clear(): s.call('rlk:view/talk/off', C0)
def run(scene, T, at, other=None):
    """T ticks; at = {tick: line id}; other = {tick: function}. Returns per tick the picture"""
    out = []
    for k in range(T):
        def go(k=k):
            if k in at: start(at[k])()
            if other and k in other: other[k]()
        out.append(look(step(scene(k) if callable(scene) else scene, go)))
    return out
def full(p, kind='line'): return ''.join(t for t, _x, o, _top in p[0].get(kind, []) if o > .99)
def block(p): return p[0]['name'][0][2] if p else 0.0             # the block's opacity
def ready():
    s.call('rlk:view/talk/off', C0); P('hudHold', 0); P('dead', 0); P('dthP', 0); s.titles.clear(); bar.update(t=-99, d=None, hud=False)
    for _ in range(12): look(step(False))

bad, net, gone, sent_gap = [], [], [], []
for i in SAID:
    where, at, hold = api.LINE_AT[i]; scene = where != 'a6'; ready()
    if scene: run(True, 3, {})
    o = run(scene, hold + 40, {0: i}); pages = B.pages(i); pics = [p for p, _h, _a in o]
    net += [i for p in pics if p and abs(p[1]) > 1e-9]
    seen0 = pics[0] and [r for r in pics[0][0]['line'] if r[2] > 0 and r[0]]
    if not seen0 or seen0[0][0] != pages[0][0][0]: bad.append((i, 'the first letter is not there in the first tick', seen0))
    for j, (text, t0) in enumerate(pages):
        t1 = pages[j + 1][1] if j + 1 < len(pages) else hold; w = B.width(text, B.LINE_PX) / B.OVER
        rows = [(k, pics[k]) for k in range(t0, t1)]
        if any(not p or ''.join(r[0] for r in p[0]['line']) != text for k, p in rows): bad.append((i, j, 'the letters', [(k, p and [r[0] for r in p[0]['line']]) for k, p in rows if not p or ''.join(r[0] for r in p[0]['line']) != text][:3])); continue
        if any(abs(p[0]['line'][0][1] + w / 2) > .13 for k, p in rows): bad.append((i, j, 'not in the middle', rows[0][1][0]['line'][0][1], w))
        lens = [len(full(p)) for k, p in rows]
        if any(b < a for a, b in zip(lens, lens[1:])) or lens[-1] != len(text): bad.append((i, j, 'letters', lens))
        n = len([c for c in text if c != ' '])
        if next(k for k, p in rows if full(p) == text) - t0 > n + 2: bad.append((i, j, 'typed too slowly'))
        if any(p[0]['line_shadow'][r][0] != p[0]['line'][r][0] or abs(p[0]['line_shadow'][r][2] - p[0]['line'][r][2]) > 1e-9 for k, p in rows for r in range(4)): bad.append((i, j, 'the shadow is another text'))
    if [round(block(p), 2) for p in pics[:4]] != [.25, .5, .75, 1.0] or any(block(p) < 1 for p in pics[3:hold]): bad.append((i, 'the block fades', [round(block(p), 2) for p in pics[:6]]))
    if any(p[0]['name'][0][0] != api.LINE_NAME or p[0]['name'][0][3] == scene or p[0]['lotus'][0][0] != B.LOTUS for p in pics if p): bad.append((i, 'name, lotus or place'))
    e = B.ends(i); last = max(k for k, p in enumerate(pics) if p)
    if last != e + B.STEPS - 2 or [round(block(p), 2) for p in pics[e:last + 1]] != [.75, .5, .25]: gone.append((i, e, last))
    if any(a > 10 for _p, _h, a in o[:last]): sent_gap.append(i)
    if not scene and not all(h for _p, h, _a in o): bad.append((i, 'the HUD is away in the fight'))
    if scene and any(h for _p, h, _a in o): bad.append((i, 'the HUD is there in a scene'))
ck(f'every one of the {len(SAID)} lines: typed letter by letter from its first tick, whole at its place in the middle, with her name', not bad, bad[:4])
ck('every part of the picture has a net width of 0', not net, sorted(set(net)))
ck('each line fades out over 3 ticks after its time on the screen', not gone, gone)
ck('sent again within 10 ticks while it stands', not sent_gap, sent_gap)
near = [(a, b) for a, b in zip(SAID, SAID[1:]) if api.LINE_AT[a][0] == api.LINE_AT[b][0] and api.LINE_AT[b][1] - api.LINE_AT[a][1] - api.LINE_AT[a][2] <= B.KEEP_GAP]
for a, b in near:
    ready(); run(True, 3, {}); d = api.LINE_AT[b][1] - api.LINE_AT[a][1]; o = run(True, d + 20, {0: a, d: b}); k = [block(p) for p, _h, _a in o[4:]]
    ck(f'line {b} soon after {a}: the name and the ground stay up between them', min(k) == 1.0 and all(p and ''.join(r[0] for r in p[0]['line']) == api.LINES[b] for p, _h, _a in o[d:]), min(k))
if 12 in SAID:
    ready(); o = run(lambda k: k >= 20, 40, {0: 12}); ck('a scene begins under the fight\'s line: it goes at once', o[19][0] and not any(p for p, _h, _a in o[21:]), [bool(p) for p, _h, _a in o[18:23]])
    ready(); o = run(False, 90, {0: 12}); ck('after the fight\'s line the HUD goes on alone', o[-1][0] is None and o[-1][1], o[-1][1:])
    for ob, v in (('dead', 1), ('dthP', 2)):
        ready(); o = run(False, 40, {0: 12}, {20: lambda: P(ob, v)}); ck(f'{ob} {v}: the line goes at once', o[19][0] and not any(p for p, _h, _a in o[20:]))
sc = next(i for i in SAID if api.LINE_AT[i][0] != 'a6')
ready(); run(True, 3, {}); o = run(True, 40, {0: sc}, {20: clear}); ck('fx/hud/clear (skip, clean-up): the line goes at once', o[19][0] and not any(p for p, _h, _a in o[20:]))
ready(); run(True, 3, {}); o = run(lambda k: k < 20, 60, {0: sc}); ck('a scene ends under its line: it fades out, the HUD comes back', o[19][0] and not any(p for p, _h, _a in o[26:]) and o[-1][1], [round(block(p), 2) for p, _h, _a in o[18:28]])
ready(); run(True, 3, {}); o = run(True, 60, {0: sc}, {20: lambda: s.call('rlk:view/talk/load', C0)}); ck('/reload under a line: it goes, the next one comes as ever', not any(p for p, _h, _a in o[20:]) and run(True, 5, {0: sc})[4][0] is not None)
ready(); n = len(s.titles); s.call('rlk:view/talk/off', C0); ck('off without a line sends nothing', len(s.titles) == n)
# ---------------------------------------------------------------- 입: 말하는 동안 #tkL sk 가 0 ~ 2 로 바뀌고, 말이 끝나거나 끊기면 3(얼굴 그대로)
def mouth(): return s.sc('#tkL', 'sk')
bad = []
for i in SAID:
    ready(); scene = api.LINE_AT[i][0] != 'a6'; m = []; hold = api.LINE_AT[i][2]
    for k in range(hold + 6):
        look(step(scene, start(i) if k == 0 else None)); m.append(mouth())
    said = [k for k, v in enumerate(m) if v != 3]
    if not said or said[0] != 0 or m[-1] != 3 or 2 not in m or 0 not in m: bad.append((i, 'not open and shut, or not done', m))
    elif max(len(list(g)) for v, g in __import__('itertools').groupby(m[:said[-1]]) if v) > 12: bad.append((i, 'stands open'))
    elif said[-1] >= hold: bad.append((i, 'speaks on after the line', said[-1], hold))
ck('her mouth moves from the first tick of every line, open and shut, and is done before the line goes', not bad, bad[:3])
ready(); run(True, 3, {}); run(True, 12, {0: sc}); a = mouth(); clear(); ck('a line cut off (skip, clean-up): the face as it was', a != 3 and mouth() == 3, (a, mouth()))
rig = {k: code(f'boss/scarlet/rig/m/mouth/{k}') for k in ('0', '1', '2', 'off')}
ck('static: the mouth functions of the rig: not in a glowing form, not with her eyes closed, off = the stored face', all(rig[k][0] == 'execute if score @s hrRigForm matches 1.. run return 0' and len(rig[k]) == 3 and 'hrRigFc matches 2' not in ' '.join(rig[k]) for k in '012')
   and len(rig['off']) == 3)
ck('no command of the simulated ticks failed', not s.errors, list(s.errors.items())[:4])
print(f'test_talk: {sum(OK)}/{len(OK)}'); sys.exit(sum(OK) != len(OK))
