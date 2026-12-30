"""test_clock.py: 마지막 10 %, 시계(#ph 7). 둘레의 소용돌이 열둘, 도는 빛, 홍련의 여섯과 플레이어의 여섯, 세 바퀴.

    python3 -B test_clock.py <팩> [부분 …]          drum · hand · tap 은 drum:easy,lap3 처럼 난이도와 바퀴를 고를 수 있다

ring    고리는 세계에 서 있고(카메라를 돌려도 그대로) 어디서 시작해도 경기장 안에 다 들어간다. 빛은 자리마다 제 틱에 있고, 빛이 닿은 소용돌이가 번쩍이고, 8틱 뒤에 거기서 창이 나온다
beat    여섯 타를 퍼펙트로 막거나, 사이사이에 닷지를 해도 빛과 창은 제 틱이다          count   여섯 가운데 다섯이면 바퀴가 되고 넷이면 다시 돈다. 세는 것은 막기 2단계(그 박에 한 번만 눌렀을 때) · 퍼펙트 · 퍼펙트 닷지뿐이다
open    빈틈 셋의 길이와 피해와 바닥, 셋째에서 장면 h          drum    2 · 3 · 4 · 5틱마다 두드리는 F 는 어느 난이도에서도 바퀴를 넘기지 못한다
hand    제 여섯 타에만 누르는 손은 늘 퍼펙트다(다섯 난이도, 진짜 빠르기, 어디로 걷든)          tap     홍련의 박에도 함께 두드리는 손은 벌을 받지 않는다: 제 여섯 타가 그대로 퍼펙트다
stay    걷고 뛰고 달리고 닷지해도 고리를 나가지 못한다. 가운데에서 밖으로 한 닷지는 1.1칸에서 끝나고, 안으로 한 닷지는 막히지 않는다(player/dodge/ring)          ways    죽음 · 나감 · /reload: 그 바퀴를 처음부터. 싸움이 끝나는 길에서는 고리도 표식도 남지 않는다"""
from lib3 import *  # noqa: F401,F403

NAMES = ('ring', 'beat', 'count', 'open', 'drum', 'hand', 'tap', 'stay', 'ways'); PARTS, ONLY = parts(NAMES)
LVS = [v for v in LV if ONLY is None or LV[v] in ONLY or not set(ONLY) & set(LV.values())]; LPS = [k for k in LAP3 if ONLY is None or k in ONLY or not set(ONLY) & set(LAP3)]
C = CLOCK; EDGE = C['stay'] + .45          # 가장 멀리 나가 있는 거리(칸): 머무는 거리 + 미는 동안의 여유
def hold(w): w.P('curHealth', HPMAX)
def angle(i): return C['first'] + C['step'] * i
def mid(w): q = w.one(MIDDLE); return (q.pos[0], q.pos[2], q.rot[0]) if q else None
def seat(w, i): x, z, y = mid(w); u = way(y + angle(i)); return (x + u[0] * C['r'], z + u[1] * C['r'])
def out_(w): m = mid(w); return math.dist(m[:2], w.av.pos[::2]) if m else 0.0
def spot_of(w, p): x, z, y = mid(w); return wrap(yaw_to((x, z), p) - y), math.dist(p, (x, z))          # (가운데에서 본 각도, 거리)
def way(a): r = math.radians(a); return -math.sin(r), math.cos(r)


def lap(w, key, press=None, act=None, move=None, look=None, limit=400):
    """그 바퀴를 한 번: press = {타의 번호(1부터): (키, 앞의 틱)} 또는 act(pt) -> 키 · 결과 {hits, tiers, res, rok, opened}"""
    w.enter(key); e0, r0 = len(w.ev), len(w.rows); d = D3[key]; plan = {d['hits'][i - 1] - n: k for i, (k, n) in (press or {}).items()}; seen = False; last = 0
    for _ in range(limit):
        on = w.sc('#pat') == d['tid']; pt = w.sc('#pt') + 1 if on else -1
        if seen and not on: break
        (move or World3.face)(w); hold(w); kw = act(pt) if act else w.hand(plan, pt); r = w.tick(**kw)
        if w.sc('#kd', 'sk'): w.fn('player/kd/up')
        if seen and r['pat'] == d['tid'] and r['pt'] < last: break          # 못 막은 바퀴는 쉬지 않고 처음부터 다시 돈다
        if r['pat'] == d['tid']: seen, last = True, r['pt']
        if look and r['pat'] == d['tid']: look(w, r)
    ev = w.ev[e0:]; j = [e for e in ev if e['k'] == 'judge']; return dict(j=j, hits=[e['pt'] for e in j], tiers=[e['parT'] for e in j], rok=max(x['rok'] for x in w.rows[r0:]), opened=w.sc('#opn') > 0, ev=ev, rows=w.rows[r0:], loss=sum(e['v'] for e in ev if e['k'] == 'lose'))


