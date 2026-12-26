"""test_choice.py: 라이덴이 다음 패턴을 고르는 것(api 5장: FIRST · WEIGHTS · BANDS · RANGED · FAMILY · OUT · REST).

    python3 -B test_choice.py <팩> [부분 …]

first   싸움의 처음부터 자연스럽게: 아홉의 차례, 패턴 사이에 쉬는 틱, 규칙
near mid far   그 거리에 서 있는 플레이어에게 고르는 것을 수백 번(패턴은 시작하자마자 끊는다): 잇달아 같은 것 없음 · 멀리서 쏘는 것 잇달아 없음 · 무게대로
out     패턴마다 끝난 뒤에 물러나는 확률, 물러난 뒤의 쉬는 틱, 잇달아 물러나지 않는다, 이미 멀면 물러나지 않는다
start   어떤 패턴이든 어떤 거리에서든 스스로 시작한다(#mbLock mb: 늘 같은 패턴)
rest    쉬는 동안의 걸음: 빠르기, 멀면 다가오고 가까우면 물러선다, 그 사이에서는 카메라의 줄 밖으로 돈다(25도 안이면 이미 있는 쪽으로 더, 40도부터는 멈추거나 되돌아온다)
"""
from collections import Counter
from lib import *  # noqa: F401,F403

NAMES = ('first', 'near', 'mid', 'far', 'out', 'start', 'rest')
PARTS, ONLY = parts(NAMES)
FAMS = list(API.WEIGHTS)


def stationary(b):
    """거리의 띠 b 에서 고르는 비율: 바로 앞 것과, 앞이 멀리서 쏘는 것이면 멀리서 쏘는 것을 빼고 무게대로 고르는 사슬의 오래 뒤"""
    def row(i): w = {j: API.WEIGHTS[j][b] * (j != i) * (not (i in API.RANGED and j in API.RANGED)) for j in FAMS}; s = sum(w.values()); return {j: v / s for j, v in w.items()}
    R = {i: row(i) for i in FAMS}; p = {i: 1 / len(FAMS) for i in FAMS}
    for _ in range(400): p = {j: sum(p[i] * R[i][j] for i in FAMS) for j in FAMS}
    return p, R


def next_action(w, limit=80):
    """다음에 하는 일까지 돌린다 -> ('pat', 이름) · ('out', 자리) · None, 걸린 틱"""
    for n in range(limit):
        w.face(); r = w.tick()
        if r['pat']: return ('pat', KEY_OF.get(r['pat'], r['pat'])), n
        if r['bk'] == 1:
            # 패턴 앞의 순간이동인가 물러나는 것인가: 두 틱 뒤에 패턴이 도는가
            w.face(); w.tick(); w.face(); r2 = w.tick(); return (('pat', KEY_OF.get(r2['pat'], r2['pat'])) if r2['pat'] else ('out', SPOT.get(r['bs']))), n
    return None, limit


