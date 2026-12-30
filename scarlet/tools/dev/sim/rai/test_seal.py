"""test_seal.py: 체력 35 %: 봉인이 풀리는 장면(story/j, #ph 8)과 그 뒤의 한 번(p3_seal, 44). 장면의 그림 · 카메라 · 대사는 story/test_story.py 의 것이다.

    python3 -B test_seal.py <팩> [부분 …]

floor   무엇을 하던 중에 무엇으로 35 % 에 닿든: 체력은 거기서 멎고, 하던 것이 끝나면 장면 j 가 한 번 오고, 그 끝에서 바로 44 가 시작된다. 건너뛰어도 같다. 장면 동안은 맞지 않는다
five    그 한 번의 다섯 결과: 퍼펙트 · 막기 · 이른 막기(1단계) · 맞음 · 닷지(그리고 퍼펙트 닷지). 갈라지는 것 · 빈틈 · 균형 · 잃는 체력 · 넉다운. 난이도 다섯에서
wave    검기와 홍련은 장면의 앞뒤에서 같은 것이다: 새로 서지 않고, 튀지 않고, 밀려 들어오고, 갈라진 뒤에 남지 않는다          near    멀리 있으면 기다리고, 빈틈은 다가온 때부터다. 어디로 걸어도 30틱에 닿는다: 검기가 미는 동안에는 걸음이 25 %다(p/p3_seal/press)
ways    장면과 그 한 번의 언제 그로기 · 스킬 · 넉다운 · 죽음 · 나감 · /reload 가 와도: 봉인은 풀린 채로 이어지고, 홍련이 곁에 있고, 장면은 다시 오지 않는다(장면이 끊긴 때만 처음부터)
after   그 뒤의 바닥은 10 % 다. 처음 둘은 등을 맞대고, 별"""
from lib3 import *  # noqa: F401,F403

NAMES = ('floor', 'five', 'wave', 'near', 'ways', 'after'); PARTS, ONLY = parts(NAMES)
S = D3['seal']; HIT = S['hits'][0]
def stories(ev): return [e['n'] for e in ev if e['k'] == 'story']
def hold(w): w.P('curHealth', HPMAX)


def to44(w, skip=30, limit=700):
    """지금부터 44 의 첫 틱까지. skip = 장면에서 SPACE 를 누르기 시작하는 틱(None 이면 다 본다) -> 걸린 틱"""
    for i in range(limit):
        if w.sc('#pat') == S['tid'] and w.sc('#pt') <= 1 and w.sc('#ph') == PH['p3'] and w.sc('#stOn', 'st') == 0: return i
        w.face(); hold(w); w.tick(keys='s' if skip is not None and w.sc('#stOn', 'st') and w.sc('#stT', 'st') >= skip else '')
    return None


# ===================================================================================================== 닿는 때마다
def mid(key, n): return lambda w: (w.ready(D3[key]['at'], n='p3', wait=2), w.begin(key), w.lock(False), w.run(n, lambda: (w.face(), hold(w)) and {}))          # noqa: E731
WHEN = {'쉬는 동안': lambda w: w.ready(wait=2), '3페이즈의 첫 자세': lambda w: (w.ready(wait=2), w.go(81), w.until(lambda: w.sc('#ph') == PH['p3'], 260), w.run(6)), '다섯 손': mid('pass', 24), '손을 떠난 칼': mid('gate_a', 15), '도는 칼': mid('gate_b', 33), '던진 칼': mid('throw', 16), '소용돌이의 손': mid('rift', 24), '칼 잡는 손': mid('catch', 8),
        '빈틈': lambda w: w.play('pass', perfect3('pass'), n='p3', after=0, limit=D3['pass']['hits'][-1] + 14, wait=2), '소용돌이의 빈틈': lambda w: (w.play('rift', perfect3('rift'), n='p3', after=0, limit=54, wait=2), w.until(lambda: w.sc('#opn') > 0 and w.vis, 20)), '그로기': lambda w: (w.ready(wait=2), cut_groggy(w), w.run(30)), '날아가는 동안': lambda w: (w.ready(wait=2), strike(w, 40, skill=1, down=1), w.run(8)), '누워 있는 동안': lambda w: (w.ready(wait=2), strike(w, 40, skill=1, down=1), w.run(40))}
