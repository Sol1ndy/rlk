"""test_end.py: 싸움의 끝(#ph 9): 시계의 셋째 빈틈에서 바닥(1 %)에 닿은 틱이나 그 빈틈이 다한 틱부터, 이야기의 장면 h(마지막 결투 · 대화 · 균열)를 지나, 싸움이 접히기까지. 장면의 그림 · 카메라 · 대사는 story/test_story.py, 끊기는 길은 test_cut3.py(scene)의 것이다.

    python3 -B test_end.py <팩> [부분 …]

enter   셋째 빈틈의 언제 무엇으로 끝내든, 한 번도 때리지 않든: 체력은 1 % 에서 멎고, 다음 틱에 장면 h 가 한 번 불리고, 하던 것이 모두 거둬진다. 그 뒤로는 아무도 맞지 않는다
whole   시험의 싸움은 돌아온 자리에서, 스토리의 싸움은 문 앞에서(flow/door/won 한 번) 끝난다. 아무것도 남지 않는다          skip    건너뛰면 장면의 끝부분만 보고 같은 길로 끝난다
cost    한 틱의 명령"""
from lib3 import *  # noqa: F401,F403

NAMES = ('enter', 'whole', 'skip', 'cost'); PARTS, _ = parts(NAMES)
HP1 = BOSS_HP // 100; LEN, TAIL = 1985, 195          # 장면 h 의 길이 · 건너뛰면 남는 끝부분
BLOWS = {'평타': lambda w: strike(w, 99999, basic=1), '베타 스킬': lambda w: skill_hit(w, 1, dmg=99999), '넉다운 스킬': lambda w: skill_hit(w, 2, down=1, dmg=99999), '버스트 스킬': lambda w: skill_hit(w, 5, dmg=99999)}
WHEN = {'셋째 빈틈의 처음': 0, '셋째 빈틈의 가운데': 20, '셋째 빈틈의 끝': 38}


def enter():
    w = World3()
    for name, n0 in WHEN.items():
        bad = {}
        for how, blow in {**BLOWS, '때리지 않음': None}.items():
            if blow is None and n0: continue
            w.last_open(); w.run(n0); w.lock(False); w.P('curHealth', HPMAX)
            for _ in range(12):          # 감춰진 틱에는 맞지 않는다
                if 'rlk_mb_inv' not in w.body.tags: break
                w.tick()
            hp, e0 = w.P('curHealth'), len(w.ev); n = parts_of(w); w.B('mhpC', HP1 if blow is None else w.B('mhpC')); blow(w) if blow else w.until(lambda: w.sc('#ph') == PH['over'], 80, '빈틈이 다해도 끝나지 않는다'); w.tick()
            for _ in range(12):          # 퍼펙트의 멈춤 안에서는 모듈이 돌지 않는다
                if w.sc('#btHold', 'cb') == 0: break
                w.tick()
            q = gone_to(w, 'h', PH['over'], HP1); w.run(4); ev = w.ev[e0:]
            if n < w.n3: q['부품'] = (n, w.n3)
            if [e['n'] for e in ev if e['k'] == 'story' and e['n'] == 'story/go'] != ['story/go']: q['부름'] = [e['n'] for e in ev if e['k'] == 'story']
            if w.left(fx=False) or loose(w): q['남은 것'] = (w.left(fx=False)[:4], len(loose(w)))
            if w.P('curHealth') != hp or [e for e in ev if e['k'] in ('judge', 'lose')]: q['맞았다'] = (hp, w.P('curHealth'))
            if q: bad[how] = q
        ck(f'{name}: 평타 · 스킬 · 버스트 어느 것으로 끝내도{"" if n0 else ", 때리지 않아도"} 체력 {HP1} 에서 멎고 장면 h 가 한 번 불리고 하던 것이 모두 거둬진다', not bad, dict(list(bad.items())[:3]))
    w.errors()


def through(w, skip=None, limit=2600):
    """장면 h 를 지나 싸움이 접히기까지(스토리의 싸움이면 flow/door/won 이 불리기까지) -> 걸린 틱"""
    e0 = len(w.ev)
    for i in range(limit):
        if w.body is None or any(e['n'] == 'flow/door/won' for e in w.ev[e0:]): return i
        w.tick(keys='s' if skip is not None and w.sc('#stOn', 'st') and w.sc('#stT', 'st') >= skip else '')
    raise AssertionError(f'싸움이 접히지 않는다: #ph {w.sc("#ph")} #stOn {w.sc("#stOn", "st")} #stT {w.sc("#stT", "st")}')


def ends(skip, lo, hi):
    for name, bs in (('시험의 싸움', 0), ('스토리의 싸움', 1)):
        w = World3(); w.s.cache['rlk:flow/door/won'] = []; w.end(); w.sc('#flBs', 'fl', bs); w.sc('#mbTest', 'mb', 1 - bs); hp, e0 = w.P('curHealth'), len(w.ev); t = through(w, skip); ev = w.ev[e0:]; st = [e['n'] for e in ev if e['k'] == 'story']
        ck(f'{name}: 체력이 마지막 바닥에 닿고 {t}틱 뒤에 싸움이 접힌다({lo} ~ {hi})', lo <= t <= hi, t); ck(f'{name}: 장면은 한 번 돌고 끝나는 길은 하나다', st.count('story/h/fin') == st.count('flow/op/done_h') == 1 and st.count('flow/door/won') == bs, st)
        ck(f'{name}: 그동안 아무도 맞지 않는다', not [e for e in ev if e['k'] in ('judge', 'lose')] and w.P('curHealth') in (hp, HPMAX), ([e['k'] for e in ev if e['k'] in ('judge', 'lose')][:4], hp, w.P('curHealth')))
        if bs: w.fn('mboss/cleanup'); w.sc('#flBs', 'fl', 0)
        w.run(6); ck(f'{name}: 남는 것이 없다', w.body is None and not w.left() and not w.scheds() and not [e for e in w.s.ents if e.alive and any(x.startswith(('rlk_rd_', 'rlk_st_')) for x in e.tags)] and w.sc('#mbOn', 'mb') == 0 and w.sc('#mbCam', 'mb') != 1 and w.sc('#stOn', 'st') == 0, (w.left(), w.scheds()[:3], w.sc('#mbOn', 'mb'), sorted({x for e in w.s.ents if e.alive for x in e.tags if x.startswith(('rlk_rd_', 'rlk_st_'))})[:6])); w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')


def whole(): ends(None, LEN, LEN + 16)
def skip(): ends(30, TAIL, TAIL + 90)


def cost():
    w = World3(); w.count_lines(); w.end(); r0 = len(w.rows); through(w); q = [(r['stt'], a, b) for r, a, b in zip(w.rows[r0:], w.cmds[r0:], w.mine[r0:]) if r['st']]; m = sum(x[1] for x in q) / len(q); a = sorted(q, key=lambda x: -x[1])[:6]
    ck('장면 h: 온 게임이 한 틱에 평균 900, 한 번에 2,600까지', m <= 900 and a[0][1] <= 2600, (round(m), a[:3])); note(f'장면 h: 온 게임 평균 {m:.0f}, 가장 많은 틱 {[(x[0], x[1]) for x in a]}'); w.errors()


for part in PARTS: globals()[part]()
done()
