"""test_evade3.py: 라이덴 3페이즈의 패턴을 닷지로만 받는다. test_evade.py · test_evade2.py 와 같은 물음을 다섯 손 · 던진 칼 · 소용돌이의 팔 · 소용돌이로 던진 칼 · 창 · 검기 · 다섯 줄의 별 · 마지막 시계에 한다. 패턴은 난이도의 빠르기로 돈다.

    python3 -B test_evade3.py <팩> [once[:패턴,…]] [only[:패턴,…]] [easy] [normal] [hard] [extreme] [fish]          (fish = 간고등어; 난이도의 이름을 붙이지 않으면 보통)

once   타격 하나만 닷지하고 그 뒤로는 아무것도 하지 않는다. 퍼펙트의 창 안의 틱마다, 가만히 선 채로 또 뒤로 걸으면서: 언제나 퍼펙트이고, 세계가 여덟 틱 느려지고,
       넘는 동작이 끝날 때까지(실제 틱 19) 다음 타에도 맞지 않는다. 창보다 한 틱 이른 닷지는 퍼펙트가 아니다.
only   오는 타격마다 창 안에서 닷지만 한다, 선 채로 또 뒤로 걸으면서: 패턴이 끝날 때까지 한 번도 맞지 않는다. 시계의 바퀴는 여섯 가운데 다섯이 퍼펙트 닷지면 빈틈이 되고, 아니면 다시 돈다"""
from lib3 import *  # noqa: F401,F403
LEVELS = {'easy': 0, 'normal': 1, 'hard': 2, 'extreme': 3, 'fish': 4}; PW = {0: 4, 1: 4, 2: 3, 3: 3, 4: 5}          # 퍼펙트 닷지의 창(틱): diff/apply 의 #dgPW
KEEP = max(PW.values()) + 3          # 누를 수 있는 가장 이른 틱의 두 틱 앞까지 담아 둔다
HELD, SAFE_T = 8, 19                                                                                               # 세계가 멈추는 틱의 수 · 맞지 않는 마지막 실제 틱: player/def/beat/d/clock
PARTS, ONLY = parts(('once', 'only') + tuple(LEVELS)); LVS = [LEVELS[p] for p in PARTS if p in LEVELS] if any(a in LEVELS for a in ARGS) else [1]; PARTS = [p for p in PARTS if p not in LEVELS]; KS = [k for k in K3 if k != 'caught' and (ONLY is None or k in ONLY)]


def go(w, key):
    """그 패턴의 처음으로. 제 때에 한 번 오는 것(SPECIAL)은 그때의 처음으로"""
    if key in SPECIAL: w.enter(key); w.lock(key == 'seal')
    else: w.ready(D3[key]['at'], n=home(key)); w.begin(key)


def move(w, back): w.walk(WALK * pace_of(w)) if back and w.body and w.sc('#kd', 'sk') != 1 and w.sc('#btHold', 'cb') != 1 else w.face()
def over(w, key, i): return w.sc('#pat') != D3[key]['tid'] and i > 20 and not w.shots()


def film(w, key, back):
    """아무것도 막지 않고 패턴 하나를 지난다 -> (타격마다 그 앞의 몇 틱 {서버 틱: 그 틱을 돌기 앞의 세계}, 타격이 판정되는 서버 틱들)"""
    go(w, key); n0 = n1 = len(w.ev); shots, near = {}, {}; last = 0
    for i in range(190):
        w.P('curHealth', HPMAX); near[w.s.t + 1] = w.snap(); move(w, back); r = w.tick()
        if any(e['k'] == 'judge' for e in w.ev[n1:]): shots.update(near)
        n1 = len(w.ev); near.pop(w.s.t - KEEP, None)
        if over(w, key, i) or key in LAP3 and r['pt'] < last: break          # 놓친 바퀴는 처음부터 다시 온다
        last = r['pt']
    return shots, [e['t'] for e in w.ev[n0:] if e['k'] == 'judge']