# ===================================================================================================== 고리
def ring():
    w = World3(); w.ready(wait=2, n='low'); w.lock(False); strike(w, 99999); w.until(lambda: w.sc('#ph') == PH['clock'], 300); e0 = len(w.ev); w.until(lambda: w.sc('#pat') == D3['lap1']['tid'], 120); ev = [e for e in w.ev[e0:] if e['k'] == 'fx3' and e['n'] == 'ring']; t0 = ev[0]['t'] if ev else 0; bad = []
    for k, e in enumerate(ev):
        a, d = spot_of(w, e['pos'][::2]); i = (C['back'] + k) % C['n']
        if abs(wrap(a - angle(i))) > 1 or abs(d - C['r']) > .05 or e['t'] - t0 != 2 * k or not C['y'][0] - .05 <= e['pos'][1] - 201 <= C['y'][1] + .05: bad.append((i, round(a), round(d, 2), e['t'] - t0, round(e['pos'][1] - 201, 2)))
    ck(f'소용돌이 {C["n"]}개가 뒤에서부터 시계 방향으로 두 틱마다 하나씩, 반지름 {C["r"]}칸 · 높이 {C["y"]} 에 열린다', len(ev) == C['n'] and not bad, (len(ev), bad[:4])); d = w.rows[-1]['d']; ck(f'라이덴은 앞 {C["stand"][0]}칸에 서서 가운데를 본다', abs(math.dist(mid(w)[:2], w.body.pos[::2]) - C['stand'][0]) < .3 and abs(abs(spot_of(w, w.body.pos[::2])[0]) - C['stand'][1]) < 2, (d, spot_of(w, w.body.pos[::2])))
    disp = {e.id: tuple(e.pos) for e in w.tags('rlk_rd_rg')}; bad, seen = {}, {}
    def turn(w, r):          # 카메라를 돌리며 한 바퀴
        w.pl.rot = [(w.pl.rot[0] + 3) % 360, 0.0]; lt = w.one('rlk_rd_lt'); pt = r['pt']
        if lt and pt % pace == 0: seen[pt] = spot_of(w, lt.pos[::2])
    for n, key in enumerate(LAP3):
        pace = C['pace'][n]; seen.clear(); r = lap(w, key, {i: ('F', 1) for i in range(1, 7)}, look=turn, move=lambda w: w.face(False)); q = {}
        for j in range(C['n']):
            i = (C['back'] + j) % C['n']; a = seen.get(pace * j if j else 0, seen.get(0)) if j else (angle(i), C['r'] - .45)
            if a is None or abs(wrap(a[0] - angle(i))) > 2 or abs(a[1] - (C['r'] - .45)) > .06: q[j, '빛'] = a
            fl = [e for e in r['ev'] if e['k'] == 'fx3' and e['n'] == 'ring_flare' and e['pt'] == pace * j and e['pat'] == D3[key]['tid']]; arm = [e for e in r['ev'] if e['k'] == 'arm' and e['pt'] == pace * j and e['pat'] == D3[key]['tid'] and e['n'] != 'clear']
            if len(fl) != 1: q[j, '번쩍'] = len(fl)
            if len(arm) != 1 or abs(wrap(spot_of(w, arm[0]['pos'][::2])[0] - angle(i))) > 2 or arm[0]['n'].endswith('s') != (j < 6): q[j, '창'] = [(e['n'], spot_of(w, e['pos'][::2])) for e in arm]
        blk = [e['pt'] for e in r['ev'] if e['k'] == 'fx3' and e['n'] == 'ally_block' and e['pat'] == D3[key]['tid']]
        if q or r['hits'] != list(D3[key]['hits']) or blk != list(D3[key]['hers']): bad[key] = (q, r['hits'], blk)
    ck('카메라를 돌려도: 빛은 자리마다 제 틱에 있고, 그 틱에 그 소용돌이가 번쩍이며 창이 나오고, 뒤의 여섯은 홍련이, 앞의 여섯은 플레이어가 막는다(세 바퀴)', not bad, bad)
    w.clock(3); ck('고리는 세 바퀴 내내 같은 자리에 서 있다', len(disp) >= C['n'] and all(e.alive for e in w.tags('rlk_rd_rg')), len(disp)); w.errors(); bad = {}
    w = World3(light=True)
    for a in range(0, 360, 30):
        for far in (24.3, 20.0):
            u = way(a); w.ready(wait=1, n='low', x=MID[0] + u[0] * (far - 5), z=MID[1] + u[1] * (far - 5), dist=2.6); w.put(MID[0] + u[0] * far, MID[1] + u[1] * far); w.run(2, lambda: w.face() or {}); w.go(86, lock=False); w.until(lambda: w.sc('#pat') == D3['lap1']['tid'], 160, f'{a} {far}'); m = mid(w); rim = max(off(*seat(w, i)) for i in range(C['n'])); b = off(*w.body.pos[::2])
            if rim > 25.1 or b > RING + .1 or out_(w) > EDGE + .2 or w.sc('#alSt') != 10: bad[a, far] = (round(rim, 2), round(b, 2), round(out_(w), 2), w.sc('#alSt'))
    ck('경기장의 어디에서 시작해도 고리와 라이덴이 안에 들고, 바퀴가 시작할 때 플레이어는 가운데에 있다', not bad, (len(bad), dict(list(bad.items())[:6]))); w.errors()