BLOWS = {'평타': lambda w: strike(w, 99999, basic=1), '베타 스킬': lambda w: skill_hit(w, 1, dmg=99999), '넉다운 스킬': lambda w: skill_hit(w, 2, down=1, dmg=99999), '버스트 스킬': lambda w: skill_hit(w, 5, dmg=99999)}


def floor():
    w = World3(light=True)
    for name, make in WHEN.items():
        if ONLY and name not in ONLY: continue
        bad = {}
        for how, blow in BLOWS.items():
            if name == '칼 잡는 손' and how == '평타': continue          # 펴진 손바닥은 평타를 붙잡는다: 그 타는 들어가지 않는다
            make(w); w.lock(False)
            for _ in range(12):
                if 'rlk_mb_inv' not in w.body.tags and w.sc('#btHold', 'cb') == 0: break
                w.tick()
            e0, r0 = len(w.ev), len(w.rows); blow(w); hold(w); w.tick(); hp = w.B('mhpC'); q = []
            if hp != HP35: q.append(('체력', hp))
            n = next((i for i in range(400) if w.sc('#ph') == PH['seal'] or [w.face(), hold(w), w.tick()] is None), None)
            if n is None: bad[how] = q + ['장면이 오지 않는다', w.sc('#pat'), w.sc('#stg'), w.sc('#rec'), w.sc('#due')]; continue
            x = [t for t in quiet3(w) + w.left(fx=False) if 'rlk_rd_tb' not in t and 'rlk_rd_wv' not in t]          # 그림을 건너뛰는 모의(light)에서는 칼의 그림을 거두는 줄(fx/clear)도 돌지 않는다: 그것은 test_cut3 이 본다
            if x: q.append(('장면에 남은 것', x[:5]))
            strike(w, 500); w.run(3); strike(w, 500, skill=1, down=1); i = to44(w)
            if i is None: q.append(('44 가 오지 않는다', w.sc('#ph'), w.sc('#pat'), w.sc('#stOn', 'st')))
            ev = w.ev[e0:]; st = stories(ev)
            if st.count('story/go') != 1 or st.count('flow/op/done_j') != 1 or {x['mhp'] for x in w.rows[r0 + 1:]} != {HP35} or w.sc('#sld') != 1: q.append((st, sorted({x['mhp'] for x in w.rows[r0 + 1:]}), '#sld', w.sc('#sld')))
            j = [e['pt'] for e in ev if e['k'] == 'judge' and e['t'] > w.rows[r0 + 1 + n]['t']] if r0 + 1 + n < len(w.rows) else []
            if j: q.append(('장면에서 맞았다', j))
            if q: bad[how] = q
        ck(f'{name}: 평타 · 스킬 · 버스트 어느 것으로 35 % 에 닿아도 거기서 멎고, 장면 j 가 한 번 오고, 바로 44 가 시작된다', not bad, dict(list(bad.items())[:3]))
    w.scene_j(None); e0 = len(w.ev); i = to44(w, skip=None); ck(f'장면을 다 보아도 같다({i}틱)', i is not None and stories(w.ev[e0:]).count('flow/op/done_j') == 1, i); w.errors()


