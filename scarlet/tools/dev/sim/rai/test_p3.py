"""test_p3.py: 라이덴 3페이즈의 싸움(체력 60 ~ 10 %)의 패턴 열다섯과 그 둘레. 기대하는 값은 손으로 적은 설계의 표(lib3.D3)의 것이다. 사라지는 박자는 test_fade 가, 갑주가 벗겨지는 장면은 test_out 이 본다.

    python3 -B test_p3.py <팩> [부분[:패턴,…] …]

still   가만히 서서 다 맞는다: 타격의 틱 · 판정의 모양 · 세기 · 밀어냄 · 별 · 번개 · 멈춤의 스위치 · 발을 떼는 틱과 도는 것 · 거리 · 남는 것
parry   다 퍼펙트로 막는다(손바닥과 별은 닷지): 빈틈의 클립과 길이 · 균형 · 멈춤은 마지막 타에서만 · 셋째가 퍼펙트면 손바닥이 오지 않는다          held    F 를 꾹 누르고 있다: 막기는 한 번뿐이다 · 첫 타에 맞춰 눌렀으면 그 타만 막는다
tiers   누르는 때마다: 피해와 빈틈, 난이도 다섯          dodge   타마다 한 번 닷지한다: 그 타는 맞지 않고 나머지는 제 틱에          miss    한 타씩 놓친다: 빈틈의 조건(마지막 · 네 번 다 · 셋째 · 별)
blinks  순간이동: 감춰지는 틱 · 자리 · 화면 안 · 감춰진 동안 맞지 않음          throw   던진 칼: 닿는 틱 · 한 번만 · 튀어 오름 · 걸음          rift    소용돌이: 자리 · 화면 안 · 열리는 틱 · 팔 · 경기장의 끝
five    오프닝의 검기: 쥐는 틱 · 고요 · 막기 셋 · 갈라짐 · 다시 오는 때 · 스킬          star    다섯 줄의 별: 줄마다 가운데를 지난다 · 한 번 터진다 · 남지 않는다          catch   칼 잡는 손: 욕심 · 참기 · 스킬 · 확률
walk    걷는 플레이어          dist    1.5 ~ 14칸에서 시작하기          order   풀어 놓은 싸움의 차례          floors  35 % · 10 % 를 한 타에 넘지 못한다          ready   싸움의 시작: 체력 · 균형 · 음악 · 130 %, 빈틈의 150 %
reel    스킬에 맞음          groggy  균형이 바닥난다          down    넉다운 스킬          cost    한 틱의 명령"""
from lib3 import *  # noqa: F401,F403

NAMES = ('still', 'parry', 'held', 'tiers', 'dodge', 'miss', 'blinks', 'throw', 'rift', 'five', 'star', 'catch', 'walk', 'dist', 'order', 'floors', 'ready', 'reel', 'groggy', 'down', 'cost')
PARTS, ONLY = parts(NAMES)
EPS = .012
SLOW, SAFE_T = 8, 19          # 퍼펙트 닷지: 세계가 멎는 틱의 수, 그 뒤로 맞지 않는 진짜 틱
FIGHT = [k for k in RUN3 if k != 'caught']          # 붙잡힌 칼은 칼 잡는 손의 이어진 것이다(catch)
def keys(all_=FIGHT): return [k for k in all_ if ONLY is None or k in ONLY]
def freezes(r): return [b['t'] for a, b in zip(r.rows, r.rows[1:]) if b['hold'] and not a['hold']]
IDLE = ('p3_idle', 'p3_walk', 'p3_side', 'p3_arrive')          # 패턴이 아닌 클립
def clips(r): return [n for n in r.plays if not n.startswith(IDLE)]
BASIC = lambda w: strike(w, 40, basic=1)          # noqa: E731


# ===================================================================================================== 어느 패턴에나 맞아야 하는 것
def common(w, r, key, name='', struck=False):
    """맞지 않았으면 체력이 그대로이고, 몸이 겹치지 않고(별의 가로지르기는 지나간다), 균형은 0 ~ 20 이다"""
    d_ = D3[key]['hits']; rs = [x for x in r.rows if x['ph'] == PH['p3']]; t = f'{key}{": " + name if name else ""}'
    if not struck: ck(f'{t}: 체력은 그대로', rs and {x['mhp'] for x in rs} == {w.hp3}, {x['mhp'] for x in rs})
    ck(f'{t}: 균형은 {PIPS3}칸까지', all(0 <= x['bal'] <= PIPS3 and x['bmax'] == PIPS3 for x in rs), {(x['bal'], x['bmax']) for x in rs}); dash = {t for h in d_[:5] for t in range(h - API3.STAR3['ticks'], h + 2)} if key == 'star' else (); near = [(x['pt'], round(x['d'], 2)) for x in rs if not x['gone'] and x['d'] < API.BODY['rule'] - .03 and not (x['pat'] and x['pt'] in dash)]; ck(f'{t}: {API.BODY["rule"]}칸보다 가까워지지 않는다', not near, near[:6])


def shape_ok(e, h, at):
    """판정이 약속표의 타와 같은가: 막을 수 있는가 · 밀어냄 · 넘어뜨림, 그리고 몸에서 치는 부채꼴 · 줄 · 원은 치수와 자리까지. 소용돌이의 팔은 반지름, 검기는 앞의 셋만"""
    flag = (e['kb'], int(e['np'] > 0), e['st']) == (h.kb, int(h.mode == 'S'), h.strong); far = math.dist(e['pos'][::2], at['pos'])
    if h.shape in ('fly', 'wave'): return flag, (e['kb'], e['np'], e['st'])
    dims = (e['r'] / 10, e['ang']) if h.shape == 'sector' else (e['r'] / 10, e['hw'] / 10) if h.shape == 'line' else (e['r'] / 10,); here = h.shape == 'rift' or h.kind in ('burst', 'dash') or far < .3
    return flag and here and all(abs(a - b) < .02 for a, b in zip(dims, h.dims)), (dims, round(far, 2), e['kb'], e['np'], e['st'])


def allowed(key):
    """몸을 옮겨도 되는 틱: 발을 떼는 창(MOVES3) · 떨어지는 동안 · 가로지르는 동안"""
    out = {t for a, b in API3.MOVES3.get(key, ()) for t in range(a, b + 1)}
    if key == 'throw': out |= set(range(20, D3[key]['hits'][1] + 1))
    if key == 'star': out |= {t for h in D3[key]['hits'][:5] for t in range(h - API3.STAR3['ticks'], h + 1)}
    return out


def fast(key, pt):
    """그 틱에 옮길 수 있는 가장 먼 거리"""
    if key == 'star' and any(h - API3.STAR3['ticks'] <= pt <= h for h in D3[key]['hits'][:5]): return (API3.STAR3['d'] + API3.STAR3['past']) / API3.STAR3['ticks'] + .3
    return API.LUNGE if any(h - x.lock < pt < h for h, x in zip(D3[key]['hits'], API3.HITS3[key])) and key != 'throw' else API.STEP


def body_ok(r, key):
    """발을 떼는 틱 · 빠르기 · 도는 빠르기 · 잠근 뒤에는 돌지 않는다 · 서 있어야 하는 틱 · 멈춤의 스위치"""
    d, hs = D3[key], API3.HITS3[key]; gone = {x['pt'] for x in r.pat if x['gone']}; mv = {t: m for t, m in r.moved().items() if t not in gone and t - 1 not in gone}; ok = allowed(key)
    ck(f'{key}: 발을 떼는 창에서만 움직인다', set(mv) <= ok, {t: m for t, m in mv.items() if t not in ok}); ck(f'{key}: 한 틱에 옮기는 거리는 정해진 만큼까지', all(m <= fast(key, t) + EPS for t, m in mv.items()), {t: (m, fast(key, t)) for t, m in mv.items() if m > fast(key, t) + EPS})
    tn = {t: a for t, a in r.turned().items() if t not in gone and t - 1 not in gone}
    if key != 'star': ck(f'{key}: 한 틱에 {API.TURN}도까지 돈다', all(a <= API.TURN + .5 for a in tn.values()), {t: a for t, a in tn.items() if a > API.TURN + .5})
    lock = {t for h, x in zip(d['hits'], hs) if x.shape not in ('fly', 'rift') for t in range(h - x.lock + 1, h + 1)}; ck(f'{key}: 겨눔을 잠근 뒤 타격까지 돌지 않는다', not [t for t in tn if t in lock], {t: a for t, a in tn.items() if t in lock})
    still_ = {t for a, b in API3.STILL3.get(API3.PAT3[key].clip, ()) for t in range(a + 1, b + 1)}; q = {t: m for t, m in mv.items() if t in still_}; ck(f'{key}: 서 있어야 하는 틱에 움직이지 않는다', not q, q); last = API3.ev('p3_rift', API3.RIFT3['pull']) if key == 'rift' else d['hits'][-1]          # 소용돌이의 셋째는 퍼펙트로 막으면 마지막 타다
    if d['tempo']: bad = {x['pt']: x['on'] for x in r.pat if not x['hold'] and x['on'] != int(x['pt'] >= last)}; ck(f'{key}: 멈춤의 스위치는 마지막 타의 틱까지 0', set(bad) <= {0, last, last - 1}, bad)
    else: ck(f'{key}: 멈춤의 스위치는 늘 1', all(x['on'] == 1 for x in r.pat), [x['pt'] for x in r.pat if x['on'] != 1])


# ===================================================================================================== 가만히
def still():
    w = World3(); w.count_lines()
    for key in keys():
        with group(f'{key}: 가만히 서서 다 맞는다'): said = still_one(w, key)
        note(said)
    w.errors()