# ===================================================================================================== 박자
def beat():
    w = World3(light=True); bad = {}
    for key in LPS:
        d = D3[key]; hs = d['hits']; first = {}
        for name, act in (('퍼펙트', lambda pt: dict(f=pt + 1 in hs)), ('사이의 닷지', lambda pt: dict(f=pt + 1 in hs, q=pt in {h + 4 for h in hs[:-1]})), ('홍련의 박에서 닷지', lambda pt: dict(f=pt + 1 in hs, q=pt in d['hers']))):
            at = {}
            def look(w, r):
                lt = w.one('rlk_rd_lt'); lt and at.setdefault(r['pt'], tuple(round(x, 1) for x in spot_of(w, lt.pos[::2])))
            r = lap(w, key, act=act, look=look); first = first or at; far = {t: (first[t], p) for t, p in at.items() if t in first and (abs(wrap(p[0] - first[t][0])) > 2 or abs(p[1] - first[t][1]) > .1)}
            if r['hits'] != list(hs) or far or name == '퍼펙트' and (r['tiers'] != [3] * 6 or not r['opened']): bad[key, name] = (r['hits'], r['tiers'], dict(list(far.items())[:3]))
    ck('퍼펙트의 멈춤에도, 사이사이의 닷지에도 빛과 창은 제 틱이다', not bad, bad); w.errors()


# ===================================================================================================== 세기
def count():
    w = World3(light=True); full_ = {i: ('F', 1) for i in range(1, 7)}; bad = {}
    for key in LPS:
        for miss in [()] + [(i,) for i in range(1, 7)] + [(1, 2), (1, 6), (3, 4), (5, 6), (2, 5)]:
            r = lap(w, key, {i: v for i, v in full_.items() if i not in miss}); want = 6 - len(miss)
            if want - r['rok'] not in ((0, 1) if key == 'lap3' else (0,)) or r['opened'] != (want >= C['need']): bad[key, miss] = (r['rok'], r['opened'], r['tiers'])
            if not r['opened'] and (w.sc('#lap') != int(key[3]) or w.sc('#pat') != D3[key]['tid']): bad[key, miss, '다시'] = (w.sc('#lap'), w.sc('#pat'))
    # 셋째 바퀴의 여섯째 타는 바퀴의 끝과 같은 틱에 세어진다: 다시 도는 바퀴가 그 틱에 0 으로 돌려놓아 줄에는 하나 적게 남는다
    ck('하나를 놓쳐도 빈틈이 오고, 둘을 놓치면 쉬지 않고 같은 바퀴가 다시 돈다', not bad, dict(list(bad.items())[:5])); bad, seen = {}, {}
    for key in LPS:
        for k, lead in [('F', n) for n in range(1, 11)] + [('S', n) for n in range(1, 6)]:
            r = lap(w, key, {**full_, 3: (k, lead)}); e = r['j'][2]; good = e['parT'] in (2, 3) or bool(e['pdg']); seen.setdefault((e['parT'], bool(e['dodged']), bool(e['pdg'])), []).append(f'{k}{lead}')
            if r['rok'] != 5 + good: bad[key, k, lead] = (e['parT'], e['dodged'], e['pdg'], r['rok'], r['tiers'])
    ck('막은 것으로 치는 것은 2단계 · 퍼펙트 · 퍼펙트 닷지뿐이다', not bad and len(seen) >= 3, dict(list(bad.items())[:5])); note(f'셋째 타의 결과 (단계, 닷지, 퍼펙트 닷지): { {k: " ".join(v) for k, v in seen.items()} }'); r = lap(w, 'lap1', {i: ('S', 1) for i in range(1, 7)}); ck('여섯을 다 퍼펙트 닷지해도 바퀴가 된다', r['rok'] >= 5 and r['opened'], (r['rok'], [(e['dodged'], e['pdg']) for e in r['j']])); w.errors()