def dodge(w, shots, at, lead, back):
    """at 틱의 타격을 lead 틱 앞에 닷지한다 -> (퍼펙트가 난 틱 또는 None, 세계가 멈춘 틱의 수, 그 뒤에 맞은 실제 틱들)"""
    press = at - lead; w.back(shots[max(min(shots), press - 2)]); n0 = len(w.ev); pd = None; held = 0
    for _ in range(60):
        w.P('curHealth', HPMAX); move(w, back and w.s.t < press); t = w.s.t + 1; r = w.tick(q=t == press, keys='s' if back and press - 1 <= t <= press + 2 else '')
        if pd is None and any(e['k'] == 'judge' and e['pdg'] for e in w.ev[n0:]): pd = w.s.t
        if pd is not None: held += r['hold']
        if w.s.t > (pd + 40 if pd else press + 20): break
    return pd, held, [e['t'] - (pd or press) for e in w.ev[n0:] if e['k'] == 'judge' and not e['dodged'] and e['t'] > (pd or 0)]


AHEAD = 14
def coming(w, n, back, c=None):
    """아무것도 하지 않으면 다음 타격까지의 틱(AHEAD 틱 안에 없으면 그보다 큰 수). c = 앞의 틱에 안 것: 아직 n 틱보다 멀면 하나만 줄인다. 세계는 제자리로 돌린다"""
    if c is not None and c - 1 > n: return c - 1
    sn = w.snap(); n0 = len(w.ev); r = AHEAD + 1
    for i in range(1, AHEAD + 1):
        move(w, back); w.tick()
        if any(e['k'] == 'judge' and not e['dodged'] for e in w.ev[n0:]): r = i; break
    w.back(sn); return r


for lv in LVS:
    w = World3(lv=lv, pace=True, light=True); name = {v: k for k, v in LEVELS.items()}[lv]
    for key in KS if 'once' in PARTS else ():
        for back in (False, True):
            shots, hits = film(w, key, back); bad, early = [], []; want = len(D3[key]['hits'])
            for k, at in enumerate(hits):
                for lead in range(PW[lv]):
                    pd, held, after = dodge(w, shots, at, lead, back)
                    if pd is None or held != HELD or [x for x in after if x <= SAFE_T]: bad.append((k + 1, lead, pd is not None, held, after))
                if k == 0 and not back and dodge(w, shots, at, PW[lv], back)[0] is not None: early.append(k + 1)
            say = f'{name} {key}{" 뒤로 걸으며" if back else ""}'
            ck(f'{say}: 타격 {len(hits)}번, 하나하나의 닷지가 모두 퍼펙트이고 느려지고 넘는 동안 맞지 않는다', hits and (back or len(hits) == want) and not bad, (len(hits), want, bad[:6])); back or ck(f'{say}: 창보다 이른 닷지는 퍼펙트가 아니다', not early, early)
    for key in KS if 'only' in PARTS else ():
        bad = {}
        for back in (False, True):
            for lead in range(1, PW[lv]):
                go(w, key); n0 = len(w.ev); last = 0; c = None
                for i in range(300):
                    w.P('curHealth', HPMAX); c = coming(w, lead + 1, back, c); move(w, back); r = w.tick(q=c == lead + 1, keys='s' if back and c == lead + 1 else '')
                    if over(w, key, i) or key in LAP3 and r['pt'] < last: break
                    last = r['pt']
                j = [e for e in w.ev[n0:] if e['k'] == 'judge']; hit = [e['pt'] for e in j if not e['dodged']]
                made = sum(bool(e['pdg']) for e in j); same = key not in LAP3 or (w.sc('#ph'), w.sc('#opn') > 0) == (PH['clock'], made >= CLOCK['need'])          # 퍼펙트 닷지 다섯이면 빈틈, 아니면 같은 바퀴
                if hit or not any(e['pdg'] for e in j) or not same: bad['뒤로' if back else '서서', lead] = (hit, w.sc('#ph'), made, w.sc('#opn'))
        ck(f'{name} {key}: 닷지만으로 한 번도 맞지 않는다(1 ~ {PW[lv] - 1}틱 앞에 누름, 서서 · 뒤로 걸으며){", 퍼펙트 닷지 다섯이면 빈틈이 온다" if key in LAP3 else ""}', not bad, bad)
    w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')
done()