def still_one(w, key):
    d, p, hs = D3[key], API3.PAT3[key], API3.HITS3[key]; r = w.play(key, after=30)
    if not ck(f'{key}: 시작해서 클립의 끝 {d["ln"]}틱에 놓는다', r.started and r.end is not None and r.pat[-1]['pt'] == d['ln'] - 1, (r.started, r.end, r.pat[-1:] and r.pat[-1]['pt'], d['ln'])) and not r.started: return '시작하지 않는다'
    ck(f'{key}: 타격의 틱 {d["hits"]}, 그 밖에는 없다', r.hits == list(d['hits']), [(e['pt'], e['src'], e['dodged']) for e in r.of('judge')]); by = {x['t']: x for x in r.rows}; mine = list(zip(d['hits'], hs)); made = r.of('hz')
    ok = [shape_ok(e, h, by[e['t']]) for e, (_, h) in zip(made, mine)]; ck(f'{key}: 판정이 타격의 틱에 치도록 놓이고, 모양과 값이 약속표대로', [e['pt'] + e['tell'] for e in made] == [t for t, _ in mine] and all(a for a, _ in ok), [(e['pt'], h.event, q) for e, (_, h), (a, q) in zip(made, mine, ok) if not a] or [(e['pt'], e['tell']) for e in made])
    ck(f'{key}: 세기 {d["pct"]} % = {lose3(key)}', r.lost == lose3(key), r.lost); push = [e['v'] for e in r.of('push') if e['v']]; ck(f'{key}: 밀어내는 것은 마지막 타뿐, 넘어뜨리는 타 {d["strong"]}', len(push) == int(not d['strong']) and len(r.of('struck')) == len(d['strong']), (push, len(r.of('struck'))))
    ck(f'{key}: 금빛 별은 {d["stars"]} 틱에만, 도우미 소리도 같은 틱', tuple(r.ticks('star')) == d['stars'] == tuple(r.ticks('starsnd')), (r.ticks('star'), r.ticks('starsnd'))); ck(f'{key}: 보라 별은 {d["signs"]} 틱에만', tuple(r.ticks('fx', 'star_v')) == d['signs'] * (2 if key == 'rift' else 1), r.ticks('fx', 'star_v'))          # 양옆의 두 손바닥에 하나씩
    if key == 'empty': out = r.ticks('outline'); ck('empty: 칠 빈손에만 윤곽선이 보라 별과 함께', tuple(out) == d['signs'], out)
    ck(f'{key}: 클립은 {p.clip} 하나', clips(r) == [p.clip], r.plays); v = volts3(r, key); ck(f'{key}: 벨 손과 칼의 번개가 표(VOLT3)대로 바뀐다', not v, dict(list(v.items())[:6])); body_ok(r, key); common(w, r, key)
    js = r.judged; land = {'throw': {1: API3.DROP3['land']}}.get(key, {}); bad = [(e['pt'], round(e['d'], 2)) for i, (e, h) in enumerate(zip(js, hs)) if h.shape in ('sector', 'line', 'disc') and h.kind not in ('dash', 'burst') and not (abs(e['d'] - land[i]) < .35 if i in land else API.NEAR - .1 <= e['d'] <= API.FAR + .1)]; ck(f'{key}: 칼이 닿는 거리에서 친다({API.NEAR} ~ {API.FAR}칸)', not bad, (bad, r.reach))
    aim = {h: round(abs(wrap(yaw_to(r.at(h)['pos'], r.at(h)['at']) - r.at(h)['yaw']))) for h, x in zip(d['hits'], hs) if r.at(h) and x.kind not in ('dash', 'burst')}; ck(f'{key}: 칠 때 플레이어를 본다', all(a < 25 for a in aim.values()), aim)
    ck(f'{key}: 빈틈이 없다', r.opening() is None, r.opening()); ck(f'{key}: 끝난 뒤에 남은 것이 없다', not quiet3(w) and not r.rows[-1]['inv'] and not w.left(fx=False), (quiet3(w), r.rows[-1]['inv'], w.left(fx=False)))
    mean = sum(x for x, y in zip(r.cmds, r.rows) if y['pat'] == r.tid) / max(1, len(r.pat)); ck(f'{key}: 한 틱의 명령(온 게임)이 평균 900, 한 번에 1,400까지', mean <= 900 and max(r.cmds) <= 1400, (round(mean), max(r.cmds))); return f'{key}: 타격 {r.hits}, 잃은 체력 {r.lost}; 거리 {r.reach}, 옮긴 길 {sum(r.moved().values()):.2f}칸; 한 틱의 명령 평균 {mean:.0f}, 가장 많이 {max(r.cmds)}'


# ===================================================================================================== 다 막는다
def toward(w):
    """빈틈이면 라이덴에게 달려간다(멀리서 휘청한 검기의 빈틈)"""
    if w.sc('#opn') and w.rows[-1]['d'] > 2.6: w.walk(-.28, keep=2.4)
    else: w.face()


def parry():
    w = World3()
    for key in keys():
        d, p = D3[key], API3.PAT3[key]; r = w.play(key, perfect3(key), move=toward, after=20); js = r.judged; n = 3 if key == 'rift' else len(d['hits']); guard = d['kind'][:n].count('F')
        with group(f'{key}: 다 막는다'):
            ck(f'{key}: 타격 {d["hits"][:n]}: 막을 것 {guard}번은 퍼펙트 패링, 나머지는 퍼펙트 닷지, 피해 0', r.hits == list(d['hits'][:n]) and all(e['parT'] == 3 if k == 'F' else e['pdg'] for e, k in zip(js, d['kind'])) and not any(r.lost), [(e['pt'], e['parT'], e['dodged'], e['pdg'], e['src']) for e in js]); common(w, r, key)
            want = guard + (API3.FIVE3['pips'] if key == 'five' else 0); z = r.rows[-1]; got = PIPS3 - min(x['bal'] for x in r.rows if x['ph'] == PH['p3']); ck(f'{key}: 균형이 {want}칸 준다', got == want or key == 'five' and got == API3.FIVE3['pips'], got)
            if key == 'five': note(f'오프닝의 검기를 퍼펙트로 막으면 균형이 {got}칸 준다(약속: 세 칸. 퍼펙트 패링의 한 칸이 그 안에 드는지는 약속표에 없다)')
            fz = freezes(r); stop = [t for t in fz if not any(0 <= t - e['t'] <= SAFE_T and e['pdg'] for e in js)]; last = js[-1]['t'] if js else 0; ck(f'{key}: 막은 멈춤은 마지막 타에서만', len(stop) == int(d['kind'][n - 1] == 'F') and all(t >= last for t in stop), (stop, fz, last))
            ok, o = (r.opening() is None, r.opening()) if key == 'catch' else open3(r, key)
            if key == 'five': ok = o is not None and o[0] == p.open and 62 <= o[1] <= 62 + API3.WAIT_OPEN['five']['most'] + 1
            ck(f'{key}: 빈틈 {p.open if key != "catch" else "없다"} {d["op"] if key != "catch" else ""}틱', ok, o); ck(f'{key}: 클립의 차례', clips(r) == [p.clip, *([p.open] if key != 'catch' else [])], r.plays); ck(f'{key}: 끝난 뒤에 남은 것이 없다', not quiet3(w) and not z['inv'], (quiet3(w), z['inv']))
    w.errors()


# ===================================================================================================== 꾹 누르고 있는 F
def held():
    """막기는 누를 때마다 한 번이다(사용자 12-27): 계속 누르고 있어도 창이 지난 뒤의 타는 그대로 맞는다"""
    w = World3(light=True)
    for key in keys():
        d = D3[key]; r = w.play(key, {max(1, d['hits'][0] - 14): 'H'}, after=6); ck(f'{key}: 첫 타 14틱 앞부터 누르고만 있으면 모든 타를 그대로 맞는다', r.hits == list(d['hits']) and r.lost == lose3(key) and not any(r.tiers), (r.hits, r.lost, lose3(key), r.tiers))
        ck(f'{key}: 빈틈이 없고 균형도 그대로', r.opening() is None and r.rows[-1]['bal'] == PIPS3, (r.opening(), r.rows[-1]['bal']))
        if key == 'five': ck('five: 그대로 맞고 넘어진다. 다시 온다', len(r.of('struck')) == 1 and not r.rows[-1]['fvo'], (len(r.of('struck')), r.rows[-1]['fvo'])); continue
        n = len(d['hits']); r = w.play(key, {d['hits'][0] - 1: 'H'}, after=6)
        if n > 1: ck(f'{key}: 첫 타에 맞춰 누른 채로 있으면 그 타만 퍼펙트이고 나머지는 그대로 맞는다', r.tiers == [3] + [0] * (n - 1) and r.lost == [0, *lose3(key)[1:]], (r.tiers, r.lost, lose3(key)))
    w.errors()