# ===================================================================================================== 빈틈
def open_():
    w = World3(light=True)
    for n, key in enumerate(LAP3, 1):
        fl = round(BOSS_HP * C['floor'][n - 1] / 100); w.enter(key); hp0 = w.B('mhpC'); strike(w, 3000); w.run(1); ck(f'{key}: 바퀴가 도는 동안에는 맞지 않는다', w.B('mhpC') == hp0, (hp0, w.B('mhpC'))); r = lap(w, key, {i: ('F', 1) for i in range(1, 7)}); w.until(lambda: w.sc('#opn') > 0 and w.sc('#btHold', 'cb') == 0 and w.vis and 'rlk_mb_inv' not in w.body.tags, 24, '빈틈에 맞을 수 있는 때가 오지 않는다'); sn = w.snap(); left = w.sc('#opn'); a = w.B('mhpC'); strike(w, 40); b = w.B('mhpC'); d1 = a - b
        w.back(sn, keep=True); strike(w, 99999); hp = w.B('mhpC'); ck(f'{key}의 빈틈: 아무리 세게 때려도 {C["floor"][n - 1]} %({fl})에서 멎는다', abs(hp - fl) <= 1, (hp, fl)); w.run(1)
        if n == 3: ck('셋째 빈틈에서 바닥에 닿으면 장면 h 다', w.sc('#ph') == PH['over'], w.sc('#ph')); w.back(sn, keep=True)
        k = 0
        while w.sc('#opn') > 0 and k < 90: w.face(); hold(w); w.tick(); k += 1
        ck(f'{key}의 빈틈은 맞을 수 있는 것만 {C["open"] - 6}틱이 넘고, 한 타 40 이 {d1} 이다(세 배)', k >= C['open'] - 6 and 105 <= d1 <= 160, (k, left, d1)); w.until(lambda: w.sc('#ph') == PH['over'] or w.sc('#pat') == D3.get(f'lap{n + 1}', {'tid': -1})['tid'], 90, f'{key} 의 다음이 오지 않는다'); ck(f'{key}의 다음: {"장면 h" if n == 3 else f"lap{n + 1}"}, 때리지 않아도 간다', (w.sc('#ph') == PH['over']) == (n == 3), (w.sc('#ph'), w.sc('#lap')))
    w.errors()


# ===================================================================================================== 두드리는 손 · 제 박만 누르는 손 · 홍련의 박까지 누르는 손
def drum():
    for lv in LVS:
        w = World3(lv=lv, light=True, pace=True); bad, said = {}, []
        for key in LPS:
            for step in (2, 3, 4, 5):
                best = 0
                for first in range(step):
                    r = lap(w, key, act=lambda pt: {'f': w.s.t % step == first}); best = max(best, r['rok'])
                    if r['opened'] or r['rok'] >= C['need']: bad[key, step, first] = (r['rok'], r['tiers'])
                said.append(f'{key}/{step}: {best}')
        ck(f'{LV[lv]}: 2 · 3 · 4 · 5틱마다 두드리는 F 는 어디서 시작해도 바퀴를 넘기지 못한다', not bad, dict(list(bad.items())[:6])); note(f'{LV[lv]}: 두드려서 막은 가장 많은 수 {" · ".join(said)}'); w.errors(LV[lv])


