"""test_out.py: 갑주가 벗겨진다(#ph 5): 다섯째 북이 터진 틱부터 이야기의 장면 f 를 지나 3페이즈의 첫 틱까지. 벗겨지는 클립 p2_out 의 틱은 설계의 표(약속표 OUT3)를 손으로 옮긴 것이다.
장면의 그림 · 카메라 · 대사는 story/test_story.py, 끊기는 길은 test_cut3.py(scene)의 것이다.

    python3 -B test_out.py <팩> [부분 …]

scene   클립 p2_out 의 사건마다의 틱: 그림 · 소리 · 리그. 다 막아 터뜨린 북에서도, 때려서 터뜨린 북에서도, 시험 번호 80 에서도 같다          calm    아무도 다치지 않는다: 판정도 창도 없고, 라이덴은 무엇에도 맞지 않는다
sink    조각은 24틱 뒤에 모두 사라지고 리그는 한 벌뿐이다. 몸의 부품 열넷은 같은 것을 이어 쓴다          skip    어느 틱에 건너뛰어도 3페이즈의 모습 한 벌로 끝난다
start   3페이즈의 첫 틱: 체력 60 % · 플레이어의 체력과 에너지는 그대로 · 균형 20 · 음악은 장면의 마지막 부분부터
hold    퍼펙트 닷지의 느린 동작 안에서 북이 터져도 멈춘 채로 남지 않는다          cost    한 틱의 명령"""
from lib3 import *  # noqa: F401,F403

NAMES = ('scene', 'calm', 'sink', 'skip', 'start', 'hold', 'cost')
PARTS, _ = parts(NAMES)
LEN, LAND = 1290, 1211          # 장면 f 의 길이 · 건너뛰면 가는 틱
AT = dict(pop=0, snap=16, blade=26, rope1=36, rope2=44, feet=52, reach=58, shut=78, strip=90, cut=108, slip=114, bare=126); SINK, KNOTS = 24, (44, 51)          # 설계의 틱 · 조각이 가라앉는 틱 · 두 매듭이 물에 닿는 틱
FXO = {'snap': (AT['snap'],), 'rope': (AT['rope1'], AT['rope2']), 'feet': (AT['feet'],), 'shut': (AT['shut'],), 'line': (AT['cut'],), 'slide': (AT['slip'],)}          # 그림
SND = {'snap': (AT['snap'],), 'blade': (AT['blade'],), 'rope': (AT['rope1'], AT['rope2']), 'feet': (AT['feet'],), 'shut': (AT['shut'],), 'slash': (AT['cut'],), 'slide': (AT['slip'],)}          # 소리(crash 는 떨어진 조각이 물에 닿을 때: 미끄러진 뒤)
BODY14 = tuple(API.PARTS)[:14]; BASIC = lambda w: strike(w, 40, basic=1)          # noqa: E731
def near(a, b): return len(a) == len(b) and all(abs(x - y) <= 1 for x, y in zip(a, b))
def stt(w): return w.sc('#stT', 'st')


def film(w, true=None, each=None, skip=None):
    """북이 터진 틱부터 3페이즈의 첫 틱까지 -> (장면의 0틱의 세계 틱, p2_out 의 첫 틱, 기록, 줄들). true = 다섯째 북을 다 막아 터뜨린다 · 'hit' 실드 브레이커로 터뜨린다 · None 시험 번호 80. each(w, 장면의 틱)"""
    e0, r0 = len(w.ev), len(w.rows)
    if true == 'hit': w.ready(n=4, wait=2); w.set(dp=990); w.tick(); skill_hit(w, 3); w.until(lambda: w.sc('#ph') == PH['out'], 60, '때려서 터뜨린 다섯째 북 뒤에 장면이 시작되지 않는다')
    else: w.out(bool(true))
    w.until(lambda: w.sc('#stOn', 'st') == 1 and stt(w) == 0, 12, '장면 f 가 시작되지 않는다'); s0 = w.s.t
    if each: each(w, 0)
    w.through(PH['p3'], skip, look=(lambda w: each(w, w.s.t - s0)) if each else None); ev = w.ev[e0:]; t0 = next((e['t'] for e in ev if e['k'] == 'play' and e['n'] == 'p2_out'), None)
    return s0, t0, ev, w.rows[r0:]


def ticks(ev, t0, k, n): return [e['t'] - t0 for e in ev if e['k'] == k and e['n'] == n and e['t'] >= t0]


