"""test_out.py: 갑주가 벗겨지는 장면(#ph 5): 다섯째 북이 터진 틱부터 3페이즈의 첫 틱까지. 틱은 설계의 표(약속표 OUT3)를 손으로 옮긴 것이다.

    python3 -B test_out.py <팩> [부분 …]

scene   사건마다의 틱: 그림 · 소리 · 리그, 그 밖에는 아무 소리도 없다. 다 막아 터뜨린 북에서도, 때려서 터뜨린 북에서도, 시험 번호 80 에서도 같다          calm    아무도 다치지 않는다: 판정도 창도 없고, 라이덴은 무엇에도 맞지 않는다
free    플레이어는 걷고 본다: 카메라도 발도 붙들지 않는다          sink    조각은 24틱 뒤에 모두 사라지고 리그는 한 벌뿐이다. 몸의 부품 열넷은 같은 것을 이어 쓴다          start   3페이즈의 첫 틱: 체력 60 % · 가득 찬 플레이어 · 균형 20 · 음악은 처음부터
hold    퍼펙트 닷지의 느린 동작 안에서 북이 터져도 멈춘 채로 남지 않는다          cost    한 틱의 명령"""
from lib3 import *  # noqa: F401,F403

NAMES = ('scene', 'calm', 'free', 'sink', 'start', 'hold', 'cost')
PARTS, _ = parts(NAMES)
AT = dict(pop=0, snap=16, blade=26, rope1=36, rope2=44, feet=52, reach=58, shut=78, strip=90, cut=108, slip=114, bare=126); SINK, KNOTS = 24, (44, 51)          # 설계의 틱 · 조각이 가라앉는 틱 · 두 매듭이 물에 닿는 틱
FXO = {'snap': (AT['snap'],), 'rope': (AT['rope1'], AT['rope2']), 'feet': (AT['feet'],), 'shut': (AT['shut'],), 'line': (AT['cut'],), 'slide': (AT['slip'],)}          # 그림
SND = {'snap': (AT['snap'],), 'blade': (AT['blade'],), 'rope': (AT['rope1'], AT['rope2']), 'feet': (AT['feet'],), 'shut': (AT['shut'],), 'slash': (AT['cut'],), 'slide': (AT['slip'],)}          # 소리(crash 는 떨어진 조각이 물에 닿을 때: 미끄러진 뒤)
BODY14 = tuple(API.PARTS)[:14]
def near(a, b): return len(a) == len(b) and all(abs(x - y) <= 1 for x, y in zip(a, b))