MOVES = {'서서': None, '뒤로': lambda w: w.walk(WALK * pace_of(w), keep=99), '앞으로': lambda w: w.walk(-WALK * pace_of(w), keep=0), '오른쪽': lambda w: w.strafe(WALK * pace_of(w)), '왼쪽': lambda w: w.strafe(-WALK * pace_of(w)), '달려서': lambda w: w.strafe(.28 * pace_of(w))}
def own(w, key, before=lambda pt: False):
    """제 여섯 타마다 한 틱 앞에 한 번 누르는 손. 빠른 난이도에서는 패턴이 한 틱에 두 걸음을 가기도 한다: 그때는 닿는 틱에 누른다. before(pt) = 그 앞(홍련의 박)에 더 누르는가"""
    left = list(D3[key]['hits'])
    def act(pt):
        if w.sc('#btHold', 'cb') == 1: return {}
        if left and pt >= left[0] - 1: left.pop(0); return {'f': True}
        return {'f': bool(before(pt))}
    return act


def hand():
    for lv in LVS:
        w = World3(lv=lv, light=True, pace=True); bad = {}
        for key in LPS:
            for name, f in MOVES.items():
                r = lap(w, key, act=own(w, key), move=f)
                if r['tiers'] != [3] * 6 or not r['opened'] or r['loss']: bad[key, name] = (r['hits'], r['tiers'])
        ck(f'{LV[lv]}: 제 여섯 타에만 누르는 손은 어디로 걷든 늘 퍼펙트다', not bad, dict(list(bad.items())[:6])); w.errors(LV[lv])


def tap():
    """홍련의 창이 닿는 틱에도 누른다(조금 이르거나 늦게): 그 F 는 막는 것이 없지만 벌이 없다"""
    for lv in LVS:
        w = World3(lv=lv, light=True, pace=True); bad = {}
        for key in LPS:
            hers = D3[key]['hers']
            for lead in (-1, 0, 1, 2, 3):
                done_ = set()
                def before(pt):
                    j = next((h for h in hers if pt >= h - lead and h not in done_ and pt <= h + 2), None)
                    if j: done_.add(j)
                    return j
                r = lap(w, key, act=own(w, key, before))
                if r['tiers'] != [3] * 6 or not r['opened'] or len(done_) != 6: bad[key, lead] = (r['tiers'], len(done_))
        ck(f'{LV[lv]}: 홍련의 여섯 박에도 함께 누르는 손(1틱 늦게 ~ 3틱 이르게)의 제 여섯 타는 그대로 퍼펙트다', not bad, dict(list(bad.items())[:6])); w.errors(LV[lv])


# ===================================================================================================== 가운데
def stay():
    w = World3(light=True); bad = {}; jump = {}
    for name, step in (('걷기', WALK), ('달리기', .28)):
        for a in range(0, 360, 45):
            w.clock(1); w.tick(); far, big, p = 0, 0, w.av.pos[:]
            for _ in range(60):
                u = way(a); w.put(w.av.pos[0] + u[0] * step, w.av.pos[2] + u[1] * step); w.face(); hold(w); w.tick(); far = max(far, out_(w)); big = max(big, math.dist(p[::2], w.av.pos[::2])); p = w.av.pos[:]
            if far > EDGE or big > .55: bad[name, a] = (round(far, 2), round(big, 2))
            jump[name] = max(jump.get(name, 0), round(far, 2))
    ck(f'어느 쪽으로 걷고 달려도 가운데에서 {EDGE}칸을 넘지 않고, 튕기지 않는다', not bad, dict(list(bad.items())[:5])); note(f'가장 멀리 나간 거리 {jump}'); long_ = {}
    def dodge(from_, key, clock=True):
        """가운데에서 from_ 칸(화면의 뒤쪽)에서 key 쪽으로 닷지 -> (끝난 자리의 가운데에서의 거리, 옮긴 거리)"""
        w.clock(1) if clock else w.ready(6.5, wait=2, n='low'); w.tick(); w.lock(True); m = mid(w) if clock else (*w.av.pos[::2], 0); w.face(); yaw = math.radians(w.pl.rot[0]); f = (-math.sin(yaw), math.cos(yaw)); w.put(m[0] - f[0] * from_, m[1] - f[1] * from_); p0 = w.av.pos[:]; far = 0
        w.tick(q=True, keys=key)
        for _ in range(16): w.tick(); far = max(far, math.dist(p0[::2], w.av.pos[::2]))
        return round(math.dist(m[:2], w.av.pos[::2]), 2), round(far, 2)
    free = {k: dodge(0, k, False)[1] for k in 'fblr'}; got = {(f, k): dodge(f, k) for f in (0, .9) for k in 'fblr'}
    ck('표식이 없으면 닷지는 네 쪽 모두 제 길이(1.6칸)대로다', all(abs(v - 1.6) < .1 for v in free.values()), free); ck('가운데에서 밖으로 한 닷지는 네 쪽 모두 1.1칸에서 끝난다', all(got[0, k][0] <= 1.2 for k in 'fblr'), got); ck('0.9칸에서 밖으로 한 닷지도 1.1칸에서 끝난다', all(got[.9, k][0] <= 1.2 for k in 'blr'), got); ck('0.9칸에서 안으로 한 닷지는 막히지 않고 가운데를 지나간다', got[.9, 'f'][1] >= 1.1, (got[.9, 'f'], free['f'])); note(f'닷지: 표식 없이 {free}, 가운데 · 0.9칸에서 {got}'); w.errors()


