"""test_fade.py: 사라지는 박자(라이덴의 체력 10 % 부터 싸움의 끝까지). 기대하는 값은 설계의 표를 손으로 옮긴 것이다(lib3: D3 의 fade1 ~ fade5, FELL, DROOP, NEXT).

    python3 -B test_fade.py <팩> [부분 …]

rounds  다섯 판을 차례로 다 막고 벤다: 타격의 틱 · 별 · 손이 늘어지는 동안 · 떨어지는 손 · 체력 10 → 2 % · 다음 판은 88틱          miss    한 타라도 놓치면 손이 늘어지지 않고 같은 판이 다시 온다: 마지막 타를 막았으면 박자를 이어 63틱에, 맞았으면 88틱에
held    꾹 누르고 있어도 막기는 한 번이다: 판은 실패다          press   타격 몇 틱 앞에 누르면 막은 것인가          uncut   늘어진 손을 베지 않거나 다른 때에 베면 같은 판이 다시 온다. 무엇으로 베든 잘린다
tries   열두 번을 놓쳐도 같은 판만 바로 이어 온다          empty   빈 박: 치지 않고 소리도 없다, 그때 누른 F 는 아무 값도 치르지 않는다(난이도마다)          inv     그동안 맞지도 끊기지도 않는다
quiet   다섯째 판: 음악이 멎고 0 ~ 47틱에 소리도 그림도 없다          last    마지막 한 번: 퍼펙트 · 제때 · 누르고만 · 놓침, 칼이 날아가 꽂히고 원판이 갈라진다
bare    빈손: 치지 않고 기다린다, 무엇에 맞든 싸움이 끝난다          end     끝나는 길: 시험의 싸움과 스토리의 싸움, 남는 것이 없다          tests   시험 번호 84 85 86 · 멀리 있을 때          cost    한 틱의 명령"""
import itertools
from collections import Counter
from lib3 import *  # noqa: F401,F403

NAMES = ('rounds', 'miss', 'held', 'press', 'uncut', 'tries', 'empty', 'inv', 'quiet', 'last', 'bare', 'end', 'tests', 'cost')
PARTS, _ = parts(NAMES)
LEFT = {n: HP10 - HP2 * (n - 1) for n in range(1, 6)}          # n 번째 판이 시작할 때의 체력: 손 하나에 2 %
def seqf(rows): return [k for k, _, _ in seq3(rows)]
def hung(q): return sorted({x['pt'] for x in q.pat if x['hng']})
def cuts(q): return [e['n'] for e in q.of('hand')]
def last_of(q): return q.rows[-1]
def length(q):
    """판의 처음부터 다음 판의 처음까지의 틱(세계가 멈춘 틱과 그녀가 스스로 멎은 틱을 뺀다)"""
    return q.rows[(q.past or 1) - 1]['t'] - q.t0 - sum(x['hold'] > 0 or 1 <= x['wt'] <= 5 for x in q.rows[:q.past or 0])