# ===================================================================================================== 처음부터
def first():
    w = World(seed=5, lock=False, light=True); w.place(2.6); n0 = len(w.rows)
    for i in range(1100): w.face(); w.P('curHealth', HPMAX); w.tick()
    rows = w.rows[n0:]; sp = spans(w, rows); seq = [x[0] for x in sp]; note('차례: ' + ' '.join(f'{k}({d:.1f})' for k, _, _, d in sp)); legal(seq, '자연스럽게'); log = blink_log(rows, w.ev); bad = [(b['spot'], x) for b in log for x in b['faults'] + [spot_why(b['spot'], 0, b['at'], b['cam'], b['old'], b['new'], b['key'])] if x and b['spot'] != 'lane']
    ck(f'순간이동 {len(log)}번이 약속대로', not bad, bad[:5]); outs = [b for b in log if b['pat'] == 0 and b['spot'] == 'mid' and not any(0 <= x[1] - b['t'] <= API.BLINK_LEAD for x in sp)]
    # 쉬는 틱: 패턴(빈틈)의 끝에서 다음 일까지
    gaps = []
    for a, b in zip(sp, sp[1:]):
        rs = [r for r in rows if a[2] < r['t'] <= b[1] and not r['hold']]; op = any(r['opn'] for r in rs); gone = next((o for o in outs if a[2] < o['t'] < b[1]), None); g = [r for r in rs if r['opn'] == 0]
        if gone is not None: idle = [r for r in g if r['t'] > gone['seen']]; lead = [r for r in g if r['t'] < gone['t']]; gaps.append(('out', len([r for r in idle if r['bk'] == 0 and r['pat'] == 0]), len(lead), a[0])); continue
        n = len([r for r in g if r['bk'] == 0 and r['pat'] == 0]); gaps.append(('open' if op else 'rest', n, 0, a[0]))
    rest = [g[1] for g in gaps if g[0] == 'rest']; ck(f'빈틈 없이 끝난 패턴 뒤에 {API.REST[0]} ~ {API.REST[1]}틱을 쉰다', rest and all(API.REST[0] - 1 <= x <= API.REST[1] + 1 for x in rest), rest); out_ = [g[1] for g in gaps if g[0] == 'out']; note(f'쉬는 틱 {rest}, 물러난 뒤 보이고 나서 {out_} (물러난 수 {len(outs)})')
    ck('잇달아 물러나지 않는다', not any(a[0] == b[0] == 'out' for a, b in zip(gaps, gaps[1:])), [g[0] for g in gaps]); ck('첫 1,100틱에 열 번 넘게 친다', len(sp) >= 10, len(sp)); ck('패턴 밖에서 맞지 않는다', all(e['pat'] or e['src'] == 'proj' for e in w.ev if e['k'] == 'judge'), [e['pt'] for e in w.ev if e['k'] == 'judge' and not e['pat']][:5]); w.errors()


# ===================================================================================================== 무게
def band(b, dist, n=420):
    name = ('가까이', '중간', '멀리')[b]; w = World(seed=31 + b, lock=False, light=True); w.sc('#sq', 'rdm', len(API.FIRST)); p, R = stationary(b); seq = []
    for i in range(n):
        w.fn('boss/raiden/core/pat/cut', w.bctx()); w.place(dist); w.heal(); w.lock(False); w.sc('#opn', 'rdm', 0); w.sc('#rec', 'rdm', 1); w.sc('#sq', 'rdm', len(API.FIRST)); a, t = next_action(w, 30)
        if a is None or a[0] != 'pat': seq.append(None if a is None else a[1]); continue
        seq.append(a[1])
    got = [fam(k) for k in seq if k]; ck(f'{name} {dist}칸: 매번 패턴 하나를 고른다', len(got) == n and all(k in FAMS for k in got), Counter(seq)); legal([k for k in seq if k], f'{name} {dist}칸', first=False); c = Counter(got); bad = {}
    for k in FAMS:
        sd = math.sqrt(max(p[k] * (1 - p[k]), 1e-9) / n)
        if abs(c[k] / n - p[k]) > 3.6 * sd + 1e-9: bad[k] = (c[k], round(p[k] * n))
    ck(f'{name} {dist}칸: 무게대로 고른다({n}번)', not bad, bad); note(f'{name}: ' + ' · '.join(f'{k} {100 * c[k] / n:.0f}({100 * p[k]:.0f}) %' for k in FAMS))
    an = Counter(k for k in seq if k and fam(k) == 'ankle'); ck(f'{name}: 발목 쓸기는 두 가지가 섞인다', len(an) == 2 or sum(an.values()) < 8, an) if API.WEIGHTS['ankle'][b] else None; w.errors()


def near(): band(0, 2.6)
def mid(): band(1, 7.0)
def far(): band(2, 12.0)