# ===================================================================================================== 끊기는 길
def reborn(w):
    """쓰러졌다가 되살아난다: 싸움이 접힌다(player/hook_respawn → mboss/cleanup)"""
    cut_die(w); w.run(20); w.P('dead', 0); w.fn('player/death/cleanup'); w.fn('player/on_respawn')


def ways():
    w = World3(light=True); w.s.cache['rlk:flow/on_death'] = []; bad = {}; at = {}
    for n in (1, 2, 3):
        w.clock(n); w.tick()
        for t in (4, D3[f'lap{n}']['hits'][2] + 2): w.until(lambda: w.sc('#pt') >= t, 160); at[f'lap{n} {t}'] = (n, w.snap())
    for n, make in ((1, lambda: lap(w, 'lap1', {i: ('F', 1) for i in range(1, 7)})), (3, w.last_open)): make(); w.until(lambda: w.sc('#btHold', 'cb') == 0 and w.sc('#opn') > 0, 12); at[f'빈틈 {n}'] = (n, w.snap())
    for name, do in (('죽음', cut_die), ('나감', cut_leave), ('/reload', cut_reload)):
        for tag, (n, sn) in at.items():
            w.back(sn); hp = w.B('mhpC'); w.lock(False); do(w)
            for _ in range(20 if name != '/reload' else 1): w.tick()
            left = [t for t in TICKING if w.tags(t)] if name != '/reload' else []
            if name == '나감': w.pl.tags.add('player')
            if name == '죽음': w.P('dead', 0); hold(w); w.fn('player/death/cleanup')          # 부활의 정리(mboss/cleanup)는 아래의 '부활' 이 본다
            key = f'lap{n}'
            try: w.until(lambda: w.sc('#pat') == D3[key]['tid'] and w.sc('#pt') == 1, 260, key)
            except AssertionError as e: bad[name, tag] = str(e)[-260:]; continue
            hers = w.sc('#alSt'); plan = perfect3(key); e0 = len(w.ev)
            while w.sc('#pat') == D3[key]['tid']: w.face(); hold(w); w.tick(**w.hand(plan, w.sc('#pt') + 1))
            j = [(e['pt'], e['parT']) for e in w.ev[e0:] if e['k'] == 'judge']
            if j != [(h, 3) for h in D3[key]['hits']] or not w.sc('#opn') or w.B('mhpC') != hp or hers != 10 or len(w.tags(MIDDLE)) != 1 or left: bad[name, tag] = (j, w.sc('#opn'), hp, w.B('mhpC'), hers, len(w.tags(MIDDLE)), left)
    ck(f'죽음 · 나감 · /reload 뒤에는 그 바퀴가 처음부터 오고(체력은 그대로) 다시 막아 낸다: {len(at)}곳', not bad, (len(bad), dict(list(bad.items())[:4]))); bad = {}
    for name, do in (('부활', reborn), ('abort', cut_abort), ('kill', cut_kill), ('uninstall', lambda w: w.fn('mboss/uninstall', C0)), ('장면 h 로', lambda w: w.go(84, lock=False)), ('2페이즈의 시험', lambda w: w.go(41, lock=False))):
        for tag, (n, sn) in at.items():
            w.back(sn); do(w); w.run(3); x = [t for t in TICKING if w.tags(t)]; d = w.s.storage.get('rlk:view', {}).get('ride', {}).get('d', 3.5)
            if x or name in ('부활', 'abort', 'uninstall') and (abs(d - 3.5) > .001 or w.tags(HER) or w.tags('rlk_hr_part')): bad[name, tag] = (x, d, len(w.tags(HER)))
    ck('싸움을 떠나는 길과 다른 시험으로 가는 길에는 고리도 빛도 가운데의 표식도 남지 않는다', not bad, (len(bad), dict(list(bad.items())[:5]))); w.errors()


for part in PARTS: globals()[{'open': 'open_'}.get(part, part)]()
done()
