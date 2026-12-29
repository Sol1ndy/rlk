"""test_evade2.py: 라이덴 2페이즈의 패턴 열을 닷지로만 받는다. test_evade.py 와 같은 물음을 북의 마디(사이의 벼락도) · 네 번 베기 · 옆에서 세 번 · 창 하나하나 · 두 손 · 고리에 한다. 패턴은 난이도의 빠르기로 돈다.

    python3 -B test_evade2.py <팩> [once[:패턴,…]] [only[:패턴,…]] [easy] [normal] [hard] [extreme] [fish]          (fish = 간고등어; 난이도의 이름을 붙이지 않으면 보통)

once   타격 하나만 닷지하고 그 뒤로는 아무것도 하지 않는다. 퍼펙트의 창 안의 틱마다, 가만히 선 채로 또 뒤로 걸으면서: 언제나 퍼펙트이고, 세계가 여덟 틱 느려지고,
       넘는 동작이 끝날 때까지(실제 틱 19) 다음 타에도 맞지 않는다. 창보다 한 틱 이른 닷지는 퍼펙트가 아니다
only   오는 타격마다 창 안에서 닷지만 한다, 선 채로 또 뒤로 걸으면서: 패턴이 끝날 때까지 한 번도 맞지 않는다. 닷지는 북을 찢지 않는다"""
from lib2 import *  # noqa: F401,F403
LEVELS = {'easy': 0, 'normal': 1, 'hard': 2, 'extreme': 3, 'fish': 4}; PW = {0: 4, 1: 4, 2: 3, 3: 3, 4: 5}          # 퍼펙트 닷지의 창(틱): diff/apply 의 #dgPW
HELD, SAFE = 8, 19                                                                                                  # 세계가 멈추는 틱의 수 · 맞지 않는 마지막 실제 틱: player/def/beat/d/clock
PARTS, ONLY = parts(('once', 'only') + tuple(LEVELS)); LVS = [LEVELS[p] for p in PARTS if p in LEVELS] if any(a in LEVELS for a in ARGS) else [1]; PARTS = [p for p in PARTS if p not in LEVELS]; KS = [k for k in K2 if ONLY is None or k in ONLY]


def move(w, back): w.walk(WALK) if back and w.body and w.sc('#kd', 'sk') != 1 and w.sc('#btHold', 'cb') != 1 else w.face()


def film(w, key, back):
    """아무것도 막지 않고 패턴 하나를 지난다 -> (틱마다 담은 것 {서버 틱: 그 틱을 돌기 앞의 세계}, 타격이 판정되는 서버 틱들)"""
    w.ready(n=nth(key)); w.begin(key); n0 = len(w.ev); shots = {}
    for i in w.span(190):          # 북의 박자의 멈춤은 세지 않는다
        w.P('curHealth', HPMAX); shots[w.s.t + 1] = w.snap(); move(w, back); w.tick()
        if w.sc('#pat') != D2[key]['tid'] and i > 20 and not w.shots(): break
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


def coming(w, n, back):
    """아무것도 하지 않으면 n 틱 안에 오는 첫 타격까지의 틱. 세계는 제자리로 돌린다"""
    sn = w.snap(); n0 = len(w.ev); r = None
    for i in range(1, n + 1):
        move(w, back); w.tick()
        if any(e['k'] == 'judge' and not e['dodged'] for e in w.ev[n0:]): r = i; break
    w.back(sn); return r


for lv in LVS:
    w = World2(lv=lv, pace=True, light=True); name = {v: k for k, v in LEVELS.items()}[lv]
    for key in KS if 'once' in PARTS else ():
        for back in (False, True):
            shots, hits = film(w, key, back); bad, early = [], []; want = len(D2[key]['hits']) + len(D2[key]['throw']) + len(D2[key]['rings'])
            for k, at in enumerate(hits):
                for lead in range(PW[lv]):
                    pd, held, after = dodge(w, shots, at, lead, back)
                    if pd is None or held != HELD or [x for x in after if x <= SAFE]: bad.append((k + 1, lead, pd is not None, held, after))
                if k == 0 and not back and dodge(w, shots, at, PW[lv], back)[0] is not None: early.append(k + 1)          # 물러서며 닷지하면 고리는 늦게 닿는다
            say = f'{name} {key}{" 뒤로 걸으며" if back else ""}'
            ck(f'{say}: 타격 {len(hits)}번, 하나하나의 닷지가 모두 퍼펙트이고 느려지고 넘는 동안 맞지 않는다', hits and (back or len(hits) == want) and not bad, (len(hits), want, bad[:6])); back or ck(f'{say}: 창보다 이른 닷지는 퍼펙트가 아니다', not early, early)
    for key in KS if 'only' in PARTS else ():
        bad = {}
        for back in (False, True):
            for lead in range(1, PW[lv]):
                w.ready(n=nth(key)); w.begin(key); n0 = len(w.ev)
                for i in range(300):
                    w.P('curHealth', HPMAX); c = coming(w, lead + 1, back); move(w, back); r = w.tick(q=c == lead + 1, keys='s' if back and c == lead + 1 else '')
                    if r['pat'] != D2[key]['tid'] and i > 20 and not w.shots(): break
                j = [e for e in w.ev[n0:] if e['k'] == 'judge']; hit = [e['pt'] for e in j if not e['dodged']]
                if hit or not any(e['pdg'] for e in j) or w.sc('#dp') or w.sc('#dk') != nth(key): bad['뒤로' if back else '서서', lead] = (hit, w.sc('#dp'), w.sc('#dk'))
        ck(f'{name} {key}: 닷지만으로 한 번도 맞지 않는다(1 ~ {PW[lv] - 1}틱 앞에 누름, 서서 · 뒤로 걸으며), 북은 그대로다', not bad, bad)
    w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')
done()