# ===================================================================================================== 다섯 판
def rounds():
    w = World3(); w.ready(wait=2, n='low'); r0, e0 = len(w.rows), len(w.ev); w.go(84, lock=False); n = w.until(lambda: w.sc('#pat') == D3['fade1']['tid'], 300, '사라지는 박자가 시작되지 않는다'); pl = [e['n'] for e in w.ev[e0:] if e['k'] == 'play' and not e['n'].startswith(('p3_idle', 'p3_arrive'))]; ck('10 % 에 닿으면 p3_fade_in 을 지나 첫 판이 시작된다', 'p3_fade_in' in pl and pl[-1:] == ['p3_fade1'] and w.sc('#ph') == PH['fade'], (n, pl, w.sc('#ph'))); t = next((e['t'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'] == 'p3_fade_in'), 0); ck('들어가는 클립은 24틱', abs(next((e['t'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'] == 'p3_fade1'), 0) - t - 24) <= 1, w.rows[-1]['t'] - t)
    for n in range(1, 6):
        k = f'fade{n}'; d = D3[k]; q = w.round(n, perfect3(k)); hs = list(d['hits'])
        with group(f'{n}번째 판을 다 막는다'):
            ck(f'{k}: 타격 {hs}, 모두 퍼펙트', q.hits == hs and q.tiers == [3] * len(hs) and not any(q.lost), (q.hits, q.tiers, q.lost)); ck(f'{k}: 별은 {d["stars"]} 틱에만', tuple(q.ticks('star')) == d['stars'], q.ticks('star')); ck(f'{k}: 체력은 {LEFT[n]} 로 시작한다', q.rows[0]['mhp'] == LEFT[n], q.rows[0]['mhp']); ck(f'{k}: 빈틈도 순간이동도 없다', not any(x['opn'] or x['gone'] for x in q.pat), [x['pt'] for x in q.pat if x['opn'] or x['gone']])
            v = volts3(q, k); ck(f'{k}: 벨 손의 번개가 8틱 앞에 튄다(VOLT3)', not [x for x in v if x[0] == 'v_h' and v[x][1] == 'high'], dict(list(v.items())[:6])); lk = {t for h, x in zip(hs, API3.HITS3[k]) for t in range(h - x.lock + 1, h + 1)}; tn = {t for t in q.turned() if t in lk}; ck(f'{k}: 겨눔을 잠근 뒤에는 돌지 않는다', not tn, tn); stand = Counter(x['pt'] for x in q.pat if 1 <= x['wt'] <= 5); ck(f'{k}: 빈 박 뒤에는 막은 박만큼 멎는다', stand == {h + 1: 5 for h in API3.BEATS[:-1] if h not in hs}, stand)
            if n < 5:
                h = hung(q); ck(f'{k}: 손은 {DROOP[0]}틱부터 늘어져 있다가 베인 틱에 떨어진다', h and h[0] in (DROOP[0], DROOP[0] + 1) and h[-1] <= 67, h); ck(f'{k}: 떨어지는 손은 {FELL[n - 1]}, 한 번', cuts(q) == [f'{FELL[n - 1]}/off'], cuts(q)); ck(f'{k}: 잘리는 그림과 소리가 하나씩', len(q.of('fx3', 'cut')) == len(q.of('snd', 'p3/cut')) == 1, (len(q.of('fx3', 'cut')), len(q.of('snd', 'p3/cut')))); z = last_of(q); ck(f'{k}: 떨어진 손의 수 {n}, 체력 {LEFT[n] - HP2}', (z['hnd'], z['mhp']) == (n, LEFT[n] - HP2), (z['hnd'], z['mhp']))
                ln = length(q); ck(f'{k}: 다음 판은 {NEXT}틱부터, {n + 1}번째 판', q.next == (PH['fade'], f'fade{n + 1}') and abs(ln - NEXT) <= 1, (q.next, ln))
            else: ck('다섯째 판을 막으면 p3_last 로 간다', 'p3_last' in q.plays and not cuts(q), (q.next, q.plays)); w.run(30); ck('칼이 날아간 뒤에는 빈손(#ph 8)', w.sc('#ph') == PH['bare'], w.sc('#ph'))
    # 처음부터 끝까지 한 번에: 22초
    w.fade(1); t0, r0 = w.s.t, len(w.rows); w.lock(False); done_ = None
    for _ in range(900):
        k = KEY3.get(w.sc('#pat')); pt = w.sc('#pt') + 1; w.face(); f = k in FADES and pt + 1 in D3[k]['hits']
        if w.sc('#hng') == 1 and w.sc('#btHold', 'cb') != 1: strike(w)
        if w.tick(f=f)['ph'] == PH['bare']: done_ = w.s.t; break
    hold = sum(x['hold'] > 0 or 1 <= x['wt'] <= 5 for x in w.rows[r0:]); ck('다섯 판을 이어서 다 막으면 22초쯤에 빈손이 된다', done_ and 20 <= (done_ - t0 - hold) / 20 <= 25 and seqf(w.rows[r0:]) == list(FADES), (done_ and (done_ - t0) / 20, hold, seqf(w.rows[r0:]))); note(f'사라지는 박자를 한 번에 다 하면 {((done_ or t0) - t0) / 20:.1f}초(멎은 틱 {hold})'); w.errors()


# ===================================================================================================== 놓친 판
def again(w, q, n, hp=None):
    """같은 판이 다시 오고, 손도 체력도 그대로인가 -> 어긋난 것"""
    z = last_of(q); bad = []
    if q.next != (PH['fade'], f'fade{n}'): bad.append(('다음 판', q.next))
    if z['hnd'] != n - 1 or z['mhp'] != LEFT[n]: bad.append(('손과 체력', z['hnd'], z['mhp']))
    return bad


