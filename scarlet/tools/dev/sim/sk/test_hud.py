"""test_hud.py [<pack>] [<resource pack>]: HUD 의 한 줄(player/hud/**, 저장소 rlk:hud v)을 모든 상태에서 생성기가 그리는 줄(tools/build_player_hud.py 의 state(): --preview 의 그림과
같은 것)과 견준다: 에너지 0 ~ 32 · 베타 판과 버스트 판 · 발동 섬광 · 모자람 깜빡임 · 오버 드라이브의 줄. 바뀐 것이 없으면 아무것도 쓰지 않는지도 본다. 팩은 읽기만 한다.
player/hud/tick 만 돌리고 점수는 시험이 적는다. 마지막 부분만 입력 · 전투와 함께 돈다(numpy 가 있어야 한다). 리소스팩 폴더를 주면 그 글꼴도 본다."""
import json, random, re
from full import *
sys.path.insert(0, str(DP / 'tools'))
import build_player_hud as B
T0 = time.process_time(); OK = []; FN = DP / 'data/rlk/function/player/hud'
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '')
B.gauge_glyphs(); B.panel_glyphs(); B.od_glyphs(); D, V = B.strings(); IX = {p: k for k, p in enumerate(B.PARTS)}

# ---------------------------------------------------------------- 정적
def src(f): return (FN / (f + '.mcfunction')).read_text(encoding='utf-8')
ck('static: def.mcfunction names the parts in the order of the generator', re.search(r'순서: ([^)]*)\)', src('def'))[1] == ' '.join(f'{i} {p}' for i, p in enumerate(B.PARTS)))
USE = dict(arc='arc', arc_set='arc', be_glow='glow', bu_glow='glow', glow_tick='glow', be_set='be_e be_f', bu_set='bu_e bu_f', flash='flash', flash_set='flash', flash_bu='flash', hp='hp_f', hp_set='hp_f', no_tick='be_e',
           no_tick_bu='bu_e bu_f', od='od_e', od_set='od_f od_h', panel_be='rim s1 s2 s3 s4 cost key', panel_bu='rim s1 s2 s3 s4 cost key', sel_set='sel', trail='hp_t', trail_set='hp_t hp_e')
got = {p.stem: sorted({int(x) for x in re.findall(r'\bv\.extra\[(\d+)\]', p.read_text(encoding='utf-8'))}) for p in FN.glob('*.mcfunction')}
bad = {f: n for f, n in got.items() if n != sorted(IX[p] for p in USE.get(f, '').split())}; ck('static: every function writes the parts it is meant to', not bad, bad)
adv = {ch: w for w, ch in B.SP.items()} | {B.CPS[n]: g[0] + 1 for n, g in B.G.items()}
def texts(o): return [o] if isinstance(o, str) else [t for x in (o.values() if isinstance(o, dict) else o) for t in texts(x)]
bad = [t for t in texts(D) + [p['text'] for p in V['extra']] if sum(adv[c] for c in t)]; ck('static: every string ends where it began', not bad, bad[:2])
font = json.loads((Path(RP) / 'assets/rlk/font/sk.json').read_text(encoding='utf-8')) if (RP := next((a for a in sys.argv[2:] if (Path(a) / 'assets').is_dir()), '')) else None
if font:                                                            # with a resource pack behind the pack: its font has every glyph
    have = {c for p in font['providers'] for c in (p['advances'] if p['type'] == 'space' else ''.join(p['chars']))}
    ck('static: the font of the resource pack has every character of the line', {c for t in texts(D) + [p['text'] for p in V['extra']] for c in t} <= have)

# ---------------------------------------------------------------- 세계: 플레이어 하나와 점수
s, pl = begin(); me = ('e', pl.id)
def sk(h, v=None): return (s.sc(h, 'sk') or 0) if v is None else s.setsc(h, 'sk', v)
def P(o, v=None): return (s.sc(me, o) or 0) if v is None else s.setsc(me, o, v)
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
s.setsc('#10', 'tmp', 10); P('hudHold', 0); P('curHealth', 268); sk('#odL', 400); sk('#pnB', 0); sk('#flB', 0); sk('#od', 0)
N = dict(write=0, send=0, sound=0); _cmd = s.cmd
def cmd(t, c):
    if t[:3] == ['data', 'modify', 'storage'] and t[3] == 'rlk:hud' and t[4].startswith('v'): N['write'] += 1
    if t[0] == 'title': N['send'] += 1
    if t[0] == 'playsound': N['sound'] += 1
    return _cmd(t, c)