# ===================================================================================================== 사건
def scene():
    w = World3(light=False); first = None
    for name, true in (('시험 번호 80', None), ('다 막아 터뜨린 북', True), ('때려서 터뜨린 북', 'hit')):
        s0, t0, ev, rs = film(w, true); ln = rs[-1]['t'] - s0
        with group(f'{name}: 장면의 사건'):
            pl = list({e['t']: e['n'] for e in ev if e['k'] == 'play' and e['t'] >= s0}.values()); ck(f'{name}: 장면은 {LEN}틱, 그 틱에 3페이즈', abs(ln - LEN) <= 1 and rs[-1]['ph'] == PH['p3'], (ln, rs[-1]['ph'])); ck(f'{name}: 갑주를 벗는 클립은 한 번이고 건너뛰는 자리({LAND})에서 끝난다', pl.count('p2_out') == 1 and t0 - s0 + AT['bare'] == LAND, (pl, t0 and t0 - s0))          # 한 틱에 둘을 틀면 뒤의 것만 보인다
            for n, want in FXO.items(): got = ticks(ev, t0, 'fxo', n); ck(f'{name}: 그림 {n} 은 {want}', near(got, want), got)
            for n, want in SND.items(): got = ticks(ev, t0, 'snd', 'out/' + n); ck(f'{name}: 소리 {n} 은 {want}', near(got, want), got)
            sp = ticks(ev, t0, 'fxo', 'splash'); ck(f'{name}: 물이 튀는 것은 날({AT["blade"]}) · 매듭 둘{KNOTS} · 떨어지는 조각', near(sp[:3], (AT['blade'], *KNOTS)) and all(AT['slip'] <= t <= AT['bare'] + SINK for t in sp[3:]), sp); cr = ticks(ev, t0, 'snd', 'out/crash'); ck(f'{name}: 윗부분이 물에 떨어지는 소리는 미끄러진 뒤', cr and all(AT['slip'] < t <= AT['bare'] + SINK for t in cr), cr)
            st, sh = ticks(ev, t0, 'rig3', 'strip'), ticks(ev, t0, 'rig2', 'shed'); ck(f'{name}: 닫힌 손 안에서 셋째 리그가 서고({AT["strip"]}), {AT["bare"]}틱에 둘째 리그가 손을 뗀다', near(st, (AT['strip'],)) and near(sh, (AT['bare'],)), (st, sh)); m = [e['t'] - s0 for e in ev if e['k'] == 'gale' and e['t'] > s0]; ck(f'{name}: 바람이 멎는다', not m and not w.gale, m)
        q = [(e['k'], e['n'], e['t'] - t0) for e in ev if e['k'] in ('fxo', 'rig2', 'rig3') and e['n'] != 'spawn' and e['t'] >= t0]; first = first or q; ck(f'{name}: 어느 길로 와도 같은 차례', q == first, [(a, b) for a, b in zip(q, first) if a != b][:4])
    w.errors()


# ===================================================================================================== 아무도 다치지 않는다
def calm():
    w = World3(light=True)
    for name, true in (('시험 번호 80', None), ('다 막아 터뜨린 북', True)):
        blows = {3: BASIC, 60: lambda w: skill_hit(w, 1), 230: lambda w: skill_hit(w, 3), 400: lambda w: skill_hit(w, 2, down=1), 640: lambda w: skill_hit(w, 5), 800: cut_groggy, 1000: lambda w: strike(w, 99999), 1160: lambda w: skill_hit(w, 4), 1260: BASIC}
        def each(w, t):
            f = blows.get(t); f and f(w)
            if t in (3, 600, 1230): rest.update(w.left(fx=False)); shots.append(w.shots())
        rest, shots = set(), []; s0, t0, ev, rs = film(w, true, each=each); rs = [r for r in rs if r['t'] > s0]; hp = {r['hp'] for r in rs[:-1]}; ck(f'{name}: 플레이어는 다치지 않는다', len(hp) == 1 and not [e for e in ev if e['k'] in ('judge', 'lose') and e['t'] > s0], (hp, [(e['k'], e['t'] - s0) for e in ev if e['k'] in ('judge', 'lose') and e['t'] > s0][:4])); hz = [(e['src'], e['t'] - s0) for e in ev if e['k'] == 'hz' and e['t'] >= s0]; ck(f'{name}: 판정이 놓이지 않는다', not hz, hz)
        ck(f'{name}: 라이덴의 체력은 60 % 그대로', {r['mhp'] for r in rs} == {HP60}, {r['mhp'] for r in rs}); ck(f'{name}: 스킬에도 그로기에도 흔들리지 않는다', not any(r['grg'] or r['down'] for r in rs), [(r['t'] - s0, r['grg'], r['down']) for r in rs if r['grg'] or r['down']][:3]); ck(f'{name}: 남은 판정 · 창 · 고리 · 표식이 없다', not rest and not any(shots) and not w.left(fx=False), (sorted(rest), w.left(fx=False)))
    w.errors()