def miss():
    w = World3()
    for n in range(1, 6):
        k = f'fade{n}'; bad = {}
        for i in range(1, len(D3[k]['hits']) + 1):
            q = w.round(n, perfect3(k, skip=(i,))); b = again(w, q, n)
            if hung(q): b.append(('손이 늘어졌다', hung(q)[:3]))
            if [v for v in q.lost if v] != [lose3(k)[i - 1]]: b.append(('잃은 체력', q.lost))
            if q.hits != list(D3[k]['hits']): b.append(('타격', q.hits))
            if abs(length(q) - (NEXT if i == len(D3[k]['hits']) else RETRY)) > 1: b.append(('다시 시작한 틱', length(q)))
            if b: bad[i] = b
        ck(f'{k}: 어느 한 타를 놓쳐도 끝까지 치고, 손은 늘어지지 않고, 같은 판이 다시 온다: {RETRY}틱에, 마지막 타를 놓쳤으면 {NEXT}틱에', not bad, bad)
    q = w.round(1, {**perfect3('fade1', skip=(2,)), RETRY + BEAT[0] - 1: 'F'}, cut=None, after=BEAT[0] + 4); ts = [(e['t'], e['parT']) for e in w.ev if e['k'] == 'judge'][-2:]; hold = sum(x['hold'] > 0 for x in w.rows if ts[0][0] <= x['t'] < ts[1][0]); ck('다시 온 판의 첫 타는 마지막 타의 세 박 뒤다: 박자가 이어진다', ts[1][0] - ts[0][0] - hold == 3 * (BEAT[1] - BEAT[0]), (ts, hold))
    q = w.round(5, {}); ck('다섯째 판을 놓치면 18 % 와 넉다운', q.lost == lose3('fade5') and len(q.of('struck')) == 1, (q.lost, len(q.of('struck')))); w.errors()


def held():
    w = World3()
    for n in range(1, 6): k = f'fade{n}'; q = w.round(n, {4: 'H'}); b = again(w, q, n); ck(f'{k}: 판의 처음부터 누르고만 있으면 모든 타를 그대로 맞고 판은 실패다', not b and not hung(q) and q.lost == lose3(k) and not any(q.tiers), (b, hung(q)[:3], q.lost, q.tiers))
    for n in range(1, 5): k = f'fade{n}'; q = w.round(n, {D3[k]['hits'][0] - 1: 'H'}); b = again(w, q, n); ck(f'{k}: 첫 타에 맞춰 누른 채로 있으면 그 타만 막고 판은 실패다', not b and not hung(q) and q.tiers == [3] + [0] * (len(D3[k]['hits']) - 1), (b, hung(q)[:3], q.lost, q.tiers))
    w.errors()


def press():
    """타격의 틱까지 일곱 틱 안에 새로 눌렀으면 막은 것으로 친다(틀의 2단계: 누른 틱이 0, #parW2 미만). 창은 난이도를 따른다(간고등어 여덟, 어려움 · 극한 여섯)"""
    w = World3()
    for n, i in ((4, 1), (4, 0), (1, 2)):
        k = f'fade{n}'; hs = D3[k]['hits']; got = {}
        for lead in range(0, 13):
            plan = perfect3(k); plan.pop(hs[i] - 1); plan[hs[i] - lead] = 'F'; q = w.round(n, plan); got[lead] = (hung(q) != [], q.tiers[i] if len(q.tiers) > i else None)
        near = [t for t in got if t <= hs[i] - (hs[i - 1] if i else 0) - 2]; ck(f'{k}: {hs[i]}틱의 타를 0 ~ 6틱 앞에 누르면 막은 것이고, 더 일찍 누르면 아니다', all(got[t][0] == (t < API3.FADE['parry']) for t in near), got); note(f'{k} {hs[i]}틱: 앞선 틱마다 (막은 것인가, 단계) {got}')
    w.errors()


# ===================================================================================================== 베지 않는다
def uncut():
    w = World3(); k = 'fade2'; q = w.round(2, perfect3(k), cut=None); h = hung(q); ck(f'베지 않으면 손은 {DROOP[0]} ~ {DROOP[1]}틱에 늘어져 있다가 돌아가고, 같은 판이 다시 온다', h and abs(h[0] - DROOP[0]) <= 1 and abs(h[-1] - DROOP[1]) <= 1 and not again(w, q, 2) and not cuts(q), (h[:1], h[-1:], again(w, q, 2)))
    got = {t: not again(w, w.round(2, perfect3(k), cut=t), 2) for t in (10, 40, 57, 59, 60, 61, 62, 70, 80, 83, 84, 85, 87)}; ck(f'손이 늘어져 있는 동안에 베어야 잘린다', all(v == (not DROOP[0] + 1 < t < DROOP[1]) for t, v in got.items() if t not in (*DROOP, DROOP[0] + 1, DROOP[1] + 1)), {t: '그대로' if v else '잘렸다' for t, v in got.items()}); note(f'그 틱에 베면: {({t: "그대로" if v else "잘렸다" for t, v in got.items()})}')
    for name, blow in (('평타', BASIC), ('베타 스킬', lambda w: skill_hit(w, 1)), ('버스트', lambda w: skill_hit(w, 5)), ('넉다운 스킬', lambda w: skill_hit(w, 2, down=1)), ('아주 센 한 타', lambda w: strike(w, 99999)), ('여러 타', lambda w: [strike(w, 40) for _ in range(5)])):
        q = w.round(2, perfect3(k), blow=blow); z = last_of(q); ck(f'{name}으로 베어도 손 하나, 체력 2 % 만 준다', cuts(q) == [f'{FELL[1]}/off'] and (z['hnd'], z['mhp']) == (2, LEFT[2] - HP2) and q.next == (PH['fade'], 'fade3') and not [x for x in q.plays if x in ('p3_stagger', 'p3_kd_fly', 'p3_grog_in')], (cuts(q), z['hnd'], z['mhp'], q.next, q.plays))
    w.errors()