# ===================================================================================================== 물러나기
def out():
    w = World(seed=9, lock=False, light=True); w.ready(2.6); tab, bad, rests, after = {}, [], Counter(), Counter(); N = 70
    for key in KEYS:
        w.ready(START[key], wait=2); w.begin(key); end = API.CLIPS[API.PAT[key].clip][0]; w.sc('#sq', 'rdm', len(API.FIRST))
        while w.sc('#pat') == D[key]['tid'] and w.sc('#pt') < end - 2: w.face(); w.P('curHealth', HPMAX); w.tick()
        w.lock(False); w.place(2.6) if key not in ('wave',) else None; near_ = w.rows[-1]['d'] < 6; sn = w.snap(); c = 0
        for i in range(N):
            w.back(sn); w.s.erng.seed(i * 977 + 3); random.seed(i); n = 0; got = None
            for n in range(24):
                w.face(); r = w.tick()
                if r['pat'] == 0 and r['bk'] == 1: got = ('out', SPOT.get(r['bs'])) if r['rec'] or True else None; break
                if r['pat'] == 0 and n > 4 and i > 11: break          # 물러날 것이면 끝나자마자 한다. 처음 열두 번은 쉬는 틱까지 본다
                if r['pat'] and n > 4: got = ('pat', r['pat']); break
            if got and got[0] == 'out' and n <= 5: c += 1; rests['out'] += 1
            elif i <= 11 and got: after[n] += 1
        p = API.OUT[fam(key)] / 100 * (1 if near_ or key == 'wave' else 0); tab[key] = (c, p); sd = math.sqrt(p * (1 - p) / N)
        if abs(c / N - p) > 3.4 * sd + .001: bad.append((key, f'{c}/{N}', p))
    ck('패턴마다 끝난 뒤에 물러나는 확률이 표대로', not bad, bad); note('물러남: ' + ' · '.join(f'{k} {100 * c / N:.0f}({100 * p:.0f}) %' for k, (c, p) in tab.items()))
    # 이미 멀면 물러나지 않는다 · 잇달아 물러나지 않는다 · 물러난 뒤의 쉬는 틱
    key = 'tri'; w.ready(2.6, wait=2); w.begin(key); end = D[key]['len']
    while w.sc('#pat') == D[key]['tid'] and w.sc('#pt') < end - 2: w.face(); w.tick()
    w.lock(False); w.sc('#sq', 'rdm', len(API.FIRST)); w.place(8.0); sn = w.snap(); c = 0
    for i in range(40):
        w.back(sn); w.s.erng.seed(i); random.seed(i)
        for n in range(5): w.face(); c += w.tick()['bk'] == 1
    ck('이미 6칸보다 멀면 물러나지 않는다', c == 0, c); w.back(sn); w.place(2.6); sn = w.snap(); g = Counter(); twice = 0
    for i in range(60):
        w.back(sn); w.s.erng.seed(i * 13 + 1); random.seed(i); t = None
        for n in range(5):
            w.face()
            if w.tick()['bk'] == 1: t = n; break
        if t is None: continue
        a = None
        for n in range(30):
            w.face(); r = w.tick()
            if r['bk'] == 0 and r['gone'] == 0 and a is None: a = 0; m = 0
            if a is not None:
                if r['pat'] or r['bk'] == 1: break
                m += 1
        g[m] += 1
        # 바로 다음 패턴이 끝난 뒤에는 물러나지 않는다: 도는 것을 짧게 끊지 않고 끝까지 돌린다
        if twice is not None and sum(g.values()) <= 8:
            seen = False
            for n in range(170):
                w.face(); w.P('curHealth', HPMAX); r = w.tick(); seen = seen or r['pat'] > 0
                if seen and r['pat'] == 0:
                    e = [w.tick() for _ in range(6) if w.face() or True]; twice += any(x['bk'] == 1 and x['pat'] == 0 and x['rec'] >= 0 and SPOT.get(x['bs']) == 'mid' and not any(y['pat'] for y in e) for x in e); break
    ck(f'물러난 뒤에는 {API.REST_OUT[0]} ~ {API.REST_OUT[1]}틱만 쉰다', g and all(API.REST_OUT[0] - 2 <= k <= API.REST_OUT[1] + 2 for k in g), g); ck('물러난 바로 다음에는 또 물러나지 않는다', twice == 0, twice); w.errors()


