"""test_bar.py [<pack>] [<resource pack>]: 보스의 체력바(bossui/**, 저장소 rlk:bu line)와 그 아래의 균형치 줄(rlk:bal brow)을 생성기(tools/build_bossbar.py · build_balance.py)의
글자열과 견주고, 글자열이 그리는 네모의 자리는 글리프의 픽셀에서 따로 다시 센다. 체력 · 붉은 네모의 시간 · 게이지 · 북 다섯(체력은 잿빛) · 새 보스 · 바뀐 것이 없으면 쓰지 않는 것. 팩은 읽기만 한다."""
import json, random, re
from full import *
from mcsim import Sim
sys.path.insert(0, str(DP / 'tools'))
import build_bossbar as B
import build_player_hud as M
T0 = time.process_time(); OK = []
def ck(n, ok, i=''): OK.append(bool(ok)); print('ok  ' if ok else 'FAIL', n, i if not ok else '')
B.glyphs(); D, LINE = B.strings(); IX = {p: k for k, p in enumerate(B.PARTS)}; ADV = {ch: w for w, ch in B.SP.items()} | {B.CPS[n]: g[0] + 1 for n, g in B.G.items()}
CELL = {B.CPS[n]: g for n, g in B.G.items()}; width = lambda t: sum(ADV[c] for c in t)