def film(w, true=None, move=None, each=None, limit=260):
    """장면의 처음부터 3페이즈의 첫 틱까지 -> (장면이 시작된 틱, 기록, 줄들). true = 다섯째 북을 다 막아 터뜨린다 · 'hit' 실드 브레이커로 터뜨린다 · None 시험 번호 80"""
    e0, r0 = len(w.ev), len(w.rows)
    if true == 'hit': w.ready(n=4, wait=2); w.set(dp=990); w.tick(); skill_hit(w, 3); w.until(lambda: w.sc('#ph') == PH['out'], 60, '때려서 터뜨린 다섯째 북 뒤에 장면이 시작되지 않는다')
    else: w.out(bool(true))
    t0 = next((e['t'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'] == 'p2_out'), None)
    if t0 is None: w.tick(); t0 = next((e['t'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'] == 'p2_out'), w.s.t)
    for _ in range(limit):
        if w.sc('#ph') != PH['out']: break
        if each: each(w, w.s.t - t0)
        (move or World3.face)(w); w.tick()
    return t0, w.ev[e0:], w.rows[r0:]


def ticks(ev, t0, k, n): return [e['t'] - t0 for e in ev if e['k'] == k and e['n'] == n and e['t'] >= t0]


# ===================================================================================================== 사건
def scene():
    w = World3(light=False); first = None
    for name, true in (('시험 번호 80', None), ('다 막아 터뜨린 북', True), ('때려서 터뜨린 북', 'hit')):
        t0, ev, rs = film(w, true); w.run(SINK + 6, lambda: w.face() or {}); ev = w.ev[w.ev.index(ev[0]):] if ev else ev; ln = rs[-1]['t'] - t0
        with group(f'{name}: 장면의 사건'):
            pl = list({e['t']: e['n'] for e in ev if e['k'] == 'play' and e['t'] >= t0}.values()); ck(f'{name}: 클립 p2_out 하나, {AT["bare"]}틱 뒤에 3페이즈', pl[:2] == ['p2_out', 'p3_ready'] and abs(ln - AT['bare']) <= 1 and rs[-1]['ph'] == PH['p3'], (ln, rs[-1]['ph'], pl))          # 한 틱에 둘을 틀면 뒤의 것만 보인다
            for n, want in FXO.items(): got = ticks(ev, t0, 'fxo', n); ck(f'{name}: 그림 {n} 은 {want}', near(got, want), got)
            for n, want in SND.items(): got = ticks(ev, t0, 'snd', 'out/' + n); ck(f'{name}: 소리 {n} 은 {want}', near(got, want), got)
            sp = ticks(ev, t0, 'fxo', 'splash'); ck(f'{name}: 물이 튀는 것은 날({AT["blade"]}) · 매듭 둘{KNOTS} · 떨어지는 조각', near(sp[:3], (AT['blade'], *KNOTS)) and all(AT['slip'] <= t <= AT['bare'] + SINK for t in sp[3:]), sp); cr = ticks(ev, t0, 'snd', 'out/crash'); ck(f'{name}: 윗부분이 물에 떨어지는 소리는 미끄러진 뒤', cr and all(AT['slip'] < t <= AT['bare'] + SINK for t in cr), cr)
            st, sh = ticks(ev, t0, 'rig3', 'strip'), ticks(ev, t0, 'rig2', 'shed'); ck(f'{name}: 닫힌 손 안에서 셋째 리그가 서고({AT["strip"]}), {AT["bare"]}틱에 둘째 리그가 손을 뗀다', near(st, (AT['strip'],)) and near(sh, (AT['bare'],)), (st, sh))
            other = sorted({(e['n'], e['t'] - t0) for e in ev if e['k'] == 'snd' and t0 + 1 < e['t'] < t0 + AT['bare'] and not e['n'].startswith('out/')}); ck(f'{name}: 터진 뒤에는 그 소리들 말고 아무 소리도 없다', not other, other); m = [e['t'] - t0 for e in ev if e['k'] == 'gale' and e['t'] > t0]; ck(f'{name}: 바람도 멎는다', not m and not w.gale, m)
        q = [(e['k'], e['n'], e['t'] - t0) for e in ev if e['k'] in ('fxo', 'rig2', 'rig3') and e['n'] != 'spawn' and e['t'] >= t0]; first = first or q; ck(f'{name}: 어느 길로 와도 같은 차례', [x[:2] for x in q] == [x[:2] for x in first] and all(abs(a[2] - b[2]) <= 1 for a, b in zip(q, first)), [(a, b) for a, b in zip(q, first) if a[:2] != b[:2] or abs(a[2] - b[2]) > 1][:4])
    w.errors()


# ===================================================================================================== 아무도 다치지 않는다
def calm():
    w = World3(light=True)
    for name, true in (('시험 번호 80', None), ('다 막아 터뜨린 북', True)):
        blows = {3: BASIC, 15: lambda w: skill_hit(w, 1), 30: lambda w: skill_hit(w, 3), 45: lambda w: skill_hit(w, 2, down=1), 60: lambda w: skill_hit(w, 5), 75: cut_groggy, 92: lambda w: strike(w, 99999), 110: lambda w: skill_hit(w, 4), 124: BASIC}
        def each(w, t):
            f = blows.get(t); f and f(w)
            if t in (3, 60, 120): rest.update(w.left(fx=False)); shots.append(w.shots())
        rest, shots = set(), []; t0, ev, rs = film(w, true, each=each); rs = [r for r in rs if r['t'] > t0]; hp = {r['hp'] for r in rs[:-1]}; ck(f'{name}: 플레이어는 다치지 않는다', len(hp) == 1 and not [e for e in ev if e['k'] in ('judge', 'lose') and e['t'] > t0], (hp, [(e['k'], e['t'] - t0) for e in ev if e['k'] in ('judge', 'lose') and e['t'] > t0][:4])); hz = [(e['src'], e['t'] - t0) for e in ev if e['k'] == 'hz' and e['t'] >= t0]; ck(f'{name}: 판정이 새로 놓이지 않는다', not hz, hz)
        ck(f'{name}: 라이덴의 체력은 60 % 그대로', {r['mhp'] for r in rs} == {HP60}, {r['mhp'] for r in rs}); pl = [e['n'] for e in ev if e['k'] == 'play' and e['t'] > t0]; ck(f'{name}: 스킬에도 그로기에도 흔들리지 않는다', pl == ['p3_ready'] and not any(r['grg'] or r['down'] for r in rs), pl); mv = max(math.dist(a['pos'], b['pos']) for a, b in zip(rs, rs[1:])); ck(f'{name}: 라이덴은 자리를 옮기지 않는다', mv < .03, mv); note(f'{name}: 라이덴이 도는 각도, 한 틱에 가장 많이 {max(abs(wrap(a["yaw"] - b["yaw"])) for a, b in zip(rs, rs[1:])):.1f}')
        w.run(SINK + 2, lambda: w.face() or {}); ck(f'{name}: 장면이 시작되고 세 틱 뒤에는 남은 판정 · 창 · 고리 · 표식이 없고, 조각이 가라앉은 뒤에도 없다', not rest and not any(shots) and not w.left(fx=False), (sorted(rest), w.left(fx=False))); low = [(r['t'] - t0, round(r['d'], 2)) for r in rs if r['d'] < API2.BODY_RULE - .1]; ck(f'{name}: 플레이어와 겹치지 않는다', not low, low[:4])
    w.errors()


BASIC = lambda w: strike(w, 40, basic=1)          # noqa: E731


# ===================================================================================================== 걷는다
def free():
    w = World3(light=True); bad = {}
    for name, f in {'뒤로': lambda w: w.walk(WALK) if off(*w.av.pos[::2]) < 21 else w.strafe(WALK), '앞으로': lambda w: w.walk(-WALK), '옆으로': lambda w: w.strafe(WALK)}.items():
        path = []
        def step(w, f=f):
            a = tuple(w.av.pos); f(w); b = tuple(w.av.pos); path.append((a, b))
        t0, ev, rs = film(w, None, move=step); jump = [(i, round(math.dist(b[::2], a2[::2]), 2)) for i, ((_, b), (a2, _)) in enumerate(zip(path, path[1:])) if math.dist(b[::2], a2[::2]) > API.BODY['push'] + .02 + (off(*b[::2]) > 24)]; far = math.dist(path[0][0][::2], path[-1][1][::2]); s = [r for r in rs if r['t'] >= t0]
        if jump or far < (.5 if name == '앞으로' else 4): bad[name] = (jump[:4], round(far, 1))
        lock = [r['t'] - t0 for r in s if r['st'] or r['spec']]; ck(f'{name} 걷는 동안: 카메라도 이야기의 장면도 끼어들지 않는다', not lock and w.sc('#mbCam', 'mb') != 1 and w.sc('#mbCine', 'mb') == 0, (lock[:4], w.sc('#mbCam', 'mb'), w.sc('#mbCine', 'mb')))
    ck('장면 동안 플레이어는 제 걸음대로 걷는다', not bad, bad); w.out(); w.run(4); n0 = len(w.ev); h = w.P('curHealth'); w.tick(q=True); w.run(8); ck('닷지도 된다', w.P('curHealth') == h and w.sc('#btHold', 'cb') == 0, w.sc('#btHold', 'cb')); [w.tick(f=i == 2) for i in range(10)]; w.errors()


# ===================================================================================================== 남는 것
def sink():
    w = World3(light=False); seen = {}
    def each(w, t): seen[t] = {e.id: sorted(x[7:] for x in e.tags if x.startswith('rlk_rd_') and x != API.TAGS['part']) for e in w.s.ents if e.alive and API.TAGS['part'] in e.tags}
    t0, ev, rs = film(w, None, each=each); b = w.s.t - t0
    for i in range(SINK + 8): each(w, w.s.t - t0); w.face(); w.tick()
    each(w, w.s.t - t0); names = lambda t: sorted(x for v in seen.get(t, {}).values() for x in v); two = set(API2.PARTS2) - set(BODY14); three = set(API3.PARTS3) - set(BODY14); has = lambda t, s: sorted(set(names(t)) & (s - (two & three)))          # noqa: E731
    ck('strip 앞에는 셋째 리그의 부품이 없다', not has(AT['strip'] - 2, three), has(AT['strip'] - 2, three)); ck('strip 뒤에는 셋째 리그의 부품이 다 있다', set(API3.PARTS3) <= set(names(AT['strip'] + 2)), sorted(set(API3.PARTS3) - set(names(AT['strip'] + 2)))); a = {i for i, v in seen[AT['strip'] - 2].items() if set(v) & set(BODY14)}; c = {i for i, v in seen[b + SINK + 4].items() if set(v) & set(BODY14)}; ck('몸의 부품 열넷은 같은 것을 이어 쓴다(새로 세우지 않는다)', len(a) >= 14 and a == c, (len(a), len(c), len(a & c)))
    end = next((t for t in range(b, b + SINK + 9) if t in seen and not has(t, two | set(API3.OUT_NN))), None); ck(f'갑주의 조각은 bare 뒤 {SINK}틱에 모두 사라진다', end is not None and SINK - 2 <= end - b <= SINK + 3, (end and end - b, has(max(seen), two | set(API3.OUT_NN)))); n = len(seen[max(seen)]); ck(f'그 뒤에는 리그가 한 벌뿐이다({len(API3.PARTS3)}개쯤)', len(API3.PARTS3) <= n <= len(API3.PARTS3) + 6 and not [k for k, v in Counter(names(max(seen))).items() if v > 1 and k in API3.PARTS3], (n, [k for k, v in Counter(names(max(seen))).items() if v > 1]))
    w.run(20); ck('예약도 남지 않는다', not w.scheds(fx=False), w.scheds(fx=False)); w.errors()


# ===================================================================================================== 3페이즈의 첫 틱
def start():
    w = World3(light=False); w.out(True); w.P('curHealth', 70); w.sc('#be', 'sk', 7); w.sc('#bu', 'sk', 9); w.sc('#btRun', 'tmp', 1); e0 = len(w.ev); mus = []
    while w.sc('#ph') == PH['out'] and len(mus) < 300: w.face(); w.tick(); mus.append((w.sc('#mbMusPh', 'mb'), w.P('curHealth')))
    z = w.rows[-1]; w.tick(); y = w.rows[-1]; ck('장면 동안 음악은 멎어 있고 체력은 그대로다', all(m == (0, 70) for m in mus[:-2]), [m for m in mus[:-2] if m != (0, 70)][:4]); ck('첫 틱에 플레이어의 체력이 가득하고 에너지는 그대로다', y['hp'] == HPMAX and (w.sc('#be', 'sk'), w.sc('#bu', 'sk')) == (7, 9), (z['hp'], y['hp'], w.sc('#be', 'sk'), w.sc('#bu', 'sk'))); ck(f'체력 {HP60}, 균형 {PIPS3} / {PIPS3}, 막대는 흰 것', (y['mhp'], y['bal'], y['bmax'], y['subc'], y['ph']) == (HP60, PIPS3, PIPS3, 0, PH['p3']), (y['mhp'], y['bal'], y['bmax'], y['subc'], y['ph'])); ck('멈춤의 스위치가 켜져 있다', y['on'] == 1, y['on'])
    w.run(3); m = [(e['n'], e['a']) for e in w.ev[e0:] if e['k'] == 'music']; ck('음악은 1페이즈의 것(ph 1)을 새로 튼다', any(n == 'set' and a.get('ph') in (1, '1') for n, a in m) and w.sc('#mbMusPh', 'mb') > 0, m); ck('그 뒤에 체력이 다시 차지 않는다', (w.P('curHealth', 100), w.run(12), w.P('curHealth'))[-1] == 100, w.P('curHealth')); w.lock(False); k = w.until(lambda: w.sc('#pat'), 160, '3페이즈의 첫 패턴이 오지 않는다'); ck(f'첫 패턴은 {FIRST3[0]}', KEY3.get(w.sc('#pat')) == FIRST3[0], KEY3.get(w.sc('#pat'))); note(f'장면이 끝나고 첫 패턴까지 {k + 16}틱'); w.errors()


# ===================================================================================================== 느린 동작 안에서
def hold():
    w = World3(light=True); h = D2['drum5']['hits'][0]
    for name, blow in (('실드 브레이커', lambda w: skill_hit(w, 3)), ('평타', BASIC)):
        w.ready(n=4, wait=2); w.set(dp=990); w.begin('drum5'); n = 0
        for _ in range(140):
            pt = w.sc('#pt') + 1; w.face(); r = w.tick(q=pt == h - 1)
            if r['hold']: break
        ck(f'{name}: 첫 타를 퍼펙트 닷지했다', w.sc('#btHold', 'cb') == 1, w.sc('#btHold', 'cb')); blow(w); r0 = len(w.rows); w.run(20, lambda: w.face() or {}); rs = w.rows[r0:]; ck(f'{name}: 느린 동작 안에서 다섯째 북이 터져도 장면이 시작되고 세계가 멈춘 채로 남지 않는다', any(r['ph'] == PH['out'] for r in rs) and not rs[-1]['hold'] and sum(r['hold'] for r in rs) <= 8, ([r['ph'] for r in rs[:12]], [r['hold'] for r in rs]))
        if w.sc('#ph') == PH['out']: w.until(lambda: w.sc('#ph') == PH['p3'], 200, '3페이즈로 이어지지 않는다'); ck(f'{name}: 그대로 3페이즈로 이어진다', w.rows[-1]['mhp'] == HP60, w.rows[-1]['mhp'])
    w.errors()


def cost():
    w = World3(light=False); w.count_lines(); t0, ev, rs = film(w, None); w.run(SINK + 4); r0 = len(w.rows) - len(rs) - SINK - 4; q = [(r['t'] - t0, a, b) for r, a, b in zip(w.rows[r0:], w.cmds[r0:], w.mine[r0:]) if r['t'] >= t0]; m, l = (sum(x[i] for x in q) / len(q) for i in (1, 2)); a, b = max(q[1:], key=lambda x: x[1]), max(q[1:], key=lambda x: x[2])
    ck('장면: 온 게임이 한 틱에 평균 1,000 · 한 번에 1,900까지, 모듈의 줄이 평균 120 · 한 번에 450까지(붙어 선 플레이어를 갑주 밖으로 미는 줄이 80쯤)', m <= 1000 and a[1] <= 1900 and l <= 120 and b[2] <= 450, (round(m), a[:2], round(l), (b[0], b[2]))); note(f'장면: 온 게임 평균 {m:.0f}, 가장 많이 {a[1]}({a[0]}틱); 모듈의 줄 평균 {l:.0f}, 가장 많이 {b[2]}({b[0]}틱)'); w.errors()


for part in PARTS: globals()[part]()
done()