# ===================================================================================================== 남는 것
def names(w): return {e.id: sorted(x[7:] for x in e.tags if x.startswith('rlk_rd_') and x != API.TAGS['part']) for e in w.s.ents if e.alive and API.TAGS['part'] in e.tags}
def flat(q): return sorted(x for v in q.values() for x in v)
def one_rig(w): n, q = parts_of(w), flat(names(w)); two = [k for k, v in Counter(q).items() if v > 1 and k in API3.PARTS3]; return None if set(API3.PARTS3) <= set(q) and len(API3.PARTS3) <= n <= len(API3.PARTS3) + 6 and not two else (n, sorted(set(API3.PARTS3) - set(q))[:4], two[:4])          # 셋째 리그 한 벌만 서 있는가


def sink():
    w = World3(light=False); seen = {}; s0, t0, ev, rs = film(w, None, each=lambda w, t: seen.__setitem__(t, names(w)) if t >= LAND - AT['bare'] - 2 else None); w.run(4); d = t0 - s0; at = lambda k: seen[d + k]; both = set(API2.PARTS2) & set(API3.PARTS3); two, three = set(API2.PARTS2) - both, set(API3.PARTS3) - both; has = lambda q, s: sorted(set(flat(q)) & s)          # noqa: E731
    ck('strip 앞에는 셋째 리그의 부품이 없다', not has(at(AT['strip'] - 2), three), has(at(AT['strip'] - 2), three)); ck('strip 뒤에는 셋째 리그의 부품이 다 있다', set(API3.PARTS3) <= set(flat(at(AT['strip'] + 2))), sorted(set(API3.PARTS3) - set(flat(at(AT['strip'] + 2)))))
    a, c = ({i for i, v in q.items() if set(v) & set(BODY14)} for q in (at(AT['strip'] - 2), names(w))); ck('몸의 부품 열넷은 같은 것을 이어 쓴다(새로 세우지 않는다)', len(a) >= 14 and a == c, (len(a), len(c), len(a & c))); gone = two | set(API3.OUT_NN); end = next((k for k in range(AT['bare'], AT['bare'] + SINK + 9) if d + k in seen and not has(at(k), gone)), None)
    ck(f'갑주의 조각은 bare 뒤 {SINK}틱에 모두 사라진다', end is not None and SINK - 2 <= end - AT['bare'] <= SINK + 3, (end, has(names(w), gone))); q = one_rig(w); ck('그 뒤에는 리그가 한 벌뿐이다', not q, q); w.run(20); ck('예약도 남지 않는다', not w.scheds(fx=False), w.scheds(fx=False)); w.errors()


def skip():
    w = World3(light=False); bad = {}; w.out(); w.until(lambda: stt(w) == 0, 12, '장면 f 가 시작되지 않는다'); sn = w.snap()
    for t in (20, 150, 230, 600, 1000, LAND - AT['bare'] + 40, LAND - 30):          # 전투 · 대화 · 갑주가 벗겨지는 동안
        w.back(sn); n = w.through(PH['p3'], skip=t); w.run(6); q = one_rig(w); z = w.rows[-1]
        if q or z['mhp'] != HP60 or w.left(fx=False) or w.sc('#mbCam', 'mb') == 1 or w.sc('#mbOn', 'mb') != 1 or not n <= t + LEN - LAND + 60: bad[t] = (q, z['mhp'], w.left(fx=False)[:3], w.sc('#mbCam', 'mb'), w.sc('#mbOn', 'mb'), n)
    ck('어느 틱에 건너뛰어도 장면의 끝부분을 지나 3페이즈의 모습 한 벌로 싸움이 시작된다', not bad, bad); w.errors()