s.cmd = cmd
def call(f): s.call('rlk:player/hud/' + f, Ctx(pl, tuple(pl.pos), tuple(pl.rot)))
def hud(n=1):
    """n ticks of the HUD: the lines (copies)"""
    out = []
    for _ in range(n): s.t += 1; N.update(write=0, send=0, sound=0); call('tick'); out.append(dict(json.loads(json.dumps(s.storage['rlk:hud']['v'])), **N))
    return out
def want(flash=None, no=''):
    """the line of a state, by the rules of skills.md 10.7 (what the scores say now)"""
    be, bu, bup = sk('#be'), sk('#bu'), sk('#pnB') == 1 or (flash and flash[0])
    st = dict(be=be, bu=bu, hp=-(-P('curHealth') * 120 // P('maxHealth')), trail=sk('#tr'), mode='bu' if bup else 'be', sel=sk('#slot'), od=-(-sk('#od') * 400 // sk('#odL')) if sk('#od') > 0 else 0,
              ready=('123' if bu >= 12 else '') + ('4' if bu >= 16 else '') if bup else '1234' if be >= sk('#cost') else '')
    if sk('#gr') > 0:
        st['arc'] = f"{sk('#n0')}:{-(-sk('#gr') * 8 // sk('#grM'))}"
        if not bup: st['follow'] = sk('#n0')
    if flash and flash[0]: st['flash'] = f'{flash[1]}:{flash[2]}'
    e = B.state(D, V, {k: str(v) for k, v in st.items()})['extra']
    if flash and not flash[0]: e[IX['flash']] = {'text': D['flash'][flash[1] - 1][flash[2]], 'color': '#FDFF00'}          # a beta skill's, whatever panel is shown
    if st['trail'] <= st['hp']: e[IX['hp_t']]['text'] = ''
    if st['hp'] <= 30: e[IX['hp_f']]['color'] = '#FEFF01'
    if 'be' in no: e[IX['be_e']]['color'] = '#FEFF04'
    if 'bu' in no: e[IX['bu_e']]['color'], e[IX['bu_f']]['color'] = '#FEFF04', '#FEFF00'
    return e
def diff(line, e, skip=()):
    """the parts of a line that are not what they should be (the colour of an empty part does not matter)"""
    seen = lambda p: {'text': ''} if p['text'] == '' and len(p) == 2 else p
    return [p for p, i in IX.items() if p not in skip and seen(line['extra'][i]) != seen(e[i])]
def quiet(): hud(12)

# ---------------------------------------------------------------- 에너지와 두 판
quiet(); bad = {}
for pnb in (0, 1):
    for row in ('#be', '#bu'):
        for n in list(range(33)) + [17, 5, 0]:
            sk('#pnB', pnb); sk(row, n); l = hud()[0]; b = diff(l, want(), ('glow',)); q = hud(6)[-1]
            if b or diff(q, want()): bad[pnb, row, n] = (b, diff(q, want()))
        sk(row, 9)
ck('energy 0 to 32 of both rows, on both panels: the line of the generator, in the tick of the change', not bad, bad)
sk('#pnB', 1); lit = {}
for n in range(33): sk('#bu', n); l = hud()[0]; lit[n] = ''.join(str(k) for k in range(1, 5) if l['extra'][IX[f's{k}']]['color'] == '#FDFF00')
ck('the burst panel: 1, 2 and 3 are bright from 12 squares, 4 from 16', all(v == ('1234' if n >= 16 else '123' if n >= 12 else '') for n, v in lit.items()), lit)
ck('the costs on the burst panel: 3 3 3 4', B.COST['bu'] == (3, 3, 3, 4) and l['extra'][IX['cost']]['text'] == B.one([(B.icon_x(n) + B.COST_AT[0], f'cost_{n}_{c}') for n, c in ((1, 3), (2, 3), (3, 3), (4, 4))]))
sk('#pnB', 0); a = hud()[0]; sk('#pnB', 1); b = hud()[0]; sk('#pnB', 0); c = hud()[0]
ck('#pnB 1: the burst panel in the same tick, 0: the beta panel', [x['extra'][IX['s1']]['text'] for x in (a, b, c)] == [D['sk'][m][0] for m in ('be', 'bu', 'be')] and not diff(a, c['extra'], ('glow',)))

# ---------------------------------------------------------------- 발동 섬광
bad = {}; quiet()
for burst in (0, 1):
    for n in (1, 2, 3, 4):
        for pnb in (0, 1):
            sk('#pnB', pnb); sk('#be', 20); sk('#bu', 20); quiet(); sk('#flN', n); sk('#flB', burst); sk('#flT', 6); sk('#bu' if burst else '#be', 8); o = hud(9)
            for k, l in enumerate(o):
                step = {0: 0, 1: 1, 2: 1, 3: 2, 4: 2}.get(k); b = diff(l, want(None if step is None else (burst, n, step)))
                if b or l['send'] != (k in (0, 1, 3, 5)): bad[burst, n, pnb, k] = (b, l['send'])
ck('the flash: 5 ticks in 3 steps, white on a beta skill, red with the white emblem on the burst panel for a burst skill, then nothing of it is left', not bad, bad)
ck('the flash of a burst skill keeps the burst panel to its end, also when the key is up', o[4]['extra'][IX['s1']]['text'] == D['sk']['bu'][0]); sk('#flB', 0); sk('#pnB', 0)

# ---------------------------------------------------------------- 모자람
quiet(); bad = {}; RED = {1, 2, 3, 6, 7, 8}                          # the ticks after the call (1 = the first HUD tick) with the red squares
for w, h in (('be', 0), ('bu', 1)):
    sk('#hNb', h); N.update(sound=0); call('no'); snd, back = N['sound'], sk('#hNb'); o = hud(14)
    b = [k for k, l in enumerate(o, 1) if diff(l, want(no=w if k in RED else ''))]
    if b or snd != 1 or back: bad[w] = (b, snd, back)
ck('not enough energy: the row of #hNb blinks twice, 9 ticks, one sound; #hNb is 0 again', not bad, bad)
sk('#hNb', 0); call('no'); hud(2); sk('#hNb', 1); call('no'); hud(3); call('no'); o = hud(14); b = [diff(o[k - 1], want(no=('be ' if k in RED else '') + ('bu' if k + 3 in RED else ''))) for k in range(1, 15)]
ck('refused again while a row blinks, and both rows at once: both end in their own colours', not any(b), b)

# ---------------------------------------------------------------- 오버 드라이브의 줄
quiet(); bad = {}; seen = []; sent = wrote = 0
for od in range(400, -13, -1):
    sk('#od', max(0, od)); l = hud()[0]; k = -(-max(0, od) // 10); t = l['extra'][IX['od_f']]['text']; b = diff(l, want())
    if not seen or seen[-1] != t: seen.append(t); ch = 1
    else: ch = 0
    if b or t != ('' if k == 0 else D['od']['f'][k]) or (l['write'] > 0) != ch or (ch and not l['send']): bad[od] = (b, l['write'], ch, l['send'])
    sent += l['send']; wrote += l['write'] > 0
ck('the overdrive: 40 steps of 10 ticks, the line of the generator on every tick, gone in the tick it ends', not bad and len(seen) == 41 and seen[-1] == '', (bad, len(seen)))
ck('the overdrive: the line is written only when a step is over, and is not sent more often than without it (every 10 ticks)', wrote == 41 and sent <= 43, (wrote, sent))
o = []
for od, odl in ((400, 400), (137, 400), (400, 400), (300, 300), (150, 300), (1, 300), (999, 400), (0, 400)): sk('#od', od); sk('#odL', odl); o.append(D['od']['f'].index(hud()[0]['extra'][IX['od_f']]['text']))
ck('renewed: full again; any length of #odL; never longer than the row', o == [40, 14, 40, 40, 20, 1, 40, 0], o); sk('#odL', 400)

# ---------------------------------------------------------------- 바뀐 것이 없으면
bad = {}
for name, f in dict(beta=lambda: None, burst=lambda: sk('#pnB', 1), burst_low=lambda: (sk('#pnB', 1), sk('#bu', 3)), over=lambda: sk('#od', 255), slot=lambda: sk('#slot', 2)).items():
    for q in ('#pnB', '#od', '#slot', '#gr', '#flT'): sk(q, 0)
    f(); hud(25); o = hud(100); w, sd = sum(l['write'] for l in o), sum(l['send'] for l in o)
    if w or sd != 10: bad[name] = (w, sd)
ck('nothing changes: nothing is written, the line is only sent again every 10 ticks', not bad, bad); sk('#slot', 0)
sk('#od', 255); hud(3); P('hudHold', 30); o = []
for k in range(30): sk('#od', 254 - k); o += hud()
sk('#od', 224); l = hud()[0]; ck('while another line holds the action bar (hudHold): nothing written, nothing sent; the first tick after it is right', not any(x['write'] or x['send'] for x in o) and not diff(l, want()), diff(l, want())); sk('#od', 0)
sk('#od', 255); sk('#pnB', 1); hud(3); sk('#hNb', 1); call('no'); hud(2)
s.call('rlk:player/hud/setup', C0); l = hud()[0]; ck('/reload with the bar, the burst panel and a blink: the whole line is drawn again, no blink', not diff(l, want()) and l['send'] == 1, diff(l, want())); sk('#od', 0); sk('#pnB', 0)

# ---------------------------------------------------------------- 무작위
R = random.Random(7); quiet(); bad = {}; kinds = set(); fl = None; no = {'be': 99, 'bu': 99}; sk('#grM', 22)
for k in range(4000):
    r = R.random
    if r() < .04: sk('#be', R.randrange(33))
    if r() < .04: sk('#bu', R.randrange(33))
    if r() < .03: P('curHealth', R.randrange(1, 269))
    if r() < .05: sk('#pnB', 1 - sk('#pnB'))
    if r() < .03: sk('#slot', R.randrange(5))
    if r() < .02: sk('#gr', 22); sk('#n0', R.choice((1, 2, 4)))
    if r() < .04 and fl is None: fl = [R.randrange(2), R.randrange(1, 5), 6]; sk('#flB', fl[0]); sk('#flN', fl[1]); sk('#flT', 6)
    if r() < .03: w = R.choice(('be', 'bu')); sk('#hNb', int(w == 'bu')); call('no'); no[w] = 0
    if r() < .01: sk('#od', R.choice((0, 400, 7)))
    l = hud()[0]; no = {w: n + 1 for w, n in no.items()}
    if fl: fl[2] -= 1; fl = fl if fl[2] else None
    f = fl and (fl[0], fl[1], 0 if fl[2] > 4 else 1 if fl[2] > 2 else 2); w = ' '.join(x for x, n in no.items() if n in RED); b = diff(l, want(f, w), ('glow',))
    kinds.add((bool(f), f and f[0], w, sk('#pnB'), sk('#od') > 0))
    if b: bad.setdefault(str(b), (k, f, w))
    for q in ('#gr', '#od'): sk(q, max(0, sk(q) - 1))
ck('4000 random ticks: the whole line is the drawing of the state on every tick', not bad and len(kinds) > 30, (bad, len(kinds)))
ck('no swallowed command error', not s.errors, list(s.errors.items())[:6])

# ---------------------------------------------------------------- 입력 · 전투와 함께 (왼쪽 Alt + 숫자)
def end(): print(f'{sum(OK)}/{len(OK)} {time.process_time() - T0:.1f}s'); sys.exit(0 if all(OK) else 1)
if not (DP / 'data/rlk/function/player/sk/in/deny_b.mcfunction').exists(): print('--   no burst skills in this pack: the checks with the whole tick are left out'); end()
s, pl = begin(); me = ('e', pl.id); BAD = {}; LOG = []; _call = s.call
for l in ('player/sk/load', 'player/hud/setup'): s.call('rlk:' + l, C0)
for k, v in (('#4', 4), ('#10', 10), ('#neg1', -1), ('#100', 100), ('#1000', 1000)): s.setsc(k, 'tmp', v)
def watched(fid, c, macro=None):
    """after every HUD tick inside the whole tick: the line against the scores of that moment"""
    r = _call(fid, c, macro)
    if fid == 'rlk:player/hud/tick':
        t = sk('#flT'); f = (sk('#flB'), sk('#flN'), 0 if t > 4 else 1 if t > 2 else 2) if t > 0 else None
        b = diff(s.storage['rlk:hud']['v'], want(f, ' '.join(w for w, h in (('be', '#hNo'), ('bu', '#hNu')) if sk(h) in (8, 7, 6, 3, 2, 1))), ('glow',))
        if b: BAD.setdefault(tuple(b), (s.t, f))
        LOG.append(dict(id=sk('#id'), bar=D['od']['f'].index(s.storage['rlk:hud']['v']['extra'][IX['od_f']]['text']), flash=f, panel=[D['sk'][m][0] for m in ('be', 'bu')].index(s.storage['rlk:hud']['v']['extra'][IX['s1']]['text']),
                        no=(sk('#hNo'), sk('#hNu')), od=sk('#od')))
    return r
s.call = watched; H.hold(s, True)
def full(n, f=lambda k: {}): LOG.clear(); [tick(s, **f(k)) for k in range(n)]; return list(LOG)
def ready(be=20, bu=32):
    s.call('rlk:player/sk/cut', Ctx(pl, tuple(pl.pos), tuple(pl.rot))); H.place_player(s, 880.5, 11.1); H.place_body(s, 880.5, 8.5); pl.rot = [180.0, 0.0]; P('curHealth', 268); P('dashInvT', 0); full(30, lambda k: dict(slot=5) if k == 0 else {})
    sk('#be', be); sk('#bu', bu); sk('#lay', -3); sk('#layS', -3); full(1)          # the numbers are the slots 1 ~ 4 here, the burst key has no slot
r = []
for n in (1, 2, 3, 4):
    ready(); sk('#odL', 60); o = full(100, lambda k: {**(dict(slot=n - 1) if k == 6 else {}), 'keys': 'p' if 2 <= k < 8 else ''}); at = next((k for k, x in enumerate(o) if x['id']), None)
    r.append((at, [x['flash'] for x in o[at:at + 6]] == [(1, n, 0), (1, n, 1), (1, n, 1), (1, n, 2), (1, n, 2), None], [k for k, x in enumerate(o) if x['panel']]))
    if n == 3: bar = [(x['bar'], x['od']) for x in o]
ck('Alt + 1 ~ 4: the burst panel in the tick of the key, the red flash on that place in the tick the skill starts, the beta panel after it', all(a is not None and f and p == list(range(2, max(8, a + 5))) for a, f, p in r), r)
up = [k for k, b in enumerate(bar) if b[0]]; ck('the overdrive: the bar from the tick of the buff to its end, 40 steps down to 1', up == [k for k, b in enumerate(bar) if b[1] > 0] and up == list(range(up[0], up[-1] + 1)) and bar[up[0]][0] == 40 and bar[up[-1]][0] == 1 and bar[-1][0] == 0, bar)
r = []
for n in (1, 2, 3, 4):
    ready(be=32, bu=15 if n == 4 else 11); o = full(40, lambda k: {**(dict(slot=n - 1) if k == 6 else {}), 'keys': 'p' if 2 <= k < 8 else ''}); r.append((any(x['id'] for x in o), max(x['no'][0] for x in o), [x['no'][1] for x in o if x['no'][1]]))
ck('one square short: the BU row blinks, not the BE row', r == [(False, 0, [8, 7, 6, 5, 4, 3, 2, 1])] * 4, r)
ck('the line is right on every tick of all of this', not BAD, BAD); ck('no swallowed command error in it', not s.errors, list(s.errors.items())[:6])
end()