# ---------------------------------------------------------------- 글자열이 그리는 것
def squares(t, rows, top):
    """the squares a string lights (column, row from below), read from its glyphs' pixels: the middle of every square and of every gap"""
    out, x, stray = set(), 0, 0
    for c in t:
        if c in CELL:
            w, h, y, a = CELL[c]; k = a.shape[1] // w; on = lambda px, py: a[int(py * k), int(px * k)] > 127
            assert y == top and x % B.PITCH == 0, (x, y)
            for i in range((w + 1) // B.PITCH):
                for r in range(rows):
                    if on(i * B.PITCH + 1, r * B.PITCH + 1): out.add((x // B.PITCH + i, rows - 1 - r))
                    if (i + 1) * B.PITCH <= w and on(i * B.PITCH + 2.5, r * B.PITCH + 1): stray += 1
        x += ADV[c]
    return out, x, stray
bad = [n for n in range(B.N + 1) if squares(D['hp'][n], B.ROWS, B.TOP['hp']) != ({(i // B.ROWS, i % B.ROWS) for i in range(n)}, 0, 0)]
ck(f'HP: string n lights n squares, columns from the left, each from below, and ends where it began (0 .. {B.N})', not bad, bad[:5])
want = lambda n: {(g * (B.SEG_COLS + 1) + i, r) for g in range(B.SEGS) for i in range(B.SEG_COLS) if g * B.SEG_COLS + i < n for r in range(B.SUB_ROWS)}
bad = [n for n in range(B.SUB_N + 1) if squares(D['sub'][n], B.SUB_ROWS, B.TOP['sub']) != (want(n), 0, 0)]
ck(f'gauge: string n lights n columns in {B.SEGS} groups, one column free between them (0 .. {B.SUB_N})', not bad, bad[:5])
EAT = [(g * (B.SEG_COLS + 1) + i, r) for g in range(B.SEGS) for i in range(B.SEG_COLS) for r in reversed(range(B.SUB_ROWS))]; DR = B.SUB_N + 1          # the drums are eaten in this order; their strings lie behind those of the gauge
bad = [n for n in range(B.DRUM_N + 1) if squares(D['sub'][DR + n], B.SUB_ROWS, B.TOP['sub']) != (set(EAT[B.DRUM_N - n:]), 0, 0)]
ck(f'drums: string n lights the last n squares of the same {B.SEGS} groups, eaten from the left, a column from its upper square (0 .. {B.DRUM_N})', not bad and len(D['sub']) == DR + B.DRUM_N + 1, bad[:5])
e = LINE[0]['extra']; ck('the line: every part ends where it began, the last one moves on by the bar', [width(p['text']) for p in e] == [0] * 7 + [B.BAR] and B.BAR == B.COLS * B.PITCH - 1, [width(p['text']) for p in e])
ck('one component, no shadow, every colour a mark of the HUD that keeps its place (red byte F8, blue below 10)', len(LINE) == 1 and LINE[0]['shadow_color'] == 0 and all(re.fullmatch(r'#F8[0-9A-F]{2}0[0-6]', p['color']) for p in e))
ck('no numbers: the strings hold only squares, the plate and moves', {c for t in D['hp'] + D['sub'] + [p['text'] for p in e] for c in t} <= set(ADV))
y = [(B.TOP['hp'], B.HP_H), (B.TOP['sub'], B.SUB_H), (B.TOP['bal'], 6)]; ck('the rows lie under each other, 3 px between them, not lower than the old bar (41 px)', all(b[0] - a[0] - a[1] == 3 for a, b in zip(y, y[1:])) and sum(y[-1]) <= 42, y)


# ---------------------------------------------------------------- 이름
who, text = B.names()[21]; nm = B.name(who); w, h, top, a = B.G[f'name_{who}']; k = a.shape[1] // w; x0 = sum(ADV[c] for c in nm[:nm.index(B.CPS[f'name_{who}'])]); on = a > 127; rows, cols = on.any(1).nonzero()[0], on.any(0).nonzero()[0]
ck(f'the name 「{text}」: one picture, ends where it began, in the middle of the bar', text == '홍련' and width(nm) == 0 and abs(x0 + (cols[0] + cols[-1] + 1) / 2 / k - B.BAR / 2) <= .5, (x0, cols[0], cols[-1]))
ck('it lies on the screen, over the HP with 2 to 5 px between them', top >= 0 and 2 <= B.TOP['hp'] - (top + (rows[-1] + 1) / k) <= 5, (top, rows[-1] / k))
mark = lambda x: [[bool(on[int((yy + .5) * k), int((x + xx + .5) * k)]) for xx in range(5)] for yy in range(int(rows[0] / k), h) if on[int((yy + .5) * k), int(x * k):int((x + 5) * k)].any()]; q = [[1, 1, 0, 1, 1]] * 2
m = [mark(cols[0] // k), mark((cols[-1] + 1) // k - 5)]; ck('on both sides of it four squares of 2 px, on whole px', all([[*map(int, r)] for r in v] == q + q for v in m), m)

# ---------------------------------------------------------------- 균형치 줄 (팩의 bal/load 가 저장하는 표를 읽는다: 생성기는 부르면 바로 파일을 쓴다)
PIP, SLOT, PAD, NEG, BACK, PAD20 = (chr(0xED00 + k) for k in (0x10, 0x11, 0x21, 0x22, 0x23, 0x24)); PX = 6; BA = {PIP: PX + 1, SLOT: PX + 1, PAD: B.BAR - 12 * PX, NEG: -B.BAR, BACK: -1, PAD20: B.BAR - 20 * PX}
bal = (DP / 'data/rlk/function/bal/load.mcfunction').read_text(encoding='utf-8'); ROWS, ROWS20 = (Sim.snbt(re.search(rf'storage rlk:bal b{m} set value (.*)', bal)[1]) for m in (12, 20))
KIND = {M.mark('c', 255, 'amber'): 'pip', M.mark('c', 255): 'lost', M.mark('c', B.DIM_SUB): 'gone', M.mark('c', 255, 'orange'): 'groggy'}; bad = {}
for m, i, r in [(m, i, r) for m, t in ((12, ROWS), (20, ROWS20)) for i, r in enumerate(t)]:         # 0 .. m plain, m + 1 + n = n left and one just lost, 2 m + 1 groggy
    n, flash, grog = (m, 0, 1) if i == 2 * m + 1 else (i - m - 1, 1, 0) if i > m else (i, 0, 0); x, got = B.BAR, []
    for p in r['extra']:
        for c in p['text']:
            if c in (PIP, SLOT): got.append((x, c == PIP, KIND[p['color']]))
            x += BA[c]
    exp = [(PX * k, True, 'groggy') if grog else (PX * k, True, 'pip') if k < n else (PX * k, True, 'lost') if flash and k == n else (PX * k, False, 'gone') for k in range(m)]
    if got != exp or x != B.BAR or r['font'] != 'rlk:bal' or r['shadow_color']: bad[m, i] = (got, x)
ck('balance: 12 pips (and the longer row of 20) every 6 px from the left end of the bar: amber, just lost white, gone a dim square, groggy orange; the row adds no width', not bad and (len(ROWS), len(ROWS20)) == (26, 42), bad)
bars = (DP / 'data/rlk/function/mboss/bars.mcfunction').read_text(encoding='utf-8')
ck('mboss/bars shows the line and the row in one bar', 'bossbar set rlk:mboss_state name [{nbt:"line[]",storage:"rlk:bu",interpret:true,separator:""},{nbt:"brow",storage:"rlk:bal",interpret:true}]' in bars)
if (RP := next((a for a in sys.argv[2:] if (Path(a) / 'assets').is_dir()), '')):
    fonts = {f: json.loads((Path(RP) / f'assets/rlk/font/{f}.json').read_text(encoding='utf-8'))['providers'] for f in ('bossbar', 'bal')}
    have = {f: {c for p in v for c in (p.get('advances', {}) if p['type'] == 'space' else ''.join(p.get('chars', '')))} for f, v in fonts.items()}
    ck('the fonts of the resource pack have every character', set(ADV) <= have['bossbar'] and set(BA) <= have['bal'])
    ck('and no glyph has an ascent above its height (the client drops the whole font)', not [p for v in fonts.values() for p in v if p['type'] == 'bitmap' and p['ascent'] > p['height']])
    sp = {c: w for p in fonts['bossbar'] if p['type'] == 'space' for c, w in p['advances'].items()}; ck('the moves are those of the generator', sp == {ch: w for w, ch in B.SP.items()})

# ---------------------------------------------------------------- 세계: 보스 하나와 점수
s = Sim(DP / 'data/rlk/function'); boss, b2 = Ent('mannequin', (0., 0., 0.)), Ent('mannequin', (3., 0., 0.)); s.ents += [boss, b2]; s.t = 0          # the bar alone (the fight's simulator has a stub in its place)
def bu(h, v=None): return s.sc(h, 'bu') if v is None else s.setsc(h, 'bu', v)
s.call('rlk:bossui/init', C0); W = [0]; _cmd = s.cmd
def cmd(t, c): W[0] += t[:3] == ['data', 'modify', 'storage'] and t[3] == 'rlk:bu' and t[4].startswith('line'); return _cmd(t, c)
s.cmd = cmd
def draw(hp, mx=5049, sub=None, who=None, smax=5, col=1):
    """one tick: the texts of the parts, how many of them were written"""
    who = who or boss; s.t += 1; W[0] = 0; bu('#buHp', hp); bu('#buMax', mx); bu('#buSub', sub or 0); bu('#buSubMax', smax); bu('#buSubCol', col if sub is not None else 0)
    s.call('rlk:bossui/draw', Ctx(who, tuple(who.pos), tuple(who.rot))); return {p: s.storage['rlk:bu']['line'][0]['extra'][i]['text'] for p, i in IX.items()}, W[0]
s.setsc('#mbId', 'mb', 21); a, b = draw(5049)[0]['name'], draw(5049)[1]; s.setsc('#mbId', 'mb', 99); c = draw(5049)[0]['name']; s.setsc('#mbId', 'mb', 21); d = draw(5049)[0]['name']
ck('the name of the boss that fights, written once; a boss without one: nothing over its bar', (a, b, c, d) == (nm, 0, '', nm), (a, b, c, d))
sq = lambda hp, mx: min(B.N, -(-hp * B.N // mx)); bad = {}
for mx in (5049, 3700, 207, 100, 1):
    for hp in sorted({0, 1, 2, mx // 207, mx // 3, mx // 2, mx - 1, mx} | {R * mx // 97 for R in range(98)}):
        l, _ = draw(hp, mx); draw(mx, mx)
        if l['hp_f'] != D['hp'][sq(hp, mx)] or l['hp_e'] != D['hp'][B.N] or (hp and not l['hp_f']): bad[mx, hp] = l['hp_f']
ck('HP: rounded up, drawn in the tick of the change; one square while it lives, none at 0', not bad, list(bad)[:5])
l, _ = draw(9999, 5049); ck('more than the maximum: the full bar', l['hp_f'] == D['hp'][B.N])

# ---------------------------------------------------------------- 붉은 네모
for _ in range(100): draw(5049)
o = [draw(4000) for _ in range(60)]; a, b = B.N, sq(4000, 5049); t = [a] * (B.HOLD - 1); 
while t[-1] - B.STEP > b: t.append(t[-1] - B.STEP)
got = [D['hp'].index(l['hp_t']) if l['hp_t'] else 0 for l, _ in o]; ck(f'lost HP is red: {B.HOLD} ticks, then {B.STEP} squares a tick, then nothing (as the player\'s)', got[:len(t)] == t and not any(got[len(t):]), got)
ck('written only while it changes', [w for _, w in o][1:B.HOLD - 1] == [0] * (B.HOLD - 2) and not any(w for _, w in o[len(t) + 1:]), [w for _, w in o])
draw(3500); [draw(3500) for _ in range(5)]; l1 = draw(3000)[0]; o = [draw(3000)[0]['hp_t'] for _ in range(B.HOLD - 2)]; ck('a second blow meanwhile: the red keeps its first end and waits again', {l1['hp_t'], *o} == {D['hp'][sq(4000, 5049)]})
[draw(3000) for _ in range(60)]; o = [draw(3000 + 60 * k) for k in range(30)]; ck('a bar that fills has no red', not any(l['hp_t'] for l, _ in o) and o[-1][0]['hp_f'] == D['hp'][sq(3000 + 60 * 29, 5049)])
o = [draw(5049 * k // 30, who=b2)[0] for k in range(31)]; ck('another boss, its bar runs up from 0: no red of the one before', not any(l['hp_t'] for l in o) and o[-1]['hp_f'] == D['hp'][B.N] and o[0]['hp_f'] == '')

# ---------------------------------------------------------------- 게이지
bad = {}
for smax in (5, 500, 65):
    for v in range(0, smax + 1, max(1, smax // 65)):
        l, _ = draw(5049, sub=v, smax=smax)
        if l['sub_f'] != D['sub'][-(-v * B.SUB_N // smax)] or l['sub_e'] != D['sub'][B.SUB_N]: bad[smax, v] = l['sub_f']
ck('gauge: whole groups with 5 of 5, single columns with a finer scale', not bad and draw(5049, sub=3)[0]['sub_f'] == D['sub'][39], list(bad)[:5])
l, _ = draw(5049); ck('no gauge: neither the squares nor the dim ones', l['sub_f'] == l['sub_e'] == ''); [draw(5049, sub=2) for _ in range(40)]; ck('nothing changes: nothing is written', not any(draw(5049, sub=2)[1] for _ in range(40)))
s.call('rlk:bossui/init', C0); l, _ = draw(5049, sub=2); ck('/reload in a fight: the whole line again', l['name'] == nm and l['hp_f'] == D['hp'][B.N] and l['sub_f'] == D['sub'][26] and l['hp_t'] == '')

# ---------------------------------------------------------------- 북 다섯: 체력은 멎어 잿빛이고, 고리의 맨 위에 온 북이 가장 왼쪽의 찬 칸이다
WHITE, STILL = M.mark('c', 255), M.mark('c', B.STILL); tint = lambda: s.storage['rlk:bu']['line'][0]['extra'][IX['hp_f']]['color']; HP2, MAX2 = 2220, 3700
drum = lambda dk, dp: draw(HP2, MAX2, 1000 * (5 - dk) - dp, smax=5000, col=2)[0]; lit = lambda t: squares(t, B.SUB_ROWS, B.TOP['sub'])[0]; cell = lambda t: [sum(c // (B.SEG_COLS + 1) == g for c, _ in lit(t)) for g in range(B.SEGS)]
[draw(HP2, MAX2) for _ in range(60)]; a = tint(); o = [drum(0, 0) for _ in range(3)]; ck('the shield begins: five full cells, the dim ones under them, the HP keeps its squares and turns from white to grey in the same tick', (a, tint(), cell(o[0]['sub_f'])) == (WHITE, STILL, [26] * 5) and o[0]['sub_e'] == D['sub'][B.SUB_N] and o[0]['hp_f'] == D['hp'][sq(HP2, MAX2)] and not o[0]['hp_t'])
ck('it stands still: nothing is written', not any(draw(HP2, MAX2, 5000, smax=5000, col=2)[1] for _ in range(40)))
bad = {(dk, dp): c for dk in range(5) for dp in range(0, 1000, 10) if (c := cell(drum(dk, dp)['sub_f'])) != [0] * dk + [-(-(1000 - dp) * 26 // 1000)] + [26] * (4 - dk) or tint() != STILL}
ck('drum #dk + 1 is the leftmost cell with squares: it empties with #dp, one square stays until it is torn; the torn ones are empty, the others full', not bad, list(bad.items())[:3])
l = drum(5, 0); ck('all five torn: five dim cells, the HP still grey', l['sub_f'] == D['sub'][0] == '' and l['sub_e'] == D['sub'][B.SUB_N] and tint() == STILL)
s.call('rlk:bossui/init', C0); drum(2, 300); a = tint(); l = draw(HP2, MAX2)[0]; ck('/reload: grey again; the shield is over: white, no gauge', (a, tint(), l['sub_e'], l['sub_f']) == (STILL, WHITE, '', ''))
drum(1, 0); draw(5049, sub=5, who=b2); a = tint(); drum(1, 0); draw(5049, who=b2); ck('left in the middle of it: the next boss is white, with a gauge or without', (a, tint()) == (WHITE, WHITE))
b3 = Ent('husk', (0., 0., 0.)); b3.tags |= {'rlk_mb_body'}; s.ents.append(b3); C3 = Ctx(b3, tuple(b3.pos), tuple(b3.rot)); s.call('rlk:bal/load', C0); s.setsc('#mbSt', 'mb', 1); row = lambda: s.storage.get('rlk:bal', {}).get('brow')
me3 = ('e', b3.id)
def bal(**k): [s.setsc(me3, o, v) for o, v in k.items()]
bal(balC=3, balMax=12, bal=12, balT=0, balF=0); s.call('rlk:bal/ui/draw', C3); a = row(); bal(balMax=0, bal=0, balT=0, balF=0); s.cmd('data remove storage rlk:bal brow'.split(), C3); s.call('rlk:bal/hit', C3, {'n': 1}); s.call('rlk:bal/refill', C3); b = row()
ck('the balance row away (balMax 0, brow removed): neither a parry nor a refill brings it back', (a, b, s.sc(me3, 'bal')) == (ROWS[12], None, 0), (a == ROWS[12], b))
bal(balMax=20, bal=20); s.call('rlk:bal/ui/draw', C3); a = row(); s.call('rlk:bal/hit', C3, {'n': 1}); ck('balMax 20: the row of 20, a pip lost is white', a == ROWS20[20] and row() == ROWS20[21 + 19] and s.sc(me3, 'bal') == 19, s.sc(me3, 'bal'))

# ---------------------------------------------------------------- 무작위
R = random.Random(5); bad = []; hp, sub, end, hold, last = 5049, 0, B.N, 0, B.N; draw(5049, sub=0)
for k in range(3000):
    if R.random() < .08: hp = max(0, hp - R.randrange(1, 400)) if R.random() < .85 else 5049
    if R.random() < .05: sub = R.randrange(6)
    n = sq(hp, 5049); hold = B.HOLD if n < last else hold; last = n; hold = max(0, hold - 1)
    if not hold and end > n: end -= B.STEP
    end = max(end, n); l, _ = draw(hp, sub=sub)
    if (l['hp_f'], l['hp_t'], l['sub_f']) != (D['hp'][n], D['hp'][end] if end > n else '', D['sub'][13 * sub]): bad.append(k)
ck('3000 random ticks: the line by the rules', not bad, bad[:5])
print(f'{sum(OK)} ok, {len(OK) - sum(OK)} fail, {time.process_time() - T0:.0f} s'); sys.exit(not all(OK))
