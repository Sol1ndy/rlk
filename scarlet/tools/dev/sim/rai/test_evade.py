"""test_evade.py: 라이덴의 패턴 열하나를 닷지로만 받는다. 패턴은 난이도의 빠르기로 돈다(사용자 12-26: 「일부 패턴이 닷지할 때 슬로우가 안 걸리고 닷지 모션중인데 때려」).

    python3 -B test_evade.py <팩> [once] [only] [easy] [normal] [hard] [extreme] [fish]          (fish = 간고등어; 난이도의 이름을 붙이지 않으면 보통)

once   타격 하나만 닷지하고 그 뒤로는 아무것도 하지 않는다. 퍼펙트의 창 안의 틱마다, 가만히 선 채로 또 뒤로: 언제나 퍼펙트이고, 세계가 여덟 틱 느려지고,
       넘는 동작이 끝날 때까지(실제 틱 19) 다음 타에도 맞지 않는다. 창보다 한 틱 이른 닷지는 퍼펙트가 아니다
only   오는 타격마다 창 안에서 닷지만 한다: 패턴이 끝날 때까지 한 번도 맞지 않는다"""
from lib import *  # noqa: F401,F403
LEVELS = {'easy': 0, 'normal': 1, 'hard': 2, 'extreme': 3, 'fish': 4}; PW = {0: 4, 1: 4, 2: 3, 3: 3, 4: 5}          # 퍼펙트 닷지의 창(틱): diff/apply 의 #dgPW
HELD, SAFE = 8, 19                                                                                                  # 세계가 멈추는 틱의 수 · 맞지 않는 마지막 실제 틱: player/def/beat/d/clock
PARTS, _ = parts(('once', 'only') + tuple(LEVELS)); LVS = [LEVELS[p] for p in PARTS if p in LEVELS] if any(a in LEVELS for a in ARGS) else [1]; PARTS = [p for p in PARTS if p not in LEVELS]


def blows(w, key):
    """아무것도 하지 않을 때 타격이 판정되는 서버 틱들"""
    n0 = len(w.ev)
    for i in range(130):
        w.P('curHealth', HPMAX); w.face(); w.tick()
        if w.sc('#pat') != D[key]['tid'] and i > 20 and not w.shots(): break
    return [e['t'] for e in w.ev[n0:] if e['k'] == 'judge']


def dodge(w, start, at, lead, keys):
    """at 틱의 타격을 lead 틱 앞에 닷지한다 -> (퍼펙트가 난 틱 또는 None, 세계가 멈춘 틱의 수, 그 뒤에 맞은 실제 틱들)"""
    w.back(start); n0 = len(w.ev); press = at - lead; pd = None; held = 0
    for _ in range(170):
        w.P('curHealth', HPMAX); w.face(); t = w.s.t + 1; r = w.tick(q=t == press, keys=keys if press - 1 <= t <= press + 2 else '')
        if pd is None and any(e['k'] == 'judge' and e['pdg'] for e in w.ev[n0:]): pd = w.s.t
        if pd is not None: held += r['hold']
        if w.s.t > (pd + 40 if pd else press + 30): break
    return pd, held, [e['t'] - (pd or press) for e in w.ev[n0:] if e['k'] == 'judge' and not e['dodged'] and e['t'] > (pd or 0)]


def coming(w, n):
    """아무것도 하지 않으면 n 틱 안에 오는 첫 타격까지의 틱. 세계는 제자리로 돌린다"""
    sn = w.snap(); n0 = len(w.ev); r = None
    for i in range(1, n + 1):
        w.face(); w.tick()
        if any(e['k'] == 'judge' and not e['dodged'] for e in w.ev[n0:]): r = i; break
    w.back(sn); return r


for lv in LVS:
    w = World(lv=lv, pace=True, light=True); name = {v: k for k, v in LEVELS.items()}[lv]
    for key in KEYS if 'once' in PARTS else ():
        w.ready(START[key]); w.begin(key); start = w.snap(); hits = blows(w, key); bad, early = [], []
        for k, at in enumerate(hits):
            for keys in ('', 's'):
                for lead in range(PW[lv]):
                    pd, held, after = dodge(w, start, at, lead, keys)
                    if pd is None or held != HELD or [x for x in after if x <= SAFE]: bad.append((k + 1, lead, keys, pd is not None, held, after))
            if k == 0 and dodge(w, start, at, PW[lv], '')[0] is not None: early.append(k + 1)
        ck(f'{name} {key}: 타격 {len(hits)}번, 하나하나의 닷지가 모두 퍼펙트이고 느려지고 넘는 동안 맞지 않는다', hits and not bad, bad[:6]); ck(f'{name} {key}: 창보다 이른 닷지는 퍼펙트가 아니다', not early, early)
    for key in KEYS if 'only' in PARTS else ():
        bad = {}
        for lead in range(1, PW[lv]):
            w.ready(START[key]); w.begin(key); n0 = len(w.ev)
            for i in range(260):
                w.P('curHealth', HPMAX); w.face(); c = coming(w, lead + 1); r = w.tick(q=c == lead + 1)
                if r['pat'] != D[key]['tid'] and i > 20 and not w.shots(): break
            hit = [e['pt'] for e in w.ev[n0:] if e['k'] == 'judge' and not e['dodged']]
            if hit or not any(e['k'] == 'judge' and e['pdg'] for e in w.ev[n0:]): bad[lead] = hit
        ck(f'{name} {key}: 닷지만으로 한 번도 맞지 않는다(1 ~ {PW[lv] - 1}틱 앞에 누름)', not bad, bad)
    w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')
done()