BASIC = lambda w: strike(w, 40, basic=1)          # noqa: E731


def tries():
    """될 때까지 같은 판이 이어진다: 다른 패턴도 쉬는 틱도 끼지 않는다"""
    w = World3(light=True)
    for n in range(1, 6):
        w.fade(n); w.lock(False); r0 = len(w.rows); say = f'{n}번째 판을 열두 번 놓쳐도'
        for _ in range((NEXT + 4 * STOP) * 12): w.face(); w.P('curHealth', HPMAX); w.sc('#kd', 'sk') and w.fn('player/kd/up'); w.tick()
        rs = w.rows[r0:]; sq = seqf(rs); ck(f'{say} 같은 판만 다시 온다', set(sq) == {f'fade{n}'} and 11 <= len(sq) <= 13, sq); idle = max((len(list(g)) for z, g in itertools.groupby(x['pat'] == 0 for x in rs) if z), default=0); ck(f'{say} 판과 판이 {NEXT}틱마다 바로 이어진다', idle <= 1, idle); ck(f'{say} 체력도 떨어진 손도 그대로', {(x['mhp'], x['hnd'], x['ph']) for x in rs} == {(LEFT[n], n - 1, PH['fade'])}, sorted({(x['mhp'], x['hnd'], x['ph']) for x in rs}))
        if n < 5: w.until(lambda: w.sc('#pat') == D3[f'fade{n}']['tid'] and w.sc('#pt') <= 2, 120, '판이 다시 오지 않는다'); q = w.round(n, perfect3(f'fade{n}'), fresh=False); ck(f'{say} 다음에 해내면 다음 판으로 간다', q.next == (PH['fade'], f'fade{n + 1}') and last_of(q)['hnd'] == n, (q.next, last_of(q)['hnd']))
    w.errors()


def empty():
    w = World3()
    for n in range(2, 6):
        k = f'fade{n}'; d = D3[k]; gap = [t for t in BEAT if t not in d['hits']]; q = w.round(n, perfect3(k)); js = [e['pt'] for e in q.judged]; ck(f'{k}: 빈 박 {gap} 에는 치지 않는다', not [t for t in js if any(abs(t - g) <= 3 for g in gap)], js); s = [(e['pt'], e['n']) for e in q.of('snd') if any(g - 3 <= e['pt'] <= g + 1 for g in gap) and not any(h - 3 <= e['pt'] <= h + 5 for h in d['hits'])]; ck(f'{k}: 빈 박에는 칼 소리가 없다', not [x for x in s if any(y in x[1] for y in ('swing', 'strike', 'palm', 'zap'))], s); note(f'{k}: 빈 박의 소리 {s}, 번개 {[(e["pt"], e["n"]) for e in q.of("volt") if any(g - 9 <= e["pt"] <= g + 2 for g in gap)][:6]}')
    w.errors(); tapping()