# ===================================================================================================== 누르는 때
def tiers():
    for lv in LV:
        w = World3(lv=lv, light=True)
        for key, i in (('pass', 0), ('pass', 2), ('throw', 0), ('five', 0)):
            if ONLY and key not in ONLY: continue
            d = D3[key]; h = d['hits'][i]; w.ready(d['at'], n=home(key), wait=2); w.begin(key)
            for _ in range(200):
                if w.sc('#pat') == d['tid'] and w.sc('#pt') == h - 14: break
                w.face(); w.tick()
            sn = w.snap(); got, opn, lost = [], [], []
            for lead in range(13):
                w.back(sn); n = len(w.ev)
                for _ in range(25 if key == 'five' else 17): w.face(); w.tick(f=w.sc('#pt') + 1 == h - lead and w.sc('#pat') == d['tid'])          # five: 퍼펙트의 멈춤이 풀린 뒤에 빈틈이 선다
                j = [e for e in w.ev[n:] if e['k'] == 'judge' and e['pt'] == h]; l = [e['v'] for e in w.ev[n:] if e['k'] == 'lose' and e['pt'] == h]; got.append(j[0]['parT'] if j else None); opn.append(w.sc('#opn') > 0); lost.append(l[0] if l else None)
            full_ = lose3(key, lv)[i]; cut = {3: 0, 2: full_ // 5, 1: full_ // 2, 0: full_}; ck(f'{key} {h}틱 · {LV[lv]}: 0 ~ 12틱 앞에 누르면 단계 {"".join(map(str, got))}, 단계마다의 피해', None not in got and 3 in got and 2 in got and all(b is not None and abs(b - cut[a]) <= 1 for a, b in zip(got, lost) if a is not None), (got, lost, cut))
            if key == 'five': ck(f'five · {LV[lv]}: 퍼펙트로 막아야만 빈틈이 온다', opn == [t == 3 for t in got], (got, opn))
        w.errors(f'{LV[lv]}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 닷지
def dodge():
    """표의 빠르기로 타마다 한 번 닷지한다. 난이도의 빠르기와 모든 틱은 test_evade3 이 본다"""
    w = World3(light=True)
    for key in keys():
        d = D3[key]; bad = {}
        for i, h in enumerate(d['hits']):
            r = w.play(key, {h - 1: 'S'}, after=1, wait=2); js = {e['pt']: e for e in r.judged}; e = js.get(h); late = [x for x in r.judged if e and e['t'] < x['t'] <= e['t'] + SAFE_T and not x['dodged']]
            if not e or not e['pdg'] or late: bad[h] = ('퍼펙트' if e and e['pdg'] else '퍼펙트 닷지가 아니다', [x['pt'] for x in late])
            if r.hits != list(d['hits'])[:len(r.hits)] or len(r.hits) != len(d['hits']): bad[h, '타격'] = r.hits
        ck(f'{key}: 타마다({len(d["hits"])}) 1틱 앞에 닷지하면 퍼펙트 닷지이고 {SAFE_T}틱 안에는 맞지 않으며, 나머지는 제 틱에 친다', not bad, dict(list(bad.items())[:5]))
    w.errors()


# ===================================================================================================== 놓친다
def miss():
    w = World3(light=True)
    for key in keys([k for k in FIGHT if D3[k]['win'] in ('last', 'all', 'third', 'burst')]):
        d, win = D3[key], D3[key]['win']; n = len(d['hits']); bad = []; key_ = {'last': n, 'third': 3, 'burst': n}.get(win)
        for i in range(1, n + 1):
            r = w.play(key, perfect3(key, skip=(i,)), after=3, wait=2); o = r.opening(); want = i != key_ if win != 'all' else False; lost = [v for v in r.lost if v]
            if (o is not None) != want: bad.append((i, '빈틈', o))
            if lost != ([] if key == 'rift' and i == 4 else [lose3(key)[i - 1]]): bad.append((i, '잃은 체력', r.lost))
            if key == 'rift' and (54 in r.hits) != (i == 3): bad.append((i, '손바닥', r.hits))
        ck(f'{key}: 한 타를 놓칠 때의 빈틈: {dict(last="마지막만 막으면 된다", all="네 번을 다 맞춰야 한다", third="셋째만 막으면 된다", burst="별만 피하면 된다")[win]}', not bad, bad[:4])
        plan = perfect3(key); i = (key_ or 1) - 1
        if d['kind'][i] == 'F': plan.pop(d['hits'][i] - 1); plan[d['hits'][i] - 5] = 'F'; r = w.play(key, plan, after=3, wait=2); js = {e['pt']: e['parT'] for e in r.judged}; ck(f'{key}: 5틱 앞에 눌러 막기만 하면 빈틈이 없다', r.opening() is None and js.get(d['hits'][i]) in (1, 2), (r.opening(), js))
        else: plan.pop(d['hits'][i] - 1); plan[d['hits'][i] - 8] = 'S'; r = w.play(key, plan, after=3, wait=2); js = {e['pt']: (e['dodged'], e['pdg']) for e in r.judged}; note(f'{key}: 8틱 앞에 닷지하면 {js.get(d["hits"][i])}, 빈틈 {r.opening()}')
    w.errors()


# ===================================================================================================== 순간이동
def gone3(r, key):
    """감춰진 틱 · 맞지 않는 틱 · 허물 · 번개 · 도착한 자리 · 화면 안 -> [까닭]"""
    d, clip, bad = D3[key], API3.PAT3[key].clip, []; at = {x['pt']: x for x in r.pat if not x['hold']}; row = {x['t']: x['pt'] for x in r.pat}
    for i, ((b, a), spot) in enumerate(zip(d['gone'], API3.BLINKS3[clip].values()), 1):
        q, z = at.get(b), at.get(a); n = a - b; bolt, move = (1, 2) if n == API3.STAR_SHOW else (API.BLINK['bolt'], API.BLINK['move']); want = list(range(b + 1, a))
        if not q or not z or any(t not in at for t in range(b, a + 1)): bad.append((b, spot, '틱이 없다')); continue
        for name, f in (('감춰진 틱', lambda x: x['gone']), ('보이지 않는 틱', lambda x: not x['vis']), ('맞지 않는 틱', lambda x: x['inv'])):
            got = [t for t in range(b, a + 1) if f(at[t])]
            if got != want: bad.append((b, spot, name, got, '약속', want))
        why = [spots3(spot, y['at'], y['cam'], at.get(b - 1, q)['pos'], at[b + move]['pos'], i) for y in (q, at.get(b - 1), at.get(b + 1)) if y]; bad += [(b, spot, why[0])] if all(why) else []          # 가장자리에서는 몸이 그 틱에 플레이어를 민다: 앞뒤 한 틱의 자리도 본다
        if spot == 'edge' and not any(standable(spot_place(q['at'], q['cam'], a_, d_)) for a_ in range(-40, 41, 10) for d_ in (9, 11, 14)): continue          # 보는 쪽에 물러날 자리가 없다: 화면 밖으로 간다
        for y, what in ((1.0, '몸'), (1.8, '머리')):
            u, v, deep = pic((z['pos'][0], 201 + y, z['pos'][1]), z['at'], z['cam'])
            if abs(u) > .98 or abs(v) > .98 or deep < .5: bad.append((a, spot, f'{what}이 화면 밖에 나타난다 ({u:.2f}, {v:.2f})'))
        if abs(wrap(yaw_to(z['pos'], z['at']) - z['yaw'])) > API.TURN + 2: bad.append((a, spot, '나타날 때 플레이어를 보지 않는다'))
        for k, w_ in (('out', b), ('in', b + move)):
            n_ = [row[e['t']] for e in r.of('ghost3', k) if b <= row.get(e['t'], -9) <= a]
            if n_ != [w_]: bad.append((b, spot, f'허물 {k}', n_, '약속', w_))
        n_ = [row[e['t']] for e in r.of('fx', 'bolt') if b <= row.get(e['t'], -9) <= a]
        if n_ != [b + bolt]: bad.append((b, spot, '번개가 꽂히는 틱', n_, '약속', b + bolt))
    return bad


def blinks():
    w = World3(light=True); hr = random.Random(7); places = [dict(x=MID[0] + math.cos(a) * d, z=MID[1] + math.sin(a) * d, yaw=y) for d, a, y in [(0, 0, 0), *((SAFE - 1.5, i * .9, hr.uniform(0, 360)) for i in range(7)), *((SAFE * .6, i * 1.3, hr.uniform(0, 360)) for i in range(4))]]
    for key in keys([k for k in FIGHT if D3[k]['gone']]):
        d = D3[key]; bad = {}
        for i, p in enumerate(places):
            u = way(p['yaw']); p = p if standable((p['x'] + u[0] * d['at'], p['z'] + u[1] * d['at'])) else dict(p, yaw=yaw_to((p['x'], p['z']), MID))          # 플레이어도 경기장 안에 선다
            for cam in ((0.0, 60.0, -110.0) if i == 0 else (hr.uniform(-80, 80),)):
                def look(w, c=p['yaw'] + 180 + cam): w.face(False); w.pl.rot = [c % 360, 0.0]          # 카메라는 라이덴이 아니라 정한 쪽만 본다
                r = w.play(key, perfect3(key), move=look, after=2, wait=1, **p); q = gone3(r, key) if r.started else ['시작하지 않는다']
                if q: bad[i, round(cam)] = q
                if r.hits != list(d['hits']): bad[i, round(cam), '타격'] = r.hits
        ck(f'{key}: 자리 {len(places)}곳에서 사라졌다가 화면 안의 약속한 자리에 나타나고, 타격은 같은 틱', not bad, (len(bad), dict(list(bad.items())[:3])))
        b, a = d['gone'][-1]; r = w.play(key, at={t: lambda w: (strike(w, 40), skill_hit(w, 1, down=1)) for t in range(b + 2, a)}, after=2, wait=2); ck(f'{key}: 감춰진 동안에는 때려도 스킬을 써도 닿지 않는다', r.rows[-1]['mhp'] == w.hp3 and r.hits == list(d['hits']) and 'p3_stagger' not in r.plays, (r.rows[-1]['mhp'], r.hits, r.plays))
    class Float(World3):
        """진짜 게임의 요는 float 이라, 옮긴 자리에서 본 것과 그 틱에 돌아서 본 것이 백분의 몇 도 다르다"""
        def call(self, fid, c, macro=None):
            r = super().call(fid, c, macro)
            if fid == 'rlk:mboss/mv/turn': b = self.body; b.rot = [b.rot[0] + .05, b.rot[1]]
            return r
    v = Float(); far = []
    def apart(w): w.face(); far.extend([w.sc('#pt')] * (w.sc('#pat') == D3['rift']['tid'] and w.sc('#gone') == 0 and any(math.dist(e.pos, w.body.pos) > .3 for e in w.s.ents if e.alive and 'rlk_rd_torso' in e.tags)))
    v.play('rift', perfect3('rift'), dist=2.4, move=apart, after=2); ck('rift: 순간이동한 뒤에는 리그가 몸과 같은 자리에 선다(옮긴 틱에 조금 돌아도)', not far, far[:6]); v.errors()
    w.errors()


# ===================================================================================================== 던진 칼
def throw():
    w = World3(); d = D3['throw']; F = API3.FLY3['throw']; seen = []
    def look(w): seen.append((w.sc('#pt') if w.sc('#pat') == d['tid'] else -1, [tuple(e.pos) for e in loose(w, ('rlk_rd_tb',))], w.av.pos[::2])); w.face()
    r = w.play('throw', move=look, after=4); th = [e['pt'] for e in r.of('fx3', 'thrown')]; ck(f'칼은 {THROW["out"]} 틱에 손을 떠난다', tuple(th) == THROW['out'], th); up = {t: ps for t, ps, _ in seen if ps}; want = {t for a, b in zip(THROW['out'], THROW['hit']) for t in range(a, b)}
    ck('날아가는 칼은 던진 틱부터 닿기까지만 있다', want <= set(up) | {THROW['hit'][0] - 1, THROW['hit'][1] - 1} and set(up) <= {t for a, b in zip(THROW['out'], THROW['hit']) for t in range(a, b + 2)}, sorted(up)); near = [[round(min(math.dist(p[::2], at) for p in ps), 2) for t, ps, at in seen if ps and a <= t < b] for a, b in zip(THROW['out'], THROW['hit'])]; ck('칼은 틱마다 플레이어에게 다가온다', all(len(q) > 1 and all(y < x for x, y in zip(q, q[1:])) for q in near), near)
    y_ = {round(p[1] - 201, 2) for ps in up.values() for p in ps}; ck(f'칼은 {F["y"]}칸 높이로 난다', y_ and all(abs(y - F['y']) < .3 for y in y_), y_); b = [e['pt'] for e in r.of('fx3', 'bounce')]; ck('칼은 닿은 틱에 번개가 되어 튀어 오른다(던질 때마다 한 번)', len(b) == 2 and all(0 <= x - h <= 1 for x, h in zip(b, THROW['hit'])), b)
    for x in (6.0, 7.5, 9.0):
        r = w.play('throw', dist=x, after=2, wait=2); ck(f'{x}칸에서 던져도 {F["ticks"]}틱 만에 닿는다', r.hits == list(d['hits']), r.hits); r = w.play('throw', perfect3('throw'), dist=x, after=2, wait=2); ck(f'{x}칸에서 다 막힌다', not any(r.lost) and [e['parT'] for e in r.judged] == [3] * 4, [(e['pt'], e['parT']) for e in r.judged])
    for name, f in {'오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '뒤로': lambda w: w.walk(WALK), '앞으로': lambda w: w.walk(-WALK)}.items():
        seen.clear(); r = w.play('throw', move=lambda w: (look(w), f(w)), after=4, wait=2); b = len(r.of('fx3', 'bounce')); left = [t for t, ps, _ in seen if ps and not any(a <= t <= h + 6 for a, h in zip(THROW['out'], THROW['hit']))]; ck(f'throw: {name} 걸어도 칼은 한 번씩만 치고 사라지며, 내려찍기와 끝의 베기는 제 틱에 온다', [h for h in r.hits if h in (32, 62)] == [32, 62] and sum(h not in (32, 62) for h in r.hits) <= 2 and b == 2 and not left, (r.hits, b, left)); note(f'throw: {name} 걸으면 맞는 틱 {r.hits}')
    r = w.play('throw', {17: 'S', 49: 'S'}, after=2, wait=2); ck('던진 칼을 닷지하면 지나가고, 같은 칼에 다시 맞지 않는다', len(r.hits) == 4 and all(e['dodged'] for e in r.judged[::2]), [(e['pt'], e['dodged']) for e in r.judged]); w.errors()


# ===================================================================================================== 소용돌이의 손
def rift():
    w = World3(); d, R = D3['rift'], API3.RIFT3; EV = {'h1': 8, 'h2': 18, 'h3': 28, 'h4': 42}
    def places(r, cam):
        """소용돌이가 열리는 틱마다 플레이어 둘레의 것이 약속한 각도 · 거리 · 높이에 있고 화면에 보이는가, 라이덴 쪽의 것은 그 팔이 들어가는 자리인가"""
        bad = {}
        for h, t in EV.items():
            x = r.at(t); vs = [e for e in r.of('fx3', 'vortex') if e['pat'] == r.tid and e['pt'] == t]; want = R['at'][h]
            if not x: continue
            f = way(x['yaw']); mine = [e for e in vs if math.dist(e['pos'][::2], x['at']) < 3.2]; hers = [e for e in vs if e not in mine]; got = [(wrap(yaw_to(x['at'], e['pos'][::2]) - x['cam']), math.dist(e['pos'][::2], x['at']), e['pos'][1] - 201) for e in mine]
            for a, q, y in want:
                if not any((q < .1 or abs(wrap(g[0] - a)) < 6) and abs(g[1] - q) < .15 and abs(g[2] - y) < .15 for g in got): bad[h, a] = ([fmt(g) for g in got], '약속', (a, q, y))
            hid = [s for e in mine for s in [seen_at(e['pos'], x['at'], x['cam'])] if s]
            if hid: bad[h, '보이지 않는다'] = hid
            if len(mine) != len(want): bad[h, '수'] = (len(mine), len(hers))
            if h != 'h4':
                o = R['own'][R['by'][h]]; p = (x['pos'][0] + o[0] * f[1] + o[2] * f[0], 201 + o[1], x['pos'][1] - o[0] * f[0] + o[2] * f[1])
                if not any(math.dist(e['pos'], p) < .35 for e in hers): bad[h, '라이덴 쪽'] = ([fmt(e['pos']) for e in hers], fmt(p))
        return bad
    for cam in (0.0, 40.0, -40.0):
        def look(w, c=180.0 + cam): w.face(False); w.pl.rot = [c % 360, 0.0]
        r = w.play('rift', move=look, after=2, wait=2); q = places(r, cam); ck(f'카메라가 {cam:.0f}도 비켜 볼 때: 소용돌이는 {tuple(EV.values())} 틱에 화면에서 정한 자리에 열린다', not q, q); arms = [(e['n'], e['pt']) for e in r.of('arm') if e['n'] != 'clear' and e['pat'] == r.tid]
        ck(f'카메라가 {cam:.0f}도: 팔 다섯이 열리는 틱에 나온다', arms == [('h1', 8), ('h2', 18), ('h3', 28), ('h4r', 42), ('h4l', 42)] or sorted(arms) == sorted([('h1', 8), ('h2', 18), ('h3', 28), ('h4r', 42), ('h4l', 42)]), arms); far = [(e['n'], round(min((math.dist(e['pos'], v['pos']) for v in r.of('fx3', 'vortex') if v['t'] == e['t']), default=9), 2)) for e in r.of('arm') if e['n'] != 'clear']; ck(f'카메라가 {cam:.0f}도: 팔은 소용돌이의 가운데에서 나온다', all(x < .3 for _, x in far), far); ck('팔마다 한 번씩만 친다', r.hits == list(d['hits']), r.hits)
    r = w.play('rift', perfect3('rift'), after=60, wait=2, cam=False); z = [e['n'] for e in r.of('arm') if e['pt'] == 42 and e['pat'] == r.tid]; o = r.of('play', 'p3_rift_open'); ck('셋째를 퍼펙트로 막으면 두 손바닥은 오지 않고, 라이덴이 끌려 나온다', r.hits == [20, 30, 40] and not z and len(o) == 1, (r.hits, z, r.plays))
    if o: q = [x for x in r.rows if x['t'] >= o[0]['t'] and not x['hold']]; g = [i for i, x in enumerate(q) if x['gone'] or not x['vis']]; n = API3.ev('p3_rift_open', 'open'); ck('끌려 나온 라이덴은 플레이어의 바로 앞, 화면 안에 엎어져 있다', q[n]['d'] <= 3.2 and not seen_at((q[n]['pos'][0], 201.9, q[n]['pos'][1]), q[n]['at'], q[n]['cam']) and not q[n]['inv'], (round(q[n]['d'], 2), q[n]['ang'], q[n]['inv'], g)); m = max((math.dist(a['pos'], b['pos']) for a, b in zip(q[n:], q[n + 1:n + 40])), default=0); ck('엎어져 있는 동안 옮겨지지 않는다', m < .03, m)
    ways = {'뒤로': lambda w: w.walk(WALK), '오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '앞으로': lambda w: w.walk(-WALK)}
    for name, f in ways.items(): r = w.play('rift', move=f, after=2, wait=2); ck(f'rift: {name} 걸어도 팔이 따라와 닿는다', r.hits == list(d['hits']), r.hits)
    w.play('rift', after=2, wait=2); left = sorted({t for e in w.s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_rf')}); ck('끝난 뒤에 소용돌이의 표식이 남지 않는다', not left, left)
    for _ in range(50): w.strafe(WALK); w.tick()
    e0, r0 = w.begin('rift')          # 사이에 아무것도 끊지 않고, 다른 자리에서 한 번 더
    while w.sc('#pat') == d['tid'] and len(w.rows) - r0 < 120: w.face(); w.tick()
    r = Run3(w, 'rift', e0, r0, len(w.rows), True); q = places(r, 0.0); ck('자리를 옮긴 뒤의 둘째 소용돌이도 플레이어의 둘레에 열리고, 네 번 다 맞는다', not q and r.hits == list(d['hits']), (q, r.hits))
    r = w.play('rift', move=lambda w: w.strafe(.28), after=2, wait=2); note(f'rift: 옆으로 달리면 맞는 틱 {r.hits}'); bad = {}
    for a in range(0, 360, 45):          # 경기장의 끝에 선 플레이어: 소용돌이와 팔이 경기장 밖에 서지 않는다
        u = way(a); px, pz = MID[0] + u[0] * 23.5, MID[1] + u[1] * 23.5
        for turn in (0, 90, 180):
            v = way(a + 180 + turn) if turn != 180 else way(a + 180); x, z = px + v[0] * 6.5, pz + v[1] * 6.5
            if not standable((x, z)): continue
            r = w.play('rift', after=2, wait=1, x=x, z=z, yaw=yaw_to((x, z), (px, pz)), dist=6.5); out = [(e['pt'], round(off(*e['pos'][::2]), 1)) for e in [*r.of('fx3', 'vortex'), *r.of('arm')] if e['n'] != 'clear' and off(*e['pos'][::2]) > RING + .3]
            if out or r.hits != list(d['hits']): bad[a, turn] = (out[:3], r.hits)
    ck('경기장의 끝에서도 소용돌이와 팔은 경기장 안에 서고 모두 닿는다', not bad, (len(bad), dict(list(bad.items())[:3])))
    r = w.play('rift', {19: 'S', 29: 'S', 39: 'S', 53: 'S'}, after=2, wait=2); ck('팔과 손바닥은 닷지할 수 있다', r.hits == list(d['hits']) and r.judged[0]['pdg'] and r.judged[-1]['dodged'], [(e['pt'], e['dodged'], e['pdg']) for e in r.judged]); w.errors()


# ===================================================================================================== 오프닝의 검기
def five():
    w = World3(); d = D3['five']; T = FIVE3; h = d['hits'][0]; again = API3.FIVE3['again']
    r = w.play('five', after=4); f = lambda n: [e['pt'] for e in r.of('fx3', n) if e['pat'] == r.tid]; ck(f'다섯 손이 쥐는 틱마다 번개가 칼에 떨어진다 {T["grip"]}', tuple(f('charge')) == T['grip'], f('charge')); g = [e['pt'] for e in r.of('snd', 'p3/grip')]; ck('쥘 때마다 소리가 하나', tuple(g) == T['grip'], g)          # noqa: E731
    ck(f'빛기둥은 {T["pillar"]}틱에 하나', len(f('pillar')) == 1 and abs(f('pillar')[0] - T['pillar']) <= 1, f('pillar')); a, b = QUIET3['five']; q = [(e['pt'], e['n']) for e in r.ev if e['k'] in ('snd', 'starsnd', 'star', 'fx', 'fx3') and e['pat'] == r.tid and a <= e['pt'] <= b]; ck(f'{a} ~ {b}틱에는 아무 소리도 그림도 새로 나지 않는다', not q, q); wv = [e['pt'] for e in r.of('fx3', 'wave')]; ck(f'검기는 {T["swing"]}틱에 칼을 떠나 {h}틱에 닿는다', wv == [T['swing']] and r.hits == [h], (wv, r.hits))
    x = r.at(20); ck('14칸 밖에서 칼을 든다', x and abs(x['d'] - 14) < .3, x and round(x['d'], 2)); ck('막지 않으면 20 % 와 넉다운', r.lost == lose3('five') and len(r.of('struck')) == 1, (r.lost, len(r.of('struck')))); z = r.rows[-1]; ck('막지 못했으므로 다시 온다', (z['fvn'], z['fvo']) == (1, 0), (z['fvn'], z['fvo'], z['fvw']))
    bad = {}
    for i, (px, pz) in enumerate([(MID[0] + math.cos(a) * q, MID[1] + math.sin(a) * q) for q, a in ((0, 0), (12, 0), (12, 2), (20, 1), (20, 3), (24, 5), (24, 0.5))]):          # 어디에 서 있어도 물러날 자리를 찾는다
        for cam in (0, 100, 200, 300):
            u = way(cam); w.ready(2.6, wait=1); w.stand(px - u[0] * 2.6 if standable((px - u[0] * 2.6, pz - u[1] * 2.6)) else px + u[0] * 2.6, pz - u[1] * 2.6 if standable((px - u[0] * 2.6, pz - u[1] * 2.6)) else pz + u[1] * 2.6); w.put(px, pz); w.face(False); w.pl.rot = [float(cam), 0.0]; e0, r0 = w.begin('five')
            for _ in range(92):
                if w.sc('#pat') != d['tid'] or w.sc('#pt') >= h: break
                w.face(False); w.pl.rot = [float(cam), 0.0]; w.tick()
            q = Run3(w, 'five', e0, r0, None, True); x = q.at(20); room = max((t / 4 for t in range(36, 57) if any(standable(spot_place((px, pz), cam, a, t / 4)) for a in range(-14, 15, 7))), default=0)
            if q.hits != [h] or not x or not standable(x['pos']) or x['d'] < min(9, max(room, 0)) - .3 or room >= 14 and abs(x['ang']) > 24: bad[i, cam] = (q.hits, x and (round(x['d'], 1), round(x['ang'])), f'앞으로 물러날 수 있는 거리 {room}')
    ck('어디에 서 있어도 멀리 물러나 겨누고, 검기는 같은 틱에 닿는다', not bad, (len(bad), dict(list(bad.items())[:4])))
    r = w.play('five', perfect3('five'), move=toward, after=2, wait=2); sp = r.of('fx3', 'wave_split'); ck('퍼펙트로 막으면 검기가 갈라진다', len(sp) == 1 and r.judged and 0 <= sp[0]['t'] - r.judged[0]['t'] <= 8 and not any(r.lost), ([e['t'] - r.judged[0]['t'] for e in sp], r.lost)); o = r.opening(); near = next((x['t'] for x in r.rows if x['opn'] > 0 and x['d'] <= 3.6), None); left = near and sum(x['opn'] > 0 and x['t'] >= near and not x['hold'] for x in r.rows); ck('달려가면 라이덴이 휘청한 채 기다린다: 닿은 뒤로 28틱 넘게 때릴 수 있다', o and o[0] == 'p3_five_open' and left and left >= 27, (o, left)); note(f'검기를 막고 달려가면: 빈틈 {o}, 3.6칸 안에 든 뒤의 틱 {left}, 기다린 틱(#own) {max(x["own"] for x in r.rows)}'); ck('막아 냈으므로 다시 오지 않는다', r.rows[-1]['fvo'] == 1, r.rows[-1]['fvo'])
    r = w.play('five', perfect3('five'), after=2, wait=2); o = r.opening(); ck(f'달려가지 않으면 {API3.WAIT_OPEN["five"]["most"]}틱까지 기다린 뒤 일어선다', o and abs(o[1] - 62 - API3.WAIT_OPEN['five']['most']) <= 2, o); r = w.play('five', perfect3('five'), at={h + 1: lambda w: w.place(2.6, x=w.body.pos[0], z=w.body.pos[2], yaw=w.body.rot[0])}, move=lambda w: w.put(*(w.body.pos[0] + way(w.body.rot[0])[0] * 2.6, w.body.pos[2] + way(w.body.rot[0])[1] * 2.6)) if w.sc('#opn') else w.face(), after=2, wait=2); o = r.opening(); ck('바로 곁에 있으면 기다리지 않고 60틱', o and abs(o[1] - 62) <= 2, o)
    for name, plan, held_ in (('막기만 하면(5틱 앞)', {h - 5: 'F'}, False), ('닷지하면', {h - 1: 'S'}, None)):
        r = w.play('five', plan, after=4, wait=2); z = r.rows[-1]; ck(f'{name} 빈틈이 없고 다시 온다', r.opening() is None and (z['fvn'], z['fvo']) == (1, 0) and not r.of('struck') and not r.of('fx3', 'wave_split'), (r.opening(), z['fvn'], z['fvo'], r.lost))
    # 다시 오는 때: 놓친 뒤 500틱마다, 모두 세 번까지
    w.ready(wait=2); w.B('mhpC', LOW); w.set(fvn=0, fvo=0); w.lock(False); r0 = len(w.rows); w.set(nx=d['tid'], rec=0, stg=0); at = []
    for _ in range(2600):
        w.face(); w.P('curHealth', HPMAX); w.B('bal', PIPS3); r = w.tick()
        if r['pat'] == d['tid'] and (not at or r['t'] > at[-1] + 100): at.append(r['t'])
    gap = [b - a for a, b in zip(at, at[1:])]; ck(f'놓치면 {again}틱쯤 뒤에 다시 오고(다음 한가한 때), 모두 {API3.FIVE3["most"]}번까지', len(at) == API3.FIVE3['most'] and all(again - 5 <= g <= again + 220 for g in gap), (len(at), gap, w.sc('#fvn')))
    # 스킬: 처음 한 번은 끊지 못한다
    for n, cut in ((0, False), (1, True)):
        bad = {}
        for t in (10, 30, 50, 62, 70):
            r = w.play('five', have=dict(fvn=n), at={t: lambda w: skill_hit(w, 1)}, after=3, wait=2, limit=200)
            if (r.hits == [h]) == cut or ('p3_stagger' in r.plays) != cut: bad[t] = (r.hits, r.plays)
        ck(f'{"두 번째부터는 스킬이 끊는다" if cut else "처음 한 번은 스킬로 끊을 수 없다"}', not bad, bad)
    w.errors()


# ===================================================================================================== 다섯 줄의 별
def star():
    w = World3(); d = D3['star']; S = API3.STAR3; hs = d['hits']
    def line_off(e, c):
        """줄(부른 자리와 방향)이 자리 c 에서 비켜난 거리"""
        f = way(e['yaw']); x, z = c[0] - e['pos'][0], c[1] - e['pos'][2]; return abs(x * f[1] - z * f[0])
    for name, f in (('가만히', lambda w: w.face()), ('오른쪽으로 걸으며', lambda w: w.strafe(WALK)), ('뒤로 걸으며', lambda w: w.walk(WALK)), ('앞으로 걸으며', lambda w: w.walk(-WALK))):
        r = w.play('star', move=f, after=30, wait=2); x = r.at(STAR3['sign']); c = (r.at(79)['stx'] / 100, r.at(79)['stz'] / 100) if r.at(79) else None; tr = [e for e in r.of('fx3', 'trace') if e['pat'] == r.tid]; ck(f'{name}: 가로지르기마다 줄이 하나, 모두 다섯', [e['pt'] for e in tr] == list(hs[:5]) or len(tr) == 5 and all(0 <= e['pt'] - t <= 3 for e, t in zip(tr, hs)), [(e['pt'], e['a']) for e in tr])
        ck(f'{name}: 별의 가운데는 {STAR3["sign"]}틱에 플레이어가 선 자리', c and math.dist(c, x['at']) < .3, (c, x and fmt(x['at']))); far = [round(line_off(e, c), 2) for e in tr] if c else []; ck(f'{name}: 다섯 줄이 가운데를 지난다', name != '가만히' or far and all(q < .3 for q in far), far); note(f'star: {name}: 줄이 가운데에서 비켜난 거리 {far}, 맞은 틱 {r.hits}')
        st = [e for e in r.of('fx3', 'star')]; ck(f'{name}: 별은 {STAR3["burst"]}틱에 가운데에서 한 번 터진다', [e['pt'] for e in st] == [STAR3['burst']] and c and math.dist(st[0]['pos'][::2], c) < .3, [(e['pt'], fmt(e['pos'])) for e in st]); hz = [e for e in r.of('hz') if e['np'] and e['pat'] == r.tid]; ck(f'{name}: 터지는 판정은 가운데에서 {API3.HITS3["star"][-1].dims[0]}칸의 원 하나', len(hz) == 1 and c and math.dist(hz[0]['pos'][::2], c) < .3 and hz[0]['r'] == round(API3.HITS3['star'][-1].dims[0] * 10), [(e['pt'], e['r'], fmt(e['pos'])) for e in hz])
        ck(f'{name}: 걸어서는 별에서 벗어나지 못한다, 한 번만 맞는다', r.hits.count(80) == 1 and r.hits[-1] == 80, r.hits); ck(f'{name}: 터진 뒤에 줄이 남지 않는다', not loose(w, ('rlk_rd_st',)) and not quiet3(w), quiet3(w))
    r = w.play('star', after=2, wait=2); bad = []
    for h in hs[:5]:          # 가로지르기: 앞에서 와서 지나간다
        a, p = r.at(h - 4), [r.at(t) for t in (h - 4, h - 3, h - 2, h - 1, h)]
        if not a or a['d'] < 5 or abs(a['ang']) > 60: bad.append((h, '시작하는 자리', a and (round(a['d'], 1), round(a['ang']))))
        if p[-1] and p[0] and math.dist(p[0]['pos'], p[-1]['pos']) < 4: bad.append((h, '가로지른 거리', round(math.dist(p[0]['pos'], p[-1]['pos']), 1)))
    ck(f'가로지르기는 화면 안의 {S["d"]}칸쯤에서 {S["ticks"]}틱에 지나간다', not bad, bad); x = r.at(75); ck('다섯째 뒤에는 앞에 서서 칼을 꽂는다', x and 3.5 <= x['d'] <= 6 and abs(x['ang']) <= 80 and not x['gone'], x and (round(x['d'], 2), round(x['ang'])))
    r = w.play('star', {79: 'F'}, after=2, wait=2); ck('별은 막을 수 없다', r.lost[-1:] == lose3('star')[-1:], r.lost); r = w.play('star', {79: 'S'}, after=2, wait=2); ck('별을 퍼펙트 닷지하면 앞의 다섯을 다 맞았어도 34틱의 빈틈', open3(r, 'star')[0], r.opening())
    for t in (74, 70): r = w.play('star', {t: 'S'}, after=2, wait=2); note(f'star: {t}틱에 닷지하면 별을 {"맞는다" if any(e["pt"] == 80 and not e["dodged"] for e in r.judged) else "맞지 않는다"}, 빈틈 {r.opening()}')
    w.errors()


# ===================================================================================================== 칼 잡는 손
def beta(n, t):
    """진짜 키로 베타 스킬 n 을 패턴의 t 틱에 쓴다 -> play 의 at · act"""
    def load(w): w.s.cache.pop('rlk:player/hotbar/fill', None); w.fn('player/sk/cut'); w.sc('#lay', 'sk', -3); w.sc('#layS', 'sk', -3); w.tick(slot=n % 4); w.tick(slot=n - 1); [w.sc(k, 'sk', 32) for k in ('#be', '#bu')]
    return dict(at={1: load}, act=lambda pt: dict(rc=True) if pt == t else {})


def catch():
    w = World3(); a, b = PALM; got, dealt = {}, {}
    def caught(t, act=None, **k): return w.play('catch', at={t: BASIC}, act=act, after=2, wait=2, **k)
    for t in (4, a - 2, a - 1, a, a + 1, 18, b - 1, b, b + 1, b + 2, 30, 36): r = caught(t); got[t] = [q for q, _, _ in seq3(r.rows)]; dealt[t] = sum(e['v'] for e in r.of('dealt'))
    ok = {t: ('caught' in q) for t, q in got.items()}; ck(f'손바닥이 펴진 동안({a} ~ {b}) 때리면 칼을 붙잡힌다, 그 밖에는 아니다', all(v == (a < t <= b) or t in (a, a - 1, b, b + 1) for t, v in ok.items()), ok); note(f'붙잡히는가: {ok}; 그때 들어간 피해: {dealt}')
    r = caught(16); t0 = next((e['t'] for e in r.of('dealt')), None); j = r.judged; ck('붙잡히면 16틱 뒤에 위에서 내려벤다: 10 %', r.hits == [('caught', 16)] and r.lost == lose3('caught') and t0 and 15 <= j[0]['t'] - t0 <= 18, (r.hits, r.lost, t0 and j and j[0]['t'] - t0)); ck('붙잡힌 칼: 클립 p3_caught, 검은 손 a1 의 번개', 'p3_caught' in r.plays and any(e['n'] == 'v_h/high' for e in r.of('volt') if e['pat'] == D3['caught']['tid']), r.plays); st = [e['pt'] for e in r.of('star') if e['pat'] == D3['caught']['tid']]; ck('붙잡힌 칼의 별은 7틱 앞', st == list(D3['caught']['stars']), st)
    r = caught(16, act=lambda pt: dict(f=w.sc('#pat') == D3['caught']['tid'] and w.sc('#pt') == 14)); ck('붙잡힌 채로도 F 로 막는다', [e['parT'] for e in r.judged] == [3] and not any(r.lost) and r.opening() is None, ([(e['pt'], e['parT']) for e in r.judged], r.lost, r.opening()))
    r = w.play('catch', act=lambda pt: dict(lc=True), after=2, wait=2); tid, free = D3['caught']['tid'], API3.CLIPS3['p3_caught'][2]['free']; got = [e['pt'] for e in r.of('dealt') if e['pat'] == tid]
    ck(f'붙잡힌 동안에는 계속 눌러도 평타가 들어가지 않고, 손이 놓은 {free}틱 뒤에야 다시 친다', r.hits == [('caught', 16)] and not [t for t in got if t < free], (r.hits, got))
    r = w.play('catch', after=2, wait=2); ck('참으면 38틱에 찌른다', r.hits == [38] and r.lost == lose3('catch'), (r.hits, r.lost)); r = w.play('catch', {37: 'F'}, after=2, wait=2); ck('찌르기를 막으면 피해도 빈틈도 없다', not any(r.lost) and r.opening() is None, (r.lost, r.opening()))
    for sid in (1, 2, 3, 4):          # 진짜 키로 쓴다: 모듈은 지금 쓰는 스킬의 번호를 읽는다
        for t in range(3, 24, 2):
            r = w.play('catch', **beta(sid, t), after=2, wait=2); land = [e['pt'] for e in r.of('dealt') if e['skill'] and e['pat'] == r.tid]
            if land and a < land[0] <= b - 2: break
        ck(f'손바닥이 펴진 동안 베타 스킬 {sid} 이 닿으면 손이 꺾여 34틱', land and a < land[0] <= b and not r.hits and open3(r, 'catch')[0], (t, land, r.hits, r.opening(), r.plays)); note(f'catch: 베타 스킬 {sid} 을 {t}틱에 쓰면 {land[:3]}틱에 닿는다')
    for name, sid, t in (('버스트', 5, 16), ('손바닥이 접힌 뒤의 베타', 1, 30)): r = w.play('catch', at={t: lambda w: skill_hit(w, sid)}, after=2, wait=2); note(f'catch: {name}: 맞은 틱 {r.hits}, 빈틈 {r.opening()}, 클립 {clips(r)}')
    # 욕심: 콤보의 넷째 타에 60 %, 20초에 한 번
    G = API3.GREED3; w.ready(wait=2); w.lock(False); w.set(rec=60, gr3=0); sn = w.snap(); n = hit = 0
    for i in range(150):
        w.back(sn); w.s.erng.seed(i * 7919 + 13); random.seed(i); strike(w, 60, basic=1, step=3)
        for _ in range(3): w.face(); r = w.tick()
        n += 1; hit += r['pat'] == D3['catch']['tid']
    p = G['chance'] / 100; sd = (p * (1 - p) / n) ** .5; ck(f'콤보의 넷째 타에 {G["chance"]} % 로 칼 잡는 손이 나온다', abs(hit / n - p) < 3.2 * sd, hit / n); w.back(sn); q = 0
    for i in range(40):
        w.back(sn); w.set(gr3=G['cool'] - 1); w.s.erng.seed(i * 31 + 7); random.seed(i); strike(w, 60, basic=1, step=3); [w.tick() for _ in range(3)]; q += w.sc('#pat') == D3['catch']['tid']
    ck(f'한 번 나온 뒤 {G["cool"]}틱 안에는 다시 나오지 않는다', q == 0, q); q = 0
    for i in range(20): w.back(sn); w.s.erng.seed(i); random.seed(i); strike(w, 60, basic=1, step=1); [w.tick() for _ in range(3)]; q += w.sc('#pat') == D3['catch']['tid']
    ck('콤보의 다른 타에는 나오지 않는다', q == 0, q); w.errors()


# ===================================================================================================== 걷는 플레이어 · 거리
def walk():
    w = World3(light=True); ways = {'뒤로': lambda w: w.walk(WALK), '오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '앞으로': lambda w: w.walk(-WALK)}
    for key in keys([k for k in FIGHT if k not in ('throw', 'rift', 'star')]):
        d = D3[key]; bad, near, said = {}, {}, []
        for name, f in ways.items():
            r = w.play(key, move=f, after=2, wait=2, **(dict(z=MID[1] - 15) if name == '뒤로' else {})); low = min(x['d'] for x in r.pat if not x['gone']); near.update({name: round(low, 2)} if low < API.BODY['rule'] - .03 else {})
            if r.hits != list(d['hits']): bad[name] = r.hits
            if name != '앞으로':          # 파고드는 플레이어에게서는 몸이 물러난다
                with group(f'{key}: {name} 걸을 때에도 발은 창 안에서만 떼고, 겨눔을 잠근 뒤에는 돌지 않는다'): body_ok(r, key)
            said.append(f'{name} {fmt([(r.at(h) or r.rows[-1])["d"] for h in d["hits"]])}')
        ck(f'{key}: 걸어서는 벗어나지 못한다', not bad, bad); ck(f'{key}: 다가가도 {API.BODY["rule"]}칸보다 가까워지지 않는다', not near, near); note(f'{key}: 타격할 때의 거리 ' + ' · '.join(said))
    w.errors()


def dist():
    w = World3(light=True)
    for key in keys([k for k in FIGHT if k != 'five']):
        d, p = D3[key], API3.PAT3[key]; bad, how = [], []; place = API3.SPOTS3.get(p.pre) or API.SPOTS.get(p.pre)
        for x in (1.5, 2.6, 5.0, 7.0, 11.0, 14.0):
            r = w.play(key, dist=x, after=2, wait=2); out = p.pre and not p.rng[0] <= x <= p.rng[1]
            if not r.started: bad.append((x, '시작하지 않는다')); continue
            pre = [q for q in r.rows if q['pat'] != r.tid and q['bk'] >= 1 and q['t'] < r.pat[0]['t']]; q = next((q for q in r.pat if q['vis'] and q['pt'] >= 2), None)
            if bool(pre) != bool(out): bad.append((x, '순간이동으로 시작한다' if pre else '순간이동 없이 시작한다'))
            elif out and r.pat[0]['t'] - pre[0]['t'] != API.BLINK_LEAD: bad.append((x, '순간이동 뒤 시작하는 틱', r.pat[0]['t'] - pre[0]['t']))
            if out and (q is None or abs(q['d'] - place[0]) > .6): bad.append((x, '나타난 거리', q and round(q['d'], 2), place[0]))
            if out and q and seen_at((q['pos'][0], 202.6, q['pos'][1]), q['at'], q['cam']): bad.append((x, '나타난 자리', seen_at((q['pos'][0], 202.6, q['pos'][1]), q['at'], q['cam'])))
            if r.hits != list(d['hits']) and p.pre: bad.append((x, r.hits))
            how.append(f'{x}칸 {"순간이동" if pre else "그대로"} {r.reach}')
        ck(f'{key}: 1.5 ~ 14칸에서 같은 틱에 닿고, {p.rng[0]} ~ {p.rng[1]}칸 밖이면 순간이동으로 시작한다', not bad, bad[:4]); note(f'{key}: ' + ' · '.join(how))
    w.errors()


# ===================================================================================================== 차례
def guard3(w, skip=()):
    """표대로 막는 손: 이번 틱의 키. skip = 막지 않는 패턴들"""
    key = KEY3.get(w.sc('#pat')); pt = w.sc('#pt') + 1
    if not key or key in skip: return {}
    k = dict(zip((h - 1 for h in D3[key]['hits']), D3[key]['kind'])).get(pt); return dict(f=k == 'F', q=k == 'S')


def fight(w, limit=2400, skip=(), hp=None, each=None):
    """풀어 놓은 싸움: 둘 다 체력은 그대로 -> 줄들"""
    r0 = len(w.rows); w.lock(False)
    for _ in range(limit):
        if w.sc('#ph') != PH['p3']: break
        w.face(); w.P('curHealth', HPMAX); w.B('bal', PIPS3)
        if hp: w.B('mhpC', hp)
        w.tick(**guard3(w, skip))
        if each: each(w)
    return w.rows[r0:]


def order():
    seen, twice, far, rest, hides, seqs = Counter(), [], [], [], [], []
    for seed in (1, 2, 3, 4):
        w = World3(seed=seed, light=True); w.to3(); w.heal(); w.place(2.6); rows = fight(w, skip=FIGHT if seed == 2 else ()); sq = [k for k, _, _ in seq3(rows)]; fs = [fam3(k) for k in sq]; seqs.append(sq); ck(f'씨앗 {seed}: 처음의 차례 {" ".join(FIRST3)}', tuple(fs[:5]) == FIRST3, sq[:8]); twice += [(seed, i, a) for i, (a, b) in enumerate(zip(fs, fs[1:])) if a == b]; far += [(seed, i, a, b) for i, (a, b) in enumerate(zip(fs, fs[1:])) if a in FAR3 and b in FAR3 and i > 3]          # 처음의 차례에는 던지기 다음에 소용돌이가 온다
        hs = [k for k in sq if k.startswith('hide')]; hides += [(seed, hs)] if hs[:1] != ['hide_b'] or any(a == b for a, b in zip(hs, hs[1:])) else []; seen.update(sq); late = [k for k in sq if k in ('pass7', 'star', 'five') or k.startswith('hide2')]; ck(f'씨앗 {seed}: 35 % 위에서는 아래의 패턴이 나오지 않는다', not late, late); w.errors(f'씨앗 {seed}')
        gap = n = 0
        for a, b in zip(rows, rows[1:]):          # 빈틈 없이 끝난 패턴 뒤의 쉼
            if a['pat'] and not b['pat']: gap, n = 0, 1
            elif n and not b['pat']: gap += 1; n = 1 if b['opn'] == 0 and b['bk'] == 0 else 0
            elif n and b['pat']: rest.append(gap); n = 0
    ck('같은 것이 잇달아 나오지 않는다', not twice, twice[:5]); ck('처음의 차례가 지나면 멀리서 하는 셋이 잇달아 나오지 않는다', not far, far[:5]); ck('엇박은 처음이 b 이고, 방금 것은 다시 나오지 않는다', not hides, hides[:3]); ck('다섯 가지가 다 나온다', {fam3(k) for k in seen} >= set(FIRST3), seen); lo, hi = API3.REST3; ck(f'빈틈 없이 끝난 패턴 뒤에 쉬는 틈은 {lo} ~ {hi}틱(물러났다 오면 몇 틱 더)', rest and sorted(rest)[0] >= lo - 1 and sorted(rest)[len(rest) // 2] <= hi + 1 and max(rest) <= 30, sorted(Counter(rest).items())); note(f'고른 수 {dict(seen)}; 쉬는 틈 {sorted(Counter(rest).items())}; 처음의 여덟 {seqs[0][:8]}')
    seen = Counter()
    for seed in (1, 2, 3):          # 35 % 아래: 먼저 검기, 그다음은 언제나 별
        w = World3(seed=seed, light=True); w.to3(); w.heal(); w.place(2.6); rows = []
        for _ in range(8):          # 처음의 차례를 다 보고 나서
            if len(seq3(rows)) > 5: break
            rows += fight(w, 200)
        strike(w, 99999); rows = fight(w, 2400, hp=LOW); sq = [k for k, _, _ in seq3(rows)]; sq = sq[1:] if sq[0] != 'five' else sq; ck(f'씨앗 {seed}: 35 % 에 닿으면 검기, 그 뒤의 첫 패턴은 별', sq[:2] == ['five', 'star'], sq[:6]); fs = [fam3(k) for k in sq]; bad = [k for k in sq if k in ('pass', 'hide_a', 'hide_b', 'hide_c')]; ck(f'씨앗 {seed}: 다섯 손은 일곱 번, 엇박은 두 번이 된다', not bad, bad); ck(f'씨앗 {seed}: 잇달아 같은 것도, 멀리서 하는 둘도 없다', not [a for a, b in zip(fs, fs[1:]) if a == b or a in FAR3 and b in FAR3], fs); ck(f'씨앗 {seed}: 퍼펙트로 막은 검기는 다시 오지 않는다', sq.count('five') == 1, sq.count('five')); seen.update(sq); w.errors(f'35 % 아래, 씨앗 {seed}')
    ck('35 % 아래의 다섯 가지가 다 나온다', {fam3(k) for k in seen} >= {*FIRST3, 'star'}, seen); note(f'35 % 아래에서 고른 수 {dict(seen)}')


# ===================================================================================================== 바닥
def floors():
    w = World3(light=True)
    def free(limit=260):
        """풀어 놓고 다음 패턴까지 -> (패턴의 이름 또는 페이즈, 걸린 틱)"""
        w.lock(False)
        for i in range(limit):
            free.was = {k: w.sc('#' + k) for k in ('due', 'stg', 'rec')}; r = w.tick(**(w.face() or {}))
            if r['ph'] != PH['p3']: return f'#ph {r["ph"]}', i
            if r['pat'] and (not last or r['pat'] != last): return KEY3.get(r['pat'], r['pat']), i
        return None, limit
    for hp, to, n, have, want in ((HP60, HP35, 'p3', {}, 'five'), (LOW, HP10, 'low', {}, f'#ph {PH["fade"]}')):
        for name, do in (('평타 하나', lambda w: strike(w, 99999)), ('스킬 하나', lambda w: skill_hit(w, 1, dmg=99999)), ('넉다운 스킬', lambda w: skill_hit(w, 2, down=1, dmg=99999)), ('여러 번', lambda w: [strike(w, 1500) for _ in range(4)])):
            w.ready(n=n, wait=4); last = 0; do(w); a = w.B('mhpC'); strike(w, 99999); b = w.B('mhpC'); got, i = free(); ck(f'{hp * 100 // BOSS_HP} % 에서 {name}: 체력은 {to} 에서 멎고, 다음은 {want}', (a, b) == (to, to) and got == want, (a, b, got, i))
        for key, t in (('pass', 20), ('rift', 25), ('throw', 26), ('catch', 5)):          # 패턴의 한가운데에서 닿는다: 그 패턴은 끝까지 간다
            w.ready(D3[key]['at'], n=n, wait=2); e0, r0 = w.begin(key); last = D3[key]['tid']; hit = None; w.lock(False)
            for _ in range(320):
                w.face(); w.P('curHealth', HPMAX)
                if w.sc('#pat') == last and w.sc('#pt') in (t, t + 1, t + 4): strike(w, 99999); hit = w.B('mhpC')          # 바닥에 닿은 뒤에 더 때려도 그 패턴이 도는 동안은 그대로다
                r = w.tick()
                if hit is not None and (r['ph'] != PH['p3'] or r['pat'] and r['pat'] != last and r['pat'] != D3['caught']['tid']): break
            js = [e['pt'] for e in w.ev[e0:] if e['k'] == 'judge' and e['pat'] == last]; got = f'#ph {r["ph"]}' if r['ph'] != PH['p3'] else KEY3.get(r['pat'], r['pat']); ck(f'{key} 의 {t}틱에 {to * 100 // BOSS_HP} % 에 닿으면 그 패턴을 끝까지 하고 {want} 로 간다', hit == to and js == list(D3[key]['hits']) and got == want, (hit, js, got))
        key = 'pass' if n == 'p3' else 'pass7'; w.play(key, perfect3(key), n=n, after=0, limit=D3[key]['hits'][-1] + 14, wait=2); strike(w, 99999); ck(f'빈틈에 때려도 {to} 에서 멎는다', w.B('mhpC') == to and w.sc('#opn') > 0, (w.B('mhpC'), w.sc('#opn'))); last = 0; got, i = free(); ck(f'빈틈이 끝나면 {want}', got == want, (got, i, '그 앞 틱', free.was))
        w.ready(n=n, wait=2); w.B('mhpC', to + 50); cut_groggy(w); w.run(8); g = w.B('grgT'); strike(w, 99999); ck(f'그로기에 때려도 {to} 에서 멎는다', g > 0 and w.B('mhpC') == to, (g, w.B('mhpC'))); last = 0; got, i = free(); ck(f'그로기가 끝나면 {want}', got == want, (got, i, '그 앞 틱', free.was))
    # 검기가 오기 전에는 35 % 아래로, 사라지는 박자가 끝나기 전에는 10 % 아래로 내려가지 않는다
    w.ready(wait=2); w.B('mhpC', HP35 + 10); strike(w, 40); w.lock(False); lo = []; [(w.face(), w.P('curHealth', HPMAX), strike(w, 30), lo.append((w.sc('#pat'), w.B('mhpC'), w.sc('#fvn'))), w.tick()) for _ in range(160)]; before = [h for p, h, v in lo if not v]; ck('검기가 시작되기 전에는 35 % 아래로 내려가지 않는다', before and min(before) == HP35, (min(before, default=None), lo[-1])); note(f'검기가 도는 동안과 그 뒤 때리면 체력 {lo[-1][1]}(#fvn {lo[-1][2]})')
    for x, y in ((83, 'five'), (84, f'#ph {PH["fade"]}')): w.ready(wait=2); last = 0; w.go(x, lock=False); hp = w.B('mhpC'); got, i = free(); ck(f'시험 번호 {x}: 체력 {dict(five=HP35).get(y, HP10)}, 다음은 {y}', got == y and w.B('mhpC') == dict(five=HP35).get(y, HP10), (hp, w.B('mhpC'), got, i))
    w.errors()


# ===================================================================================================== 싸움의 시작
def ready():
    def begin3(): w.ready(wait=2); w.go(81); w.until(lambda: w.sc('#ph') == PH['p3'], 300, '3페이즈에 들어가지 않는다')
    w = World3(ready=False); w.to_fight(); first = [(e['n'], e['a']) for e in w.ev if e['k'] == 'music' and e['n'] == 'set']; w.P('curHealth', 90); e0 = len(w.ev); w.go(81); w.until(lambda: w.sc('#ph') == PH['p3'], 300, '3페이즈에 들어가지 않는다'); w.tick(); w.run(2); ck('첫 틱에 플레이어의 체력은 남은 그대로다', w.P('curHealth') == 90, w.P('curHealth')); z = w.rows[-1]; ck(f'체력 {HP60}, 균형 {PIPS3} / {PIPS3}', (z['mhp'], z['bal'], z['bmax']) == (HP60, PIPS3, PIPS3), (z['mhp'], z['bal'], z['bmax'])); bal = w.s.storage.get('rlk:bal', {}); ck('균형의 줄이 다시 화면에 있다', bool(bal.get('brow')) and bool(bal.get('b20')) and w.sc('#mbBalOff', 'mb') == 0, (sorted(bal), w.sc('#mbBalOff', 'mb')))
    ck('체력 막대는 흰 것 하나다: 북의 다섯 칸이 없다', z['subc'] == 0, (z['subc'], z['sub'], z['subm'])); pl = list({e['t']: e['n'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'].startswith('p3_')}.values()); ck('클립은 p3_ready 로 시작한다', pl[:1] == ['p3_ready'], pl)          # 한 틱에 둘을 틀면 뒤의 것만 보인다
    m = [(e['n'], e['a']) for e in w.ev[e0:] if e['k'] == 'music']; ck('음악은 1페이즈의 것을 처음부터', any(x[0] == 'set' and x in first for x in m) and w.sc('#mbMusPh', 'mb') > 0, (m, first)); n = parts_of(w); ck('리그는 셋째 것 한 벌', len(API3.PARTS3) <= n <= len(API3.PARTS3) + 6, n)
    # 38틱까지 가만히 서 있고, 받는 피해는 130 %
    def hit(at):
        begin3(); w.run(at, lambda: w.face() or {}); h = w.B('mhpC'); strike(w, 400); return h - w.B('mhpC'), w.rows[-1]
    a, _ = hit(10); b, _ = hit(60); ck(f'시작하는 동안 맞으면 {API3.READY["more"]} %', b > 0 and abs(a / b - API3.READY['more'] / 100) < .02, (a, b)); r, _ = hit(34); ck('34틱에도', abs(r - a) <= 1, (r, a))
    w.play('pass', perfect3('pass'), after=0, limit=66, wait=2); h = w.B('mhpC'); strike(w, 400); o = h - w.B('mhpC'); ck(f'퍼펙트로 연 빈틈에서 맞으면 {API3.OPEN_MORE} %', w.sc('#opn') > 0 and abs(o / b - API3.OPEN_MORE / 100) < .02, (o, b, w.sc('#opn'))); begin3(); e0, r0 = len(w.ev), len(w.rows); p0 = w.body.pos[::2]
    for k in range(API3.READY['len']): w.walk(-WALK); w.tick(); (skill_hit(w, 1), skill_hit(w, 2, down=1)) if k in (6, 20) else None
    ev = w.ev[e0:]; ck('그동안 걷지 않고, 스킬에도 끊기지 않고, 치지 않는다', max(math.dist(x['pos'], p0) for x in w.rows[r0:r0 + 38]) < .03 and not [e['n'] for e in ev if e['k'] == 'play' and e['n'] in ('p3_stagger', 'p3_kd_fly')] and not [e for e in ev if e['k'] in ('judge', 'hz')], [e['n'] for e in ev if e['k'] in ('play', 'judge', 'hz')]); begin3(); w.run(5); cut_groggy(w); w.run(4); ck('그동안에는 그로기도 오지 않는다', w.B('grgT') == 0, w.B('grgT'))
    w.ready(wait=2); w.go(81, lock=False); w.lock(False); k = w.until(lambda: w.sc('#pat'), 200); ck(f'이어서 {FIRST3[0]} 로 시작한다', KEY3.get(w.sc('#pat')) == FIRST3[0] and k <= API3.READY['len'] + 40, (KEY3.get(w.sc('#pat')), k)); w.errors()


# ===================================================================================================== 스킬에 맞음
def reel():
    w = World3()
    for key in keys([k for k in FIGHT if k not in ('five', 'catch')]):
        d = D3[key]; gone = {t for b, a in d['gone'] for t in range(b, a + 1)}; bad = []
        for t in [t for t in (4, 12, d['hits'][0] - 2, d['hits'][1] + 2, d['hits'][-1] - 2) if t not in gone]:
            for name, sid, down in (('베타', 1, 0), ('버스트', 6, 0), ('넉다운 스킬', 2, 1)):
                r = w.play(key, at={t: lambda w: skill_hit(w, sid, down=down)}, after=30, wait=2, limit=d['ln'] + 150); t1 = next((e['t'] for e in r.of('dealt')), None); late = [e['pt'] for e in r.judged if t1 and e['t'] > t1 + 1]; clip = 'p3_kd_fly' if down else 'p3_stagger'
                if late or r.pat[-1]['pt'] > t + 2 or clip not in r.plays: bad.append((t, name, late, r.pat[-1]['pt'], clips(r)))
                q = quiet3(w)
                if q: bad.append((t, name, q))
        ck(f'{key}: 스킬에 맞으면 패턴이 끊기고 휘청하거나 날아간다. 판정도 날아가던 것도 남지 않는다', not bad, bad[:4])
        r = w.play(key, at={d['hits'][0] + 1: BASIC, d['hits'][0] + 4: BASIC}, after=2, wait=2); ck(f'{key}: 평타에는 끊기지 않는다', r.hits == list(d['hits']) and r.rows[-1]['mhp'] < w.hp3, (r.hits, r.rows[-1]['mhp']))
    r = w.play('pass', perfect3('pass'), after=0, limit=66, wait=2); on = w.sc('#opn'); e0 = len(w.ev); skill_hit(w, 1); w.run(20); note(f'빈틈({on}) 에 스킬을 맞으면: 클립 {[e["n"] for e in w.ev[e0:] if e["k"] == "play"]}, 남은 빈틈 {w.sc("#opn")}'); w.errors()


# ===================================================================================================== 그로기 · 넘어짐
def groggy():
    w = World3(); w.ready(wait=2); e0 = len(w.ev); w.lock(False); w.set(rec=200); cut_groggy(w); r0 = len(w.rows); w.run(150, lambda: w.face() or {}); rs = w.rows[r0:]; g = [x['grg'] for x in rs]; n = sum(x > 0 for x in g); pl = [e['n'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'].startswith('p3_grog')]; ck('균형이 바닥나면 100틱 그로기: 들어가기 · 머무르기 · 일어서기', 96 <= n <= 104 and pl[:1] == ['p3_grog_in'] and 'p3_grog' in pl and 'p3_grog_out' in pl, (n, pl)); ck(f'일어서면 균형이 {PIPS3}칸으로 찬다', rs[-1]['bal'] == PIPS3 and rs[-1]['bmax'] == PIPS3, (rs[-1]['bal'], rs[-1]['bmax'])); mv = max(math.dist(a['pos'], b['pos']) for a, b in zip(rs[2:90], rs[3:91])); ck('그로기 동안 자리를 옮기지 않는다', mv < .03, mv)
    for key in keys([k for k in FIGHT if k not in ('five', 'star')]):
        t = D3[key]['hits'][0] + 3; r = w.play(key, at={t: cut_groggy}, after=2, wait=2, limit=260); t1 = next((x['t'] for x in r.rows if x['grg'] > 0), None); late = [e['pt'] for e in r.judged if t1 and e['t'] > t1 + 1]; ck(f'{key}: 도는 동안 바닥나면 패턴이 끝나고 그로기', t1 and not late and 'p3_grog_in' in r.plays and not quiet3(w), (t1 is not None, late, clips(r), quiet3(w)))
    r = w.play('five', at={30: cut_groggy}, after=2, wait=2); ck('처음의 검기는 그로기로도 끊기지 않는다', r.hits == [76] and not any(x['grg'] for x in r.pat), (r.hits, max(x['grg'] for x in r.rows))); w.ready(wait=2); w.fn('boss/raiden/test/groggy', w.bctx()); w.run(4); ck('시험의 그로기(test/groggy)', w.B('grgT') > 0, w.B('grgT')); w.errors()


def down():
    w = World3(); w.ready(wait=2); w.set(rec=300); e0, r0 = len(w.ev), len(w.rows); skill_hit(w, 2, down=1); w.run(130, lambda: w.face() or {}); rs = w.rows[r0:]; pl = [e['n'] for e in w.ev[e0:] if e['k'] == 'play']; n = sum(x['down'] > 0 for x in rs); ck('넉다운 스킬: 날아가 누웠다가 일어난다(94틱)', [x for x in pl if x in ('p3_kd_fly', 'p3_down', 'p3_rise')] == ['p3_kd_fly', 'p3_down', 'p3_rise'] and 90 <= n <= 98, (pl, n)); far = math.dist(rs[0]['pos'], rs[30]['pos']); ck('6칸까지 날아간다, 경기장 안이다', 2 < far <= 6.3 and standable(rs[30]['pos']), round(far, 2)); q = max(math.dist(a['pos'], b['pos']) for a, b in zip(rs[30:80], rs[31:81])); ck('누워 있는 동안 자리가 그대로다', q < .03, q)
    w.ready(wait=2); w.set(rec=300); skill_hit(w, 2, down=1); w.run(100); e0 = len(w.ev); skill_hit(w, 2, down=1); w.run(6); pl = [e['n'] for e in w.ev[e0:] if e['k'] == 'play']; ck('일어난 지 얼마 되지 않으면 다시 넘어지지 않고 휘청하기만 한다', 'p3_kd_fly' not in pl and 'p3_stagger' in pl, pl); w.ready(wait=2); w.set(rec=300); h = w.B('mhpC'); skill_hit(w, 2, down=1); w.run(40); strike(w, 40); ck('누워 있는 동안에도 맞는다', w.B('mhpC') < h - 40, (h, w.B('mhpC'))); w.errors()


# ===================================================================================================== 한 틱의 명령
def cost():
    w = World3(); w.ready(); w.count_lines(); w.run(60); idle = w.cmds[-60:], w.mine[-60:]; note(f'쉬는 틱: 온 게임 {sum(idle[0]) / 60:.0f}, 가장 많이 {max(idle[0])}; 모듈의 줄 {sum(idle[1]) / 60:.0f}, 가장 많이 {max(idle[1])}')
    for key in keys():
        r = w.play(key, perfect3(key), after=2); pd = {e['t'] + i for e in r.of('judge') if e['pdg'] for i in (0, 1)}          # 퍼펙트 닷지의 순간은 전투의 틀이 하는 일이 많다: 따로 센다
        q = [(x['pt'] if x['pat'] == r.tid else -1, n, m, x['t'] in pd) for x, n, m in zip(r.rows, r.cmds, r.mine) if x['pat'] == r.tid and x['pt'] > 1 or x['opn'] > 0 and x['pat'] != r.tid]; mean, ml = (sum(x[i] for x in q) / len(q) for i in (1, 2)); top, mt, dg = max((x for x in q if not x[3]), key=lambda x: x[1]), max(q, key=lambda x: x[2]), max((x for x in q if x[3]), key=lambda x: x[1], default=(0, 0))
        ck(f'{key}: 다 막아 내는 동안 한 틱의 명령(온 게임)이 평균 1,000까지, 한 번에 1,900까지, 퍼펙트 닷지의 틱은 2,200까지', mean <= 1000 and top[1] <= 1900 and dg[1] <= 2200, (round(mean), top[:2], dg[:2])); ck(f'{key}: 모듈 자신의 줄이 한 틱에 평균 75, 한 번에 240까지', ml <= 75 and mt[2] <= 240, (round(ml), (mt[0], mt[2]))); note(f'{key}: 온 게임 평균 {mean:.0f}, 가장 많이 {top[1]}({top[0]}틱){f", 퍼펙트 닷지 {dg[1]}({dg[0]}틱)" if dg[1] else ""}; 모듈의 줄 평균 {ml:.0f}, 가장 많이 {mt[2]}({mt[0]}틱)')
    w.errors()


for part in PARTS: globals()[part]()
done()