# ===================================================================================================== 어디서든
def start():
    w = World(seed=3, lock=False, light=True); w.ready(2.6); bad = {}
    for key in [k for k in KEYS if k != 'turn']:
        for d in (1.5, 4.2, 7.0, 12.0, 20.0):
            w.back(w.base); w.lock(False); w.place(d) if d < 20 else (w.stand(MID[0], MID[1] - 10), w.put(MID[0], MID[1] + 10), w.face()); w.sc('#mbLock', 'mb', D[key]['tid']); w.sc('#rec', 'rdm', 1); a, n = next_action(w, 40); again = None
            if a != ('pat', key): bad[key, d] = (a, n); continue
            if d == 4.2:          # 늘 같은 것: 끝난 뒤에 또 온다
                for _ in range(200):
                    w.face(); w.P('curHealth', HPMAX); r = w.tick()
                    if r['pat'] == 0 and r['opn'] == 0: break
                again, _ = next_action(w, 40)
                if again and again[0] == 'out': again, _ = next_action(w, 60)
                if again != ('pat', key): bad[key, d, '또'] = again
    w.sc('#mbLock', 'mb', 0); ck('패턴 열 가지 × 다섯 거리(1.5 ~ 20칸): 스스로 시작하고 늘 같은 것을 되풀이한다', not bad, bad); w.errors()


# ===================================================================================================== 쉬는 동안
def rest():
    w = World(seed=7, light=True); w.ready(2.6); base = w.snap(); bad, ends, fastest, sides = {}, {}, 0, Counter()
    def stroll(d, a, seed, n=70):
        nonlocal fastest
        w.back(base); w.s.erng.seed(seed * 7919 + 13); random.seed(seed); w.place(d, cam=-a); w.lock(False); w.sc('#rec', 'rdm', n + 20); r0 = len(w.rows); w.tick()
        for _ in range(n): w.av.rot = [yaw_to(w.av.pos[::2], w.body.pos[::2]), 0.0]; w.tick()
        rs = w.rows[r0:]; fastest = max([fastest] + [math.dist(x['pos'], y['pos']) for x, y in zip(rs, rs[1:])]); assert not any(r['pat'] or r['bk'] for r in rs), rs[-1]; return rs
    for d in (2.7, 3.6, 4.6):
        for a in (0, 8, -8, 18, -18, 32, -32, 50, -50, 75, -75):
            for seed in (1, 2, 3, 4) if a == 0 else (1,):
                rs = stroll(d, a, seed); an = [r['ang'] for r in rs]; b0, b1 = abs(an[0]), abs(an[-1]); ends[d, a, seed] = round(an[-1]); sides[an[-1] > 0] += a == 0; q = []
                if b0 < BESIDE[0] and not BESIDE[0] - 4 <= max(map(abs, an)): q.append('줄 안에 머문다')
                if 3 < b0 < BESIDE[0] and any(x * an[0] < 0 for x in an): q.append('줄을 가로지른다')
                if b0 >= BESIDE[1] and max(map(abs, an)) > b0 + 4: q.append('더 밖으로 나간다')
                if not BESIDE[0] - 6 <= b1 <= max(BESIDE[1] + 6, b0 + 1): q.append('끝난 자리')
                if q: bad[d, a, seed] = (q, fmt([an[0], min(an), max(an), an[-1]]))
    ck(f'쉬는 동안 카메라의 줄 밖 {BESIDE[0]} ~ {BESIDE[1]}도로 돈다({len(ends)}가지)', not bad, (len(bad), dict(list(bad.items())[:7]))); ck('줄 위에서는 어느 쪽으로든 간다', len([v for v in sides.values() if v]) == 2, sides); note('70틱 뒤의 각도: ' + ' '.join(f'{d}칸 {a}도→{e}' for (d, a, s), e in ends.items() if s == 1))
    far = {a: [r['ang'] for r in stroll(2.7, a, 1, 40)] for a in (110, -110, 160, -160)}; far = {a: fmt(v[::10]) for a, v in far.items() if any(x * a < 0 for x in v) or abs(v[-1]) > abs(a) - 40}; ck('등 뒤에 있으면 짧은 쪽으로 돌아온다', not far, far)
    d = [stroll(x, 0, 5, 60) for x in (8.0, 1.7)]; ck('멀면 다가오고 가까우면 물러선다', API.NEAR <= d[0][-1]['d'] <= 5.0 and API.NEAR <= d[1][-1]['d'] <= API.FAR + .4, [(x[0]['d'], x[-1]['d']) for x in d])
    ck(f'쉬는 동안의 걸음은 한 틱에 {API.WALK_SPEED}칸까지', fastest <= API.WALK_SPEED + .012, round(fastest, 3)); w.errors()


for part in PARTS: globals()[part]()
done()