def tapping():
    """전의 박자대로 빈 박에도 누르는 사람: 빈 박에 하나씩 헛누른 F 는 막은 F 와 같아서(fade/free) 다음 박의 F 를 받는다. 막은 것으로 치는 창(#parW2)의 처음 · 가운데 · 끝에서, 난이도마다 제 빠르기로"""
    for lv in (1, 3, 4):
        w = World3(lv=lv, pace=True); wide = w.sc('#parW2', 'tmp'); made = lambda q, n: hung(q) != [] if n < 5 else 'p3_last' in q.plays          # noqa: E731
        with group(f'난이도 {lv}: 빈 박에도 누른다'):
            for n in range(2, 6):
                k = f'fade{n}'; hs = list(D3[k]['hits']); gap = [t for t in BEAT if t not in hs]; bad = {}
                for lead in sorted({0, 1, wide // 2, wide - 1}):
                    q = w.round(n, {t - lead: 'F' for t in BEAT})
                    if q.hits != hs or not made(q, n): bad[lead] = (q.hits, q.tiers)
                for early, late in ((0, 1), (2, 2), (min(wide - 1, 5), 0)):          # 손은 고르지 않다: 빈 박은 늦게(또는 일찍), 진짜 박은 창의 끝에서. 빈 박의 세 틱 뒤부터 다음 박의 F 를 받는다
                    q = w.round(n, {**{g + late: 'F' for g in gap}, **{h - early: 'F' for h in hs}})
                    if q.hits != hs or not made(q, n): bad[f'빈 박 +{late}, 진짜 박 -{early}'] = (q.hits, q.tiers)
                ck(f'{k}: 다섯 박을 모두 눌러도 판을 해낸다', not bad, bad)
    w = World3(); real = {t: 'F' for t in D3['fade2']['hits'][:3]}; got = [hung(w.round(2, {**real, **{t: 'F' for t in more}, 54: 'F'})) != [] for more in ((46,), (43, 47), (40, 43, 46))]; ck('빈 박의 앞뒤로 한 번이나 두 번 누른 F 는 다음 박에 아무 값도 치르지 않고, 세 번 잇달아 두드리면(기억한 F 까지 헛누름이 둘이다) 다음 박의 F 가 약하게만 막는다', got == [True, True, False], got); w.errors()
    w = World3(pace=True); mash = lambda n, step, first: w.round(n, {}, act=lambda pt: {'f': w.s.t % step == first}); got = {(n, step): sum(made(mash(n, step, f), n) for f in range(step)) / step for n in (2, 4, 5) for step in (2, 3, 4, 5)}          # noqa: E731
    ck('쉬지 않고 누르는 F(세계의 두 틱 ~ 다섯 틱마다)로는 넷째 판을 해내지 못하고, 다섯째 판은 넷에 하나, 둘째 판도 늘 해내지는 못한다', not any(v for (n, _), v in got.items() if n == 4) and all(v <= .25 for (n, _), v in got.items() if n == 5) and all(v < .7 for v in got.values()), got); note(f'(판, 누르는 간격): 해낸 비율 {got}'); w.errors()


def inv():
    w = World3()
    for n in (1, 3, 5):
        k = f'fade{n}'; hs = list(D3[k]['hits']); bad = {}
        for name, blow in (('평타', BASIC), ('센 평타', lambda w: strike(w, 99999)), ('베타', lambda w: skill_hit(w, 1)), ('버스트', lambda w: skill_hit(w, 5)), ('넉다운', lambda w: skill_hit(w, 2, down=1)), ('그로기', cut_groggy)):
            for t in (3, 24, 50) if n < 5 else (3, 30, 50):
                q = w.round(n, {}, cut=None, at={t: blow}); z = last_of(q)
                if q.hits != hs or z['mhp'] != LEFT[n] or z['hnd'] != n - 1 or any(x['grg'] or x['down'] for x in q.rows) or [x for x in q.plays if x in ('p3_stagger', 'p3_kd_fly', 'p3_grog_in', 'p3_flinch')]: bad[name, t] = (q.hits, z['mhp'], z['hnd'], q.plays)
        ck(f'{k}: 도는 동안 무엇을 맞아도 체력도 동작도 그대로다', not bad, bad)
    w.errors()


# ===================================================================================================== 다섯째 판
def quiet():
    w = World3(); q = w.round(4, perfect3('fade4'), after=0); w.fade(5); mus = w.sc('#mbMusPh', 'mb'); r0, e0 = len(w.rows), len(w.ev); q = w.round(5, perfect3('fade5')); a, b = QUIET3['fade5']; s = [(e['pt'], e['k'], e['n']) for e in q.ev if e['k'] in ('snd', 'starsnd', 'star', 'fx', 'fx3', 'volt', 'don') and e['pat'] == q.tid and a <= e['pt'] <= b and not e['n'].endswith('/off')]; ck(f'다섯째 판: {a} ~ {b}틱에 소리도 그림도 번개도 없다', not s, s); ck('음악이 멎어 있다', mus == 0 and w.sc('#mbMusPh', 'mb') == 0, (mus, w.sc('#mbMusPh', 'mb')))
    mv = {t: m for t, m in q.moved().items() if t <= 43}; ck('네 박 동안 움직이지 않는다', not mv, mv); w.run(120); ck('음악은 돌아오지 않는다', w.sc('#mbMusPh', 'mb') == 0, w.sc('#mbMusPh', 'mb'))
    q = w.round(4, perfect3('fade4'), fresh=True, after=6); m = [(e['pat'], e['pt'], e['n']) for e in q.of('music')]; ck('음악은 다섯째 판이 시작될 때 멎는다', any(x[2] in ('stop', 'halt') for x in m) and w.sc('#mbMusPh', 'mb') == 0, (m, w.sc('#mbMusPh', 'mb'))); q = w.round(3, perfect3('fade3')); ck('넷째 판까지는 음악이 이어진다', w.sc('#mbMusPh', 'mb') > 0, w.sc('#mbMusPh', 'mb')); w.errors()


def last():
    w = World3(); h = D3['fade5']['hits'][0]; L = API3.CLIPS3['p3_last'][2]
    for name, plan, met in (('퍼펙트', {h - 1: 'F'}, True), ('제때 막는다(5틱 앞)', {h - 5: 'F'}, True), ('누르고만 있다', {h - 20: 'H'}, False), ('놓친다', {}, False), ('닷지', {h - 1: 'S'}, None)):
        q = w.round(5, plan, after=60 if met else 0, limit=260); z = last_of(q)
        if met is None: note(f'마지막 한 번을 닷지하면: 다음 {q.next}, 잃은 체력 {q.lost}, 클립 {q.plays}'); ck('마지막 한 번을 닷지로 넘기지는 못한다', 'p3_last' not in q.plays and q.next == (PH['fade'], 'fade5'), (q.next, q.plays)); continue
        if not met: ck(f'{name}: 다시 온다', q.next == (PH['fade'], 'fade5') and 'p3_last' not in q.plays, (q.next, q.plays, q.lost)); continue
        t0 = next((e['t'] for e in q.of('play', 'p3_last')), None); hold = [x['t'] for x in q.rows if x['hold']]; at = lambda e: e['t'] - t0 - sum(t0 < t <= e['t'] for t in hold)          # noqa: E731
        ck(f'{name}: p3_last 가 곧 시작한다', t0 is not None and t0 - next(e['t'] for e in q.judged) <= 7, t0 and t0 - q.judged[0]['t'])
        if t0 is None: continue
        got = {(e['k'], e['n']): at(e) for e in q.ev if (e['k'], e['n']) in (('snd', 'p3/away'), ('fx3', 'stick'), ('snd', 'p3/stick'), ('fx3', 'split'), ('snd', 'p3/split'))}; ck(f'{name}: 칼이 날아가 {L["stick"]}틱에 꽂히고 {L["split"]}틱에 원판이 갈라진다', len(got) == 5 and abs(got['snd', 'p3/away'] - L['fly']) <= 1 and all(abs(got[k, n] - L[n.split('/')[-1]]) <= 1 for k, n in got if not n.endswith('away')), got); b = next((x['t'] for x in q.rows if x['ph'] == PH['bare']), None); ck(f'{name}: {L["bare"]}틱에 빈손(#ph 8)', b and abs(b - t0 - sum(t0 < t <= b for t in hold) - L['bare']) <= 1, b and b - t0); ck(f'{name}: 체력은 {HP2} 가 남아 있다', z['mhp'] == LEFT[5] == HP2, z['mhp'])
    w.errors()


def bare():
    w = World3(); w.round(5, perfect3('fade5'), after=40); sn = w.snap(); e0, r0 = len(w.ev), len(w.rows); w.run(260, lambda: w.face() or {}); ev = w.ev[e0:]; z = w.rows[-1]; ck('빈손의 라이덴은 치지 않고 서서 기다린다', z['ph'] == PH['bare'] and not [e for e in ev if e['k'] in ('judge', 'hz')] and max(math.dist(x['pos'], w.rows[r0]['pos']) for x in w.rows[r0:]) < .03, (z['ph'], [e['n'] for e in ev if e['k'] in ('judge', 'hz')])); ck('그동안 음악은 없다', w.sc('#mbMusPh', 'mb') == 0, w.sc('#mbMusPh', 'mb')); mv = max(abs(wrap(a['yaw'] - b['yaw'])) for a, b in zip(w.rows[r0:], w.rows[r0 + 1:])); note(f'빈손: 한 틱에 가장 많이 도는 각도 {mv:.1f}')
    for name, blow in (('평타 하나', BASIC), ('약한 한 타(1)', lambda w: strike(w, 1, basic=1)), ('베타 스킬', lambda w: skill_hit(w, 1)), ('버스트', lambda w: skill_hit(w, 5)), ('넉다운 스킬', lambda w: skill_hit(w, 2, down=1))):
        w.back(sn); w.shift(0); blow(w); w.run(8); ph = w.sc('#ph') if w.body else None; ck(f'{name}이 싸움을 끝낸다', ph != PH['bare'], ph)
        for _ in range(400):
            if w.body is None: break
            w.face(); w.tick()
        ck(f'{name}: 끝까지 가서 아무것도 남지 않는다', w.body is None and not w.left() and not w.scheds() and not loose(w) and not w.state()['wt'], (w.body is not None, w.left(), w.scheds()[:3]))
    w.back(sn); w.shift(0); e0 = len(w.ev); w.cast(4, burst=True, ticks=90); ev = w.ev[e0:]; hits = [e['t'] for e in ev if e['k'] == 'dealt' and e['skill']]; over = next((x['t'] for x in w.rows if x['ph'] == PH['over'] and x['t'] >= ev[0]['t']), None)
    ck('템페스트로 끝내면 첫 검광이 아니라 마지막 큰 베기가 끝낸다', len(hits) > 3 and over and hits[-1] <= over <= hits[-1] + 1 and hits[-1] - hits[0] > 25, (hits, over))
    w.errors()


def kneel(w):
    """마지막 한 칼이 닿은 틱에 맨몸이 서는 자리(화면이 하얀 사이): 가까이 있으면 화면에서 플레이어의 왼쪽 옆, 멀거나 설 곳이 없으면 그 자리. 언제나 그를 본다"""
    d0, angs = API2.SPOTS2['kneel']; s = w.snap(); edge = (MID[0], MID[1] + 24.5)
    def near(cam): return lambda: w.place(3.2, x=MID[0], z=MID[1], cam=cam)
    def rim(): w.stand(edge[0], edge[1] - 3.2); w.put(*edge); w.face(); w.pl.rot = [0.0, 0.0]          # 경기장의 끝에서 바깥을 본다
    for name, do, moved in (('바로 앞', near(0.0), True), ('화면의 오른쪽 끝', near(-60.0), True), ('등 뒤', near(170.0), True), ('경기장의 끝에서 바깥을 볼 때', rim, False), ('12칸 밖', lambda: w.place(12.0, x=MID[0], z=MID[1]), False)):
        w.back(s); w.shift(0); do(); w.tick(); old = w.body.pos[::2]; BASIC(w); w.run(2); r = w.rows[-1]; look = abs(wrap(yaw_to(r['pos'], r['at']) - r['yaw'])) < 2; away = math.dist(old, r['pos'])
        ck(f'마지막 한 칼 뒤의 자리: {name}: ' + (f'화면의 {angs[0]}도 {d0}칸에 서서' if moved else '그 자리에서') + ' 플레이어를 본다', w.sc('#ph') not in (PH['bare'], PH['fade']) and look and abs(r['y'] - 201) < .01 and (abs(r['d'] - d0) < .1 and abs(r['ang'] - angs[0]) < 2 if moved else away < .1), (w.sc('#ph'), round(r['d'], 2), round(r['ang']), round(away, 2), look, r['y']))
    w.back(s); w.shift(0)


def end():
    """끝나는 길: 맨몸의 라이덴이 플레이어를 보고 무릎을 꿇고 하늘을 올려다본다"""
    for name, bs in (('시험의 싸움', 0), ('스토리의 싸움', 1)):
        w = World3(); [w.s.cache.__setitem__(f'rlk:flow/door/{x}', []) for x in ('fade', 'won')]; w.round(5, perfect3('fade5'), after=40); w.sc('#flBs', 'fl', bs); e0, r0 = len(w.ev), len(w.rows)
        if bs: w.sc('#mbTest', 'mb', 0)
        else: kneel(w); e0, r0 = len(w.ev), len(w.rows)
        BASIC(w); t = 0; hit = w.P('curHealth')
        for t in range(500):
            if w.body is None or any(e['n'] == 'flow/door/won' for e in w.ev[e0:]): break
            w.tick()
        ev, rs = w.ev[e0:], [x for x in w.rows[r0:] if x['pos'] is not None]; st = [e['n'] for e in ev if e['k'] == 'story']; pl = [e['n'] for e in ev if e['k'] == 'play']; ck(f'{name}: 마지막 한 칼 뒤 {t}틱에 끝난다', 60 <= t < 400, (t, pl)); ck(f'{name}: 끝나는 길', ('flow/door/won' in st and st.count('flow/door/won') == 1) if bs else (w.body is None and 'flow/door/won' not in st), st); j = [e['pt'] for e in ev if e['k'] == 'judge']; ck(f'{name}: 끝난 뒤에는 치지 않는다, 플레이어의 체력도 그대로', not j and w.P('curHealth') == hit, (j, hit, w.P('curHealth')))
        inv_ = [x['inv'] for x in rs[3:]]; ck(f'{name}: 끝나는 동안 라이덴은 더 맞지 않는다', all(inv_), (len(inv_), inv_.count(False))); z = next((x for x in rs[len(rs) // 2:] if x['vis']), rs[-1]); ck(f'{name}: 플레이어를 보고 있고 화면 안이다', abs(wrap(yaw_to(z['pos'], z['at']) - z['yaw'])) < 25 and not seen_at((z['pos'][0], 201.8, z['pos'][1]), z['at'], z['cam']), (round(wrap(yaw_to(z['pos'], z['at']) - z['yaw'])), seen_at((z['pos'][0], 201.8, z['pos'][1]), z['at'], z['cam']))); note(f'{name}: 마지막 한 칼 뒤 {t}틱; 클립 {pl}; 이야기 {st}')
        if bs: w.fn('mboss/cleanup'); w.sc('#flBs', 'fl', 0)
        w.run(3); ck(f'{name}: 남는 것이 없다', w.body is None and not w.left() and not w.scheds() and not [e for e in w.s.ents if e.alive and any(x.startswith('rlk_rd_') for x in e.tags)] and not w.state()['wt'], (w.left(), w.scheds()[:3], w.state()['wt'])); w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')
    for at in (20, 55):          # 무릎을 꿇는 동안과, 화면이 벌써 어두워지는 동안의 /reload: 검은 화면은 한 번만 덮이고 한 번만 끝난다
        w = World3(); [w.s.cache.__setitem__(f'rlk:flow/door/{x}', []) for x in ('fade', 'won')]; w.round(5, perfect3('fade5'), after=40); w.sc('#flBs', 'fl', 1); w.sc('#mbTest', 'mb', 0); e0 = len(w.ev); BASIC(w)
        w.until(lambda: w.sc('#at') >= at and w.sc('#ph') == PH['over'], 200); cut_reload(w)
        for t in range(300):
            if w.body is None or any(e['n'] == 'flow/door/won' for e in w.ev[e0:]): break
            w.tick()
        st = Counter(e['n'] for e in w.ev[e0:] if e['k'] == 'story'); ck(f'끝의 {at}틱에 /reload: 화면은 한 번 어두워지고 싸움은 한 번 끝난다', st['flow/door/fade'] == 1 and st['flow/door/won'] == 1, (dict(st), t)); w.errors('모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 시험 번호 · 거리
def tests():
    w = World3(); w.ready(wait=2); w.go(85, lock=False); w.until(lambda: w.sc('#pat') == D3['fade5']['tid'], 300, '85 로 다섯째 판에 가지 않는다'); w.tick(); z = w.rows[-1]; ck('85: 손 넷이 떨어진 뒤의 다섯째 판', (z['ph'], z['hnd'], z['mhp']) == (PH['fade'], 4, HP2), (z['ph'], z['hnd'], z['mhp'])); off_ = {e['n'].split('/')[0] for e in w.ev if e['k'] == 'hand'}; ck('85: 떨어진 손 넷이 그려진다', off_ == set(FELL), off_); w.ready(wait=2); w.go(86, lock=False); w.until(lambda: w.sc('#ph') == PH['bare'], 300, '86 으로 빈손이 되지 않는다'); ck('86: 빈손', w.B('mhpC') == HP2, w.B('mhpC'))
    for x in (1.6, 5.0, 12.0):          # 멀리서 10 % 에 닿으면 라이덴이 눈앞에 온다
        w.ready(x, wait=2, n='low'); w.go(84, lock=False); w.until(lambda: w.sc('#pat') == D3['fade1']['tid'], 300, '사라지는 박자가 시작되지 않는다'); w.run(10, lambda: w.face() or {}); r = w.rows[-1]; ck(f'{x}칸에서 시작해도 첫 판에는 눈앞에 서 있다', API.NEAR - .4 <= r['d'] <= API.FAR + .3 and not seen_at((r['pos'][0], 202.6, r['pos'][1]), r['at'], r['cam']), (round(r['d'], 2), round(r['ang'])))
    for name, f in {'뒤로': lambda w: w.walk(WALK), '오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '앞으로': lambda w: w.walk(-WALK)}.items(): q = w.round(1, {}, move=f, cut=None); ck(f'{name} 걸어도 다섯 타가 닿는다', q.hits == list(BEAT), (q.hits, fmt([(q.at(h) or last_of(q))['d'] for h in BEAT])))
    w.fade(1); w.lock(False); r0 = len(w.rows); [(w.walk(.28), w.tick()) for _ in range(88 * 3)]; rs = w.rows[r0:]; ck('달아나도 판은 넘어가지 않는다', rs[-1]['hnd'] == 0 and rs[-1]['ph'] == PH['fade'], (rs[-1]['hnd'], rs[-1]['ph'])); note(f'달아나면: 판마다의 거리 {fmt([x["d"] for x in rs[::44]])}, 맞은 수 {len([e for e in w.ev if e["k"] == "judge" and e["t"] >= rs[0]["t"]])}'); w.errors()


def cost():
    w = World3(); w.count_lines()
    for n in range(1, 6):
        q = w.round(n, perfect3(f'fade{n}')); z = [(x['pt'], a, b) for x, a, b in zip(q.rows, q.cmds, q.mine) if x['pat'] == q.tid and x['pt'] > 1]; m, l = (sum(x[i] for x in z) / len(z) for i in (1, 2)); a, b = max(z, key=lambda x: x[1]), max(z, key=lambda x: x[2]); ck(f'fade{n}: 온 게임이 한 틱에 평균 1,000 · 한 번에 1,900까지, 모듈의 줄이 평균 70 · 한 번에 240까지', m <= 1000 and a[1] <= 1900 and l <= 70 and b[2] <= 240, (round(m), a[:2], round(l), (b[0], b[2]))); note(f'fade{n}: 온 게임 평균 {m:.0f}, 가장 많이 {a[1]}({a[0]}틱); 모듈의 줄 평균 {l:.0f}, 가장 많이 {b[2]}({b[0]}틱)')
    w.errors()


for part in PARTS: globals()[part]()
done()