# ===================================================================================================== 다섯 결과
def five():
    for lv in LV:
        w = World3(lv=lv, light=True); w.seal(); w.tick(); w.until(lambda: w.sc('#pt') == HIT - 14, 30); sn = w.snap(); full_ = lose3('seal', lv)[0]; want = {3: 0, 2: full_ // 5, 1: full_ // 2, 0: full_}; met, bad = {}, {}
        for how in [f'F{n}' for n in range(13)] + [f'S{n}' for n in range(1, 13)] + ['-']:
            w.back(sn); e0, r0, b0 = len(w.ev), len(w.rows), w.B('bal'); hold(w); press = HIT - int(how[1:]) if how != '-' else -1
            for _ in w.span(HIT - 14 + 60 - HIT + 14): w.face(); w.tick(f=how[0] == 'F' and w.sc('#pt') + 1 == press and w.sc('#pat') == S['tid'], q=how[0] == 'S' and w.sc('#pt') + 1 == press and w.sc('#pat') == S['tid'])
            ev, rs = w.ev[e0:], w.rows[r0:]; j = [e for e in ev if e['k'] == 'judge']; lost = sum(e['v'] for e in ev if e['k'] == 'lose'); split_ = [e['pt'] for e in ev if e['k'] == 'fx3' and e['n'] == 'wave_split']; opened = max(x['opn'] for x in rs) > 0; pips = b0 - min(x['bal'] for x in rs)
            kind = '닷지' if j and j[0]['dodged'] and j[0]['parT'] != 3 else {3: '퍼펙트', 2: '막기', 1: '늦은 막기', 0: '맞음'}[j[0]['parT'] or 0] if j else '빗나감'
            if j and j[0]['pdg'] and j[0]['parT'] != 3: kind = '퍼펙트 닷지'
            met.setdefault(kind, []).append(how); ok_ = dict(퍼펙트=(True, 3, 0), 막기=(True, 0, want[2]), 닷지=(False, 0, 0)).get(kind) or {'늦은 막기': (False, 0, want[1]), '맞음': (False, 0, want[0]), '퍼펙트 닷지': (False, 0, 0)}.get(kind)
            if ok_ is None or opened != ok_[0] or pips != ok_[1] or abs(lost - ok_[2]) > 1 or len(split_) != 1 or w.tags('rlk_rd_wv') or w.tags('rlk_rd_fl') or w.sc('#alSt') == 0: bad[how] = (kind, '빈틈', opened, '균형', pips, '잃음', lost, '갈라짐', split_, w.left(), '약속', ok_)
        ck(f'{LV[lv]}: 퍼펙트와 막기는 검기를 가르고 60틱을 열고(퍼펙트는 균형 세 칸), 늦은 막기는 절반을 잃고, 맞으면 다 잃고, 닷지하면 지나간다. 어느 쪽이든 검기는 한 번 갈라지고 남지 않는다', not bad and {'퍼펙트', '막기', '늦은 막기', '맞음', '퍼펙트 닷지'} <= set(met), (sorted(met), dict(list(bad.items())[:4]))); note(f'{LV[lv]}: ' + ' · '.join(f'{k} {" ".join(v)}' for k, v in met.items())); w.errors(LV[lv])
    w = World3(light=True); w.play('seal', after=0, limit=HIT + 6); ck('맞으면 넘어진다', w.sc('#kd', 'sk') == 1, w.sc('#kd', 'sk'))


# ===================================================================================================== 이어지는 것
def wave():
    for skip in (30, None):
        w = World3(light=True); w.scene_j(None); pos, hist = {}, []; e0 = len(w.ev)
        for _ in range(700):
            wv, st, al = w.one('rlk_rd_wv'), w.one('rlk_st_hr'), w.one(HER); pt = w.sc('#pt') if w.sc('#pat') == S['tid'] else -1; hist.append((w.sc('#ph'), w.sc('#stT', 'st'), pt, wv and (wv.id, tuple(wv.pos)), (al or st) and ((al or st).id, tuple((al or st).pos)), len(w.tags('rlk_rd_wv')), sum(e.etype == 'item_display' for e in w.tags('rlk_hr_part'))))
            if pt == HIT - 1: break
            w.face(); hold(w); w.tick(keys='s' if skip and w.sc('#stT', 'st') >= skip else '')
        i = next(i for i, h in enumerate(hist) if h[2] >= 0); a, b = hist[i - 1], hist[i + 1]; say = '건너뛴 장면' if skip else '다 본 장면'; g = lambda k: a[k] and b[k]          # noqa: E731
        ck(f'{say}: 검기는 장면의 앞뒤에서 같은 것이고 자리도 같다', bool(g(3)) and a[3][0] == b[3][0] and math.dist(a[3][1], b[3][1]) < .7 and {h[5] for h in hist[i - 1:]} == {1}, (a[3], b[3], {h[5] for h in hist[i - 1:]})); ck(f'{say}: 홍련의 표식도 부품도 그대로 이어진다', bool(g(4)) and a[4][0] == b[4][0] and math.dist(a[4][1], b[4][1]) < .5 and len({h[6] for h in hist[i - 1:]}) == 1, (a[4], b[4], {h[6] for h in hist[i - 1:]}))
        d = [math.dist(h[3][1][::2], w.av.pos[::2]) for h in hist[i + 1:]]; ck(f'{say}: 검기는 다가오기만 하고 튀지 않는다, 타격의 앞 틱에 {d[-1]:.1f}칸', all(y <= x + .05 and x - y < 1.0 for x, y in zip(d, d[1:])) and .8 < d[-1] < 3.4, [round(x, 2) for x in d])
        for _ in w.span(80): w.face(); hold(w); w.tick()
        ck(f'{say}: 갈라진 뒤에 남지 않는다', not w.tags('rlk_rd_wv') and not w.tags('rlk_st_hr') and len(w.tags(HER)) == 1, w.left()); w.errors(say)


def near():
    w = World3(light=True); go = lambda v: v * pace_of(w); bad = {}          # noqa: E731
    ways = {'서서': None, '뒤로': lambda w: w.walk(go(WALK), keep=99), '앞으로': lambda w: w.walk(-go(WALK), keep=2.2), '오른쪽': lambda w: w.strafe(go(WALK)), '왼쪽': lambda w: w.strafe(-go(WALK)), '옆으로 달려': lambda w: w.strafe(go(.28)), '뒤로 달려': lambda w: w.walk(go(.28), keep=99)}
    for n, f in ways.items(): r = w.play('seal', perfect3('seal'), move=f, after=0); bad.update({n: (r.hits, r.tiers)} if (r.hits, r.tiers) != ([HIT], [3]) else {})
    ck('검기가 미는 동안에는 발이 무겁다: 어디로 걷고 달려도 30틱에 닿고 퍼펙트로 막힌다', not bad, bad); w.seal(); v = {}
    for _ in range(60): w.face(); hold(w); r = w.tick(); v.setdefault(r['pt'] if r['pat'] == S['tid'] else 99, round(100 * pace_of(w)))
    ck('걸음은 타격까지 25 %, 네 틱 뒤에는 제 속도다', {v[t] for t in range(2, HIT)} == {25} and all(v[t] == 100 for t in v if t >= HIT + 5), v)
    r = w.play('seal', {5: 'S'}, after=60); ck('닷지로 비켜서면 닿지 않고, 잃는 것 없이 이어진다', not w.tags('rlk_rd_wv') and w.sc('#sld') == 1, (r.hits, r.tiers)); said = []
    for far, f in (('다가간다', lambda w: w.walk(-.28, keep=2.4)), ('서 있는다', None)):
        w.seal(); w.tick(); w.until(lambda: w.sc('#pt') == HIT - 2, 40); w.face(); w.tick(f=True); w.until(lambda: w.sc('#opn') > 0, 14, '빈틈이 오지 않는다'); d0 = w.rows[-1]['d']; n = close = 0
        while w.sc('#opn') > 0 and n < 200:
            (f or World3.face)(w); w.lock(True); r = w.tick(); n += 1; close += r['d'] <= SEALED['near'] + .2
        said.append((far, round(d0, 1), n, close))
    (_, _, n1, c1), (_, d2, n2, c2) = said; ck(f'달려가면 40틱 넘게 벨 수 있고, 서 있으면 {SEALED["most"]}틱을 기다려 준다', c1 >= 40 and S['op'] + SEALED['most'] - 8 <= n2 <= S['op'] + SEALED['most'] + 6, said); note(f'빈틈: {said}'); w.errors()


# ===================================================================================================== 끊기는 길
WAYS = {'그로기': cut_groggy, '스킬': cut_skill, '넉다운': cut_down, '죽음': cut_die, '나감': cut_leave, '/reload': cut_reload}
def back_in(w, name):
    if name == '나감': w.pl.tags.add('player')
    if name == '죽음': w.run(20); w.P('dead', 0); hold(w); w.fn('player/death/cleanup')


def ways():
    w = World3(light=True); w.s.cache['rlk:flow/on_death'] = []; w.scene_j(None); at = {}
    for t in (3, 100, 200, 280):
        w.until(lambda: w.sc('#stT', 'st') >= t, 400); at[f'장면 {t}'] = w.snap()
    w.seal(); w.tick()
    for t in (1, 8, 20, 28, 30, 33, 45): w.until(lambda: w.sc('#pt') >= t, 60); at[f'44 의 {t}틱'] = w.snap()
    w.seal(); w.play('seal', perfect3('seal'), after=0, limit=60); w.until(lambda: w.sc('#opn') > 0 and w.sc('#btHold', 'cb') == 0, 20); w.run(4); at['빈틈 4'] = w.snap(); w.run(30); at['빈틈 34'] = w.snap()
    for name, do in WAYS.items():
        bad = {}
        for tag, sn in at.items():
            w.back(sn); e0 = len(w.ev); hp = w.B('mhpC'); q = []; scene = tag.startswith('장면'); w.lock(False)
            try: do(w)
            except Exception as e: bad[tag] = f'{type(e).__name__} {e}'; continue
            for _ in range(30 if name in ('죽음', '나감') else 1): w.tick()
            back_in(w, name)
            for _ in range(900):
                if w.sc('#ph') == PH['p3'] and w.sc('#pat') in (D3['round']['tid'],) and w.sc('#pt') >= 2: break
                w.face(); hold(w); w.P('dead', 0); w.tick(keys='s' if w.sc('#stOn', 'st') and w.sc('#stT', 'st') >= 30 else '')
                if w.sc('#kd', 'sk'): w.fn('player/kd/up')
            r = w.rows[-1]; ev = w.ev[e0:]; st = stories(ev); hurt = strike_loss(name, hp, r['mhp'], scene)
            if r['pat'] != D3['round']['tid']: q.append(('등을 맞대고가 오지 않는다', {k: r[k] for k in ('ph', 'pat', 'opn', 'bk', 'sld', 'alSt', 'due')}))
            if hurt: q.append(hurt)
            if w.sc('#sld') != 1 or len(w.tags(HER)) != 1 or w.tags('rlk_rd_wv') or w.tags('rlk_st_hr'): q.append(('봉인 · 홍련 · 검기', w.sc('#sld'), len(w.tags(HER)), w.left()))
            if not scene and 'story/go' in st: q.append(('장면이 다시 왔다', st))
            if quiet3(w) and not w.sc('#pat'): q.append(quiet3(w))
            if q: bad[tag] = q
        ck(f'{name}: 장면과 44 와 그 빈틈의 {len(at)}곳에서 끊겨도 봉인이 풀린 싸움으로 이어진다', not bad, (len(bad), dict(list(bad.items())[:4])))
    bad = {}
    for tag, sn in at.items():          # 되살아나면 싸움이 접힌다: 라이덴도 홍련도 검기도 카메라도 남지 않는다
        w.back(sn); cut_die(w); w.run(20); back_in(w, '죽음'); w.fn('player/on_respawn'); w.run(4); d = w.s.storage['rlk:view']['ride']['d']; x = w.left(fx=False)
        if x or w.sc('#mbOn', 'mb') or w.sc('#stOn', 'st') or w.tags(HER) or abs(d - 3.5) > .001: bad[tag] = (x[:4], w.sc('#stOn', 'st'), d)
    ck('되살아나면 싸움이 접히고 남는 것이 없다', not bad, (len(bad), dict(list(bad.items())[:4]))); w.errors()


def strike_loss(name, hp, now, scene):
    """그 길이 준 피해 말고는 체력이 그대로인가"""
    most = 0 if scene or name in ('죽음', '나감', '/reload') else 120; return None if hp - most - BOSS_HP // 100 <= now <= hp else ('체력', hp, now)


# ===================================================================================================== 그 뒤
def after():
    w = World3(light=True); w.seal(); w.play('seal', perfect3('seal'), after=0, limit=60); w.until(lambda: w.sc('#opn') > 0 and w.sc('#btHold', 'cb') == 0, 20); w.lock(False); strike(w, 99999); ck(f'빈틈에서 아무리 세게 때려도 {HP10} 에서 멎는다', w.B('mhpC') == HP10, w.B('mhpC'))
    n = next((i for i in range(300) if w.sc('#ph') == PH['clock'] or [w.face(), hold(w), w.tick()] is None), None); ck('빈틈이 끝나면 바로 시계다', n is not None, (n, w.sc('#pat')))
    w.seal(); w.lock(False); r0 = len(w.rows)
    for _ in range(420): w.face(); hold(w); w.tick(); w.sc('#kd', 'sk') and w.fn('player/kd/up')
    sq = [k for k, _, _ in seq3(w.rows[r0:])]; ck(f'그 뒤의 처음 둘은 {" ".join(AFTER3)}', sq[:3] == ['seal', *AFTER3], sq[:6]); w.errors()


for part in PARTS: globals()[part]()
done()