# ===================================================================================================== 3페이즈의 첫 틱
def start():
    w = World3(light=False); w.out(True); w.P('curHealth', 70); w.sc('#be', 'sk', 7); w.sc('#bu', 'sk', 9); e0 = len(w.ev); mus = []; w.through(PH['p3'], look=lambda w: mus.append((stt(w), w.sc('#mbMusPh', 'mb'), w.P('curHealth'))))
    y = w.rows[-1]; ck('장면 동안 체력은 그대로다', {m[2] for m in mus[:-1]} == {70}, {m[2] for m in mus}); on = [t for t, m, _ in mus if m]; ck(f'음악은 장면의 마지막 부분({LAND}틱)부터 흐른다', on and abs(on[0] - LAND) <= 2, on[:2]); ck('첫 틱에 플레이어의 체력도 에너지도 그대로다', y['hp'] == 70 and (w.sc('#be', 'sk'), w.sc('#bu', 'sk')) == (7, 9), (y['hp'], w.sc('#be', 'sk'), w.sc('#bu', 'sk')))
    w.tick(); subc = w.rows[-1]['subc']          # 싸움은 이야기의 틱에서 시작된다: 막대는 그 다음 틱에 처음 그려진다
    ck(f'체력 {HP60}, 균형 {PIPS3} / {PIPS3}, 막대는 흰 것', (y['mhp'], y['bal'], y['bmax'], subc, y['ph']) == (HP60, PIPS3, PIPS3, 0, PH['p3']), (y['mhp'], y['bal'], y['bmax'], subc, y['ph'])); ck('박자가 멎어 있지 않다', not y['wt'], y['wt'])
    w.run(3); m = [(e['n'], e['a']) for e in w.ev[e0:] if e['k'] == 'music' and e['n'] == 'set']; ck('음악은 1페이즈의 것(ph 1)을 한 번 새로 튼다', len(m) == 1 and m[0][1].get('ph') in (1, '1') and w.sc('#mbMusPh', 'mb') > 0, m); ck('그 뒤에도 체력이 차지 않는다', (w.P('curHealth', 100), w.run(12), w.P('curHealth'))[-1] == 100, w.P('curHealth')); w.lock(False); k = w.until(lambda: w.sc('#pat'), 160, '3페이즈의 첫 패턴이 오지 않는다'); ck(f'첫 패턴은 {FIRST3[0]}', KEY3.get(w.sc('#pat')) == FIRST3[0], KEY3.get(w.sc('#pat'))); note(f'장면이 끝나고 첫 패턴까지 {k + 15}틱'); w.errors()


# ===================================================================================================== 느린 동작 안에서
def hold():
    w = World3(light=True); h = D2['drum5']['hits'][0]
    for name, blow in (('실드 브레이커', lambda w: skill_hit(w, 3)), ('평타', BASIC)):
        w.ready(n=4, wait=2); w.set(dp=990); w.begin('drum5')
        for _ in range(140):
            pt = w.sc('#pt') + 1; w.face(); r = w.tick(q=pt == h - 1)
            if r['hold']: break
        ck(f'{name}: 첫 타를 퍼펙트 닷지했다', w.sc('#btHold', 'cb') == 1, w.sc('#btHold', 'cb')); blow(w); r0 = len(w.rows); w.run(20, lambda: w.face() or {}); rs = w.rows[r0:]; ck(f'{name}: 느린 동작 안에서 다섯째 북이 터져도 장면이 시작되고 세계가 멈춘 채로 남지 않는다', any(r['ph'] == PH['out'] for r in rs) and not rs[-1]['hold'] and sum(r['hold'] for r in rs) <= 8, ([r['ph'] for r in rs[:12]], [r['hold'] for r in rs]))
        if w.sc('#ph') == PH['out']: w.through(PH['p3'], skip=30); ck(f'{name}: 그대로 3페이즈로 이어진다', w.rows[-1]['mhp'] == HP60, w.rows[-1]['mhp'])
    w.errors()


def cost():
    w = World3(light=False); w.count_lines(); s0, t0, ev, rs = film(w, None); r0 = len(w.rows) - len(rs); q = [(r['t'] - s0, a, b) for r, a, b in zip(w.rows[r0:], w.cmds[r0:], w.mine[r0:]) if r['t'] > s0]; m, l = (sum(x[i] for x in q) / len(q) for i in (1, 2)); a, b = max(q, key=lambda x: x[1]), max(q, key=lambda x: x[2])
    ck('장면: 온 게임이 한 틱에 평균 900, 한 번에 2,600까지', m <= 900 and a[1] <= 2600, (round(m), a[:2])); note(f'장면: 온 게임 평균 {m:.0f}, 가장 많이 {a[1]}({a[0]}틱); 모듈의 줄 평균 {l:.0f}, 가장 많이 {b[2]}({b[0]}틱)'); w.errors()


for part in PARTS: globals()[part]()
done()
