"""test_cut3.py: 라이덴 3페이즈의 싸움과 갑주가 벗겨지는 장면이 끊기는 모든 길. 때마다 틱을 담아 두고, 담아 둔 틱마다 끊어 본다.

    python3 -B test_cut3.py <팩> [부분[:때,…] …]

death leave abort kill reload uninstall          그 길로 끊는다            skill   스킬에 맞는 모든 틱: 패턴은 휘청하며 끊기고, 봉인이 풀린 뒤의 한 번과 시계와 장면은 끊기지 않는다
scene[:f|j|h]   장면 f(다섯째 북 뒤) · j(35 %) · h(시계의 셋째 빈틈 뒤)를 끊는다(나감 · 사망 · 그만두기 · 죽이기 · /reload · 지우기)            next    3페이즈의 때마다 그만둔 다음의 홍련 · 그다음의 라이덴
때 = runs 패턴 · hides 감춰진 틱 · gate 소용돌이로 던진 칼 · throw 던진 칼 · rift 소용돌이 · round 등을 맞대고 · star 다섯 줄의 별 · catch 칼 잡는 손과 붙잡힌 칼 · open 빈틈 · seal 봉인이 풀린 뒤의 한 번과 그 빈틈 · ring 시계가 서는 동안 · lap 바퀴 · rest 시계의 빈틈 · ready 3페이즈의 처음

끊은 다음 틱: 보이고(몸이 남는 길이면), 박자가 멎어 있지 않고, 판정 · 칼 · 검기 · 팔 · 줄 · 허물 · 예약이 없다. 때마다 두 틱은 더 돌려 본다: 싸움이 남는 길이면 체력과 지나온 바퀴가 그대로이고 홍련이 곁에 있고 음악이 돌아오고 다시 제대로 친다,
끝나는 길이면 다음 싸움이 처음 값으로 시작한다."""
from lib3 import *  # noqa: F401,F403

WHEN = ('runs', 'hides', 'gate', 'throw', 'rift', 'round', 'star', 'catch', 'open', 'seal', 'ring', 'lap', 'rest', 'ready'); WAYS = dict(death='사망', leave='나감', abort='abort', kill='kill', reload='/reload'); ENDS = ('사망', 'abort', 'kill'); DO = {**STAY, **GONE}
LATE = ('ring', 'lap', 'rest')          # 시계의 때: 체력은 빈틈에서만 줄고, 끊기면 그 바퀴를 처음부터 다시 돈다
PARTS, ONLY = parts((*WAYS, 'uninstall', 'skill', 'scene', 'next'))
SPAN = {s: int(re.search(r'#stT st matches (\d+)\.\. run return run function rlk:story/\w/fin', (FN / f'story/{s}/tick.mcfunction').read_text(encoding='utf-8'))[1]) for s in 'fjh'}          # 장면의 길이(틱)
def whens(all_=WHEN): return [k for k in all_ if ONLY is None or k in ONLY]


ALLT = lambda r: True          # noqa: E731
def taken(out, r, w, pick, step):
    """고를 틱(pick)만, 그 가운데 step 틱마다(멈춘 틱은 하나 건너) 담는다: 나머지는 줄만 적는다. 모두 담으면 메모리가 모자란다"""
    if pick(r): i = len(out); out.append((r, w.snap() if i % step == 0 or r['hold'] and i % 2 else None))


def film(w, key, plan=None, dist=None, move=None, at=None, more=0, pick=ALLT, step=1, **have):
    """패턴 하나를 돌리며 틱마다 담는다 -> [(그 틱의 상태, 담은 것)]. 앞의 순간이동부터, 뒤의 빈틈까지, 그리고 more 틱 더"""
    w.ready(D3[key]['at'] if dist is None else dist, wait=2, n=home(key)); w.set(**have); w.test(D3[key]['tid']); out, seen, plan, at, n = [], False, dict(plan or {}), dict(at or {}), 0; tids = (D3[key]['tid'], D3['caught']['tid'])
    for _ in range(320):
        pt = w.sc('#pt') + 1 if w.sc('#pat') == tids[0] else -1; kw = w.hand(plan, pt)
        if pt in at: at.pop(pt)(w)
        (move or World3.face)(w); w.P('curHealth', HPMAX); r = w.tick(**kw); w.lock(True); seen = seen or r['pat'] in tids
        if seen or r['bk']: taken(out, r, w, pick, step)
        if seen and r['pat'] not in tids and r['opn'] == 0 and r['bk'] == 0:
            n += 1
            if n > more: break
    return out


def run_on(w, n, f, plan=None, pick=ALLT, step=1):
    """지금부터 f(줄)이 참인 동안(n 틱까지) 틱마다 담는다"""
    out, plan = [], dict(plan or {})
    for _ in range(n):
        kw = w.hand(plan, w.sc('#pt') + 1 if w.sc('#pat') else -1); w.face(); w.P('curHealth', HPMAX); r = w.tick(**kw)
        if not f(r): break
        taken(out, r, w, pick, step)
    return out


def toward(w): w.walk(-.28, keep=2.4) if w.sc('#opn') and w.rows[-1]['d'] > 2.6 else w.face()


def frames(w, when):
    """[(이름, 그 틱의 상태, 담은 것)]: 한 때의 것만 담는다(모두를 한꺼번에 담으면 메모리가 모자란다)"""
    out = {k: [] for k in WHEN}; tag = lambda key, r: f'{key} {r["pt"] if r["pat"] else "앞 " + str(r["bk"]) if r["bk"] else "뒤"}{" 멈춤" if r["hold"] else ""}'; add = lambda k, key, fr: out[k].extend((tag(key, r), r, sn) for i, (r, sn) in enumerate(fr) if sn is not None)          # noqa: E731
    want = {when}; here = lambda r: r['pat'] and not r['gone']          # noqa: E731
    if 'runs' in want: [add('runs', k, film(w, k, pick=here, step=11)) for k in ('pass', 'pass7', 'empty', 'hide_a', 'hide2_c')]
    if 'hides' in want:
        add('hides', 'pass', film(w, 'pass', dist=12.0, pick=lambda r: r['bk'] or r['gone'], step=1))
        for k in ('throw', 'star', 'gate_a'): add('hides', k, film(w, k, pick=lambda r: r['bk'] or r['gone'], step=2))
    for k in ('throw', 'rift', 'round', 'star'):
        if k in want: add(k, k, film(w, k, pick=here, step=5))
    if 'gate' in want: add('gate', 'gate_a', film(w, 'gate_a', pick=here, step=5)); w.ready(7.0, wait=2, n='low'); w.begin('gate_b'); add('gate', 'gate_b 홍련과', run_on(w, 90, lambda r: r['pat'] == D3['gate_b']['tid'], step=7))
    if 'catch' in want: add('catch', 'catch', film(w, 'catch', pick=here, step=9)); add('catch', 'caught', film(w, 'catch', at={16: lambda w: strike(w, 40, basic=1)}, pick=lambda r: r['pat'] == D3['caught']['tid'], step=5))
    if 'open' in want: [add('open', k, film(w, k, perfect3(k), move=toward, pick=lambda r: r['opn'] and not r['pat'] or r['hold'], step=8)) for k in ('pass', 'rift', 'round', 'star')]
    if 'seal' in want: w.seal(); add('seal', 'seal', run_on(w, 60, lambda r: r['pat'] == D3['seal']['tid'], step=4)); w.seal(); add('seal', 'seal 빈틈', run_on(w, 130, lambda r: r['pat'] or r['opn'] or r['hold'], perfect3('seal'), pick=lambda r: r['opn'], step=13))
    if 'ring' in want: w.ready(wait=2, n='low'); w.lock(False); strike(w, 99999); w.until(lambda: w.sc('#ph') == PH['clock'], 300, '시계가 서지 않는다'); add('ring', 'ring', run_on(w, 90, lambda r: r['pat'] == 0, step=5))
    if 'lap' in want:
        for n in (1, 2, 3): w.clock(n); add('lap', f'lap{n}', run_on(w, 160, lambda r: r['pat'] == D3[f'lap{n}']['tid'], perfect3(f'lap{n}') if n != 2 else None, step=23))
    if 'rest' in want:
        w.clock(1); add('rest', 'lap1 빈틈', run_on(w, 330, lambda r: r['pat'] != D3['lap2']['tid'], perfect3('lap1'), pick=lambda r: not r['pat'], step=9)); w.last_open(); add('rest', 'lap3 빈틈', run_on(w, 60, lambda r: r['ph'] == PH['clock'] and r['opn'], step=9))
    if 'ready' in want: w.ready(wait=2); w.go(81); w.until(lambda: w.sc('#ph') == PH['p3'], 260, '3페이즈에 들어가지 않는다'); add('ready', 'ready', run_on(w, 36, lambda r: r['pat'] == 0, step=6))
    return out[when]


def go(w, name):
    """끊고 한 틱(멈춰 있으면 풀릴 때까지). 나감은 플레이어의 줄이 빠진 rlk:tick 이다: 박자의 시계와 mboss/main 과 이야기"""
    DO[name](w)
    if name == '나감':
        n = 0
        while n < 3:
            w.s.t += 1; [w.s.cmd(split(l), C0) for l in full.TICK if any(x in l for x in ('function rlk:player/def/beat/clock', 'function rlk:mboss/main', 'function rlk:story/tick'))]; n += w.sc('#btHold', 'cb') != 1
        return
    w.tick()
    for _ in range(12):
        if w.sc('#btHold', 'cb') == 0 and (w.body is not None or w.sc('#mbOn', 'mb') == 0): break          # 멈춘 동안에는 mboss/main 이 돌지 않는다: 몸을 없앤 싸움은 풀린 틱에 거둬진다
        w.tick()
    if name == '사망': w.tick()          # 사망의 알림은 한 틱 늦게 모듈에 닿는다


def away(w, n=60):
    """나간 채로 n 틱: 효과의 시계도 돈다 -> 그때까지 남은 카드와 나는 것"""
    for _ in range(n): w.s.t += 1; [w.s.cmd(split(l), C0) for l in full.TICK if any(x in l for x in ('function rlk:player/def/beat/clock', 'function rlk:mboss/main', 'function rlk:story/tick'))]; w.s.run_sched()
    return sorted({t for e in loose(w, (*World3.SOFT, *FLYING)) for t in e.tags if t.startswith('rlk_rd_')})


def back_in(w, name):
    """끊긴 뒤 이어지게 한다(나간 사람이 돌아온다 · 되살아난다)"""
    if name == '나감': w.pl.tags.add('player')
    if name == '사망': w.run(20); w.P('dead', 0); w.P('curHealth', HPMAX); w.fn('player/death/cleanup'); w.fn('player/on_respawn')


def ours(w): return sorted({t for e in w.s.ents if e.alive for t in e.tags if t.startswith(('rlk_rd_', 'rlk_mb_b', 'rlk_st_', 'rlk_hr_')) or t in ('rlk_mb_hz', 'rlk_mb_inv', 'rlk_mb_camh')})
FLAGS = ('#mbId', '#mbSt', '#mbOn', '#mbLive', '#mbTest', '#mbFloor', '#mbFloorHit', '#mbNpOwn', '#mbBalOff', '#mbBarOff', '#mbCine', '#mbNoLeash', '#mbPause', '#mbCam', '#mbQk', '#mbMusPh')          # 싸움과 싸움 사이에 넘어가면 안 되는 틀의 스위치
def scores(w): return {k: v for k, v in w.s.scores.items() if isinstance(k[0], str) and v and (k[1] == 'rdm' or k[1] == 'mb' and k[0] in FLAGS)}          # 새 싸움의 첫 틱의 점수


def first_fight(w, limit=80):
    """지금 이 세계에서 라이덴의 싸움을 새로 시작한다 -> (싸움의 첫 틱의 점수, 몸의 태그, 막대)"""
    w.P('dead', 0); w.P('curHealth', HPMAX); w.pl.tags.add('player'); w.put(MID[0], MID[1] + 22); w.start(); w.to_fight(limit); w.lock(False); r = w.rows[-1]
    return scores(w), sorted(w.body.tags), (r['mhp'], r['bal'], r['bmax'], r['ph'], r['vis'], r['wt'])


def fresh():
    """2 · 3페이즈를 겪지 않은 세계의 첫 싸움, 씨앗 셋: 늘 같은 점수만 견준다(고른 것과 시각은 씨앗마다 다르다)"""
    a = [first_fight(w) for w in (World3(seed=s, ready=False) for s in (3, 11, 29)) if [w.fn('mboss/cleanup', C0), w.run(3)]]; same = {k: v for k, v in a[0][0].items() if all(x[0].get(k) == v for x in a[1:])}; return same, {k for x in a for k in x[0]} - set(same), a[0][1], a[0][2]


BASE = None
def next_ok(w):
    """다음 싸움이 처음 값으로 시작하는가 -> 어긋난 것들"""
    global BASE
    if BASE is None: BASE = fresh()
    same, vary, tags, bar = BASE; sc, tg, br = first_fight(w); diff = {f'{k[0]} {k[1]}': (same.get(k), sc.get(k)) for k in set(same) | set(sc) if k not in vary and same.get(k) != sc.get(k)}; out = []
    if diff: out.append(('점수', dict(list(diff.items())[:6])))
    if tg != tags: out.append(('몸의 태그', sorted(set(tg) ^ set(tags))))
    if br != bar: out.append(('체력 · 균형 · 페이즈', br, bar))
    n = parts_of(w); out += [('부품', n)] if not len(API.PARTS) <= n <= len(API.PARTS) + 2 else []; return out


def up(w):
    """검기는 넘어뜨린다. 누워 있는 다섯 초 동안은 F 가 듣지 않으므로 일으킨다"""
    if w.sc('#kd', 'sk'): w.fn('player/kd/up')


def works(w, when, r0):
    """다시 싸우는가: 때마다 이어져야 하는 것. r0 = 끊기기 앞의 줄"""
    late = when in LATE; out = []; want = (PH['clock'],) if late else (PH['p3'],)
    for _ in range(330):
        if w.sc('#ph') in want and (w.sc('#pat') if late else w.idle()) and w.sc('#bk') == 0: break
        w.face(); w.P('curHealth', HPMAX); w.lock(not late); w.tick()
    up(w)
    r = w.rows[-1]
    if r['ph'] not in want or not r['vis'] or r['inv'] and not late: return [('다시 싸우지 않는다', {v: r[v] for v in ('ph', 'pat', 'opn', 'bk', 'vis', 'inv')})]
    if r0 and r0['sld'] and w.sc('#alSt') == 0: out.append('홍련이 없다')
    if late:
        n = max(r0['lap'], 1); key = f'lap{n}'
        if r['lap'] != n or r['mhp'] != r0['mhp']: out.append(('바퀴 · 체력', r['lap'], r['mhp'], '앞', r0['lap'], r0['mhp']))
        w.until(lambda: w.sc('#pat') == D3[key]['tid'] and w.sc('#pt') <= 1, 200, f'{key} 가 처음부터 오지 않는다'); up(w); e0 = len(w.ev); plan = perfect3(key)
        while w.sc('#pat') == D3[key]['tid']: w.face(); w.P('curHealth', HPMAX); w.tick(**w.hand(plan, w.sc('#pt') + 1))
        j = [(e['pt'], e['parT']) for e in w.ev[e0:] if e['k'] == 'judge']; return out + ([(key, j, w.sc('#opn'))] if j != [(h, 3) for h in D3[key]['hits']] or not w.sc('#opn') else [])
    if when != 'ready' and r['mhp'] != r0['mhp']: out.append(('체력', r['mhp'], r0['mhp']))
    if r['bmax'] != PIPS3: out.append(('균형의 칸', r['bmax']))
    w.heal(); w.place(2.6); e0 = len(w.ev); w.test(D3['pass']['tid']); plan = perfect3('pass')
    for _ in w.span(80): w.face(); w.tick(**w.hand(plan, w.sc('#pt') + 1 if w.sc('#pat') == D3['pass']['tid'] else -1))
    j = [(e['pt'], e['parT']) for e in w.ev[e0:] if e['k'] == 'judge']; o = any(e['n'] == 'p3_pass_open' for e in w.ev[e0:] if e['k'] == 'play')
    return out + ([('다섯 손', j, o)] if j != [(h, 3) for h in D3['pass']['hits']] or not o else [])


GOING = {'rlk_rd_gh', 'rlk_rd_ghn', 'rlk_rd_bk', 'rlk:boss/raiden/ghost/tick'}          # 순간이동 하나가 도는 동안의 것
def way_part(part):
    name = WAYS[part]; w = World3(); w.s.cache['rlk:flow/on_death'] = []; w.s.cache['rlk:flow/door/won'] = []
    for when in whens():
        fs = None; bad, late = {}, {}; fs = frames(w, when); mid = {len(fs) // 3, (len(fs) * 4) // 5}; end = name in ENDS
        for i, (tag, r, sn) in enumerate(fs):
            w.back(sn); go(w, name); q = quiet3(w) + ['몸이 없다'] * (w.body is None and not end)
            if when in LATE and KEY3.get(w.sc('#pat')) in LAP3: q = [x for x in q if '멎은 채' not in x]          # 그 바퀴가 벌써 다시 돌고 있다
            if when in LATE and w.sc('#gone') == 0: q = [x for x in q if not x.startswith('#gone 0 #bk')]          # 시계를 다시 세우러 떠나는 길이다
            if when in LATE and name == '/reload': q = [x for x in q if not (x.startswith(('남은 것', '예약')) and set(re.findall(r'rlk_\w+|rlk:[\w/]+', x)) <= GOING)]          # 이 틱에 떠났다: 그 허물이다
            if w.body is not None and w.sc('#pat') and name != '나감' and when not in LATE: q.append(f'#pat {w.sc("#pat")}')
            if q: bad[tag] = q
            if i not in mid: continue
            e1 = len(w.ev); back_in(w, name); c = []
            for _ in range({'kill': 110, '사망': 40, 'abort': 45}.get(name, 6)):
                if w.body is not None: w.face(); w.lock(True)
                w.tick()
            if end:
                j = [e['pt'] for e in w.ev[e1:] if e['k'] == 'judge']; c += [f'끊긴 뒤에 타격 {j[:4]}'] * bool(j)
                if w.body is not None or w.sc('#mbOn', 'mb') or ours(w): c.append(('싸움이 끝나지 않았다', w.sc('#mbOn', 'mb'), w.sc('#ph'), ours(w)[:5]))
                else: c += [('음악이 남았다', w.sc('#mbMusPh', 'mb'))] * bool(w.sc('#mbMusPh', 'mb')) + [('바람 소리가 남았다',)] * w.gale + [x for x in quiet3(w) if x.startswith('카메라')]; c += next_ok(w)
            else:
                try: c += works(w, when, r)
                except AssertionError as e: c.append(str(e)[:200])
                m, on = w.sc('#mbMusPh', 'mb'), w.body is not None and w.sc('#ph') in (PH['p3'], PH['clock']); c += [('음악', m, w.sc('#ph'))] * (on and not m); x = quiet3(w); c += x if x and not w.sc('#pat') and not w.sc('#opn') else []
            if c: late[tag] = c
        ck(f'{name} · {when}: {len(fs)}틱마다 끊어도 다음 틱에 보이고 · 멎어 있지 않고 · 남은 것이 없다', fs and not bad, f'{len(bad)}곳: {dict(list(bad.items())[:5])}'); ck(f'{name} · {when}: ' + ('싸움이 끝나고 다음 싸움이 처음 값으로 시작한다' if end else '그대로 다시 싸운다, 체력도 바퀴도 홍련도 음악도 그대로다'), fs and not late, dict(list(late.items())[:3]))
    w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 지우기
def uninstall():
    w = World3(); bad = {}; n = 0
    for when in whens():
        for tag, r, sn in frames(w, when)[::2]:
            w.back(sn); n += 1; w.fn('mboss/uninstall', C0); s = w.s; o = {x for _, x in s.scores if x.startswith('rd') and x != 'rd'}; st = [k for k in s.storage if k.startswith('rlk:rd') and s.storage[k]]
            if o or ours(w) or st or w.scheds() or w.state()['wt'] or w.gale: bad[when, tag] = (sorted(o), ours(w)[:4], st, w.scheds(), w.state()['wt'], w.gale)
    ck(f'uninstall: {n}번 언제 지워도 점수판 · 태그 · 저장소 · 예약이 남지 않는다', n and not bad, (len(bad), dict(list(bad.items())[:4]))); w.errors()


# ===================================================================================================== 장면
def scene():
    """나갔다 돌아오거나 /reload 하면 장면은 처음부터 다시 돈다. 그 밖의 길은 장면도 싸움도 거둔다"""
    for s, enter in (('f', World3.out), ('j', lambda w: w.scene_j(None)), ('h', World3.end)):
        if ONLY is not None and s not in ONLY: continue
        ln = SPAN[s]; ticks = (2, 60, *(ln * k // 11 for k in range(1, 11)), ln - 2)
        w = World3(); w.s.cache['rlk:flow/on_death'] = []; w.s.cache['rlk:flow/door/won'] = []; enter(w); sn = {}
        for _ in range(2400):
            t = w.sc('#stT', 'st')
            if w.sc('#stOn', 'st') and t in ticks and t not in sn: sn[t] = w.snap()
            if len(sn) == len(ticks) or w.body is None: break
            w.tick()
        ck(f'장면 {s}: 끊어 볼 틱을 담았다', set(sn) == set(ticks), sorted(sn))
        for name in ENDS:
            bad = {}
            for i, t in enumerate(sorted(sn)):
                w.back(sn[t]); DO[name](w); w.run(3); back_in(w, name); w.run(110 if name == 'kill' else 40)
                if w.body is not None or w.sc('#stOn', 'st') or w.sc('#mbCam', 'mb') == 1 or ours(w): bad[t] = ('끝나지 않았다', w.body is not None, '#stOn', w.sc('#stOn', 'st'), ours(w)[:5])
                elif i % 4 == 2: q = next_ok(w); bad.update({t: q} if q else {})
            ck(f'장면 {s} · {name}: {len(sn)}틱마다 끊으면 장면도 싸움도 끝나고 카메라가 풀리고 다음 싸움이 처음 값으로 시작한다', sn and not bad, (len(bad), dict(list(bad.items())[:3])))
        for name in ('나감', '/reload'):
            bad = {}
            for t in sorted(sn)[1::3]:
                w.back(sn[t]); go(w, name); back_in(w, name)
                for _ in range(2600):
                    if w.body is None or w.sc('#ph') == PH['p3'] and w.sc('#stOn', 'st') == 0: break
                    w.tick(keys='s' if w.sc('#stT', 'st') > 3 else '')
                else: bad[t] = ('이어지지 않는다', w.sc('#ph'), w.sc('#stOn', 'st'), w.sc('#stT', 'st')); continue
                if s != 'h': q = works(w, 'ready', None)
                else: w.run(3); q = ours(w)[:5] + w.scheds()[:3] + next_ok(w)
                if q: bad[t] = q
            ck(f'장면 {s} · {name}: 끊겨도 처음부터 다시 돌아 {"싸움이 끝난다" if s == "h" else "다섯 손의 싸움으로 이어진다"}', sn and not bad, bad)
        bad = {}
        for t in sorted(sn): w.back(sn[t]); w.fn('mboss/uninstall', C0); w.fn('story/stop'); o = {x for _, x in w.s.scores if x.startswith('rd') and x != 'rd'}; bad.update({t: (sorted(o), ours(w)[:5], w.scheds())} if o or ours(w) or w.scheds() else {})
        ck(f'장면 {s} · 지우기: 남는 것이 없다', sn and not bad, (len(bad), dict(list(bad.items())[:3]))); w.errors(f'장면 {s}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 스킬
def skill():
    w = World3(); w.s.cache['rlk:flow/door/won'] = []; firm = lambda key, r: key in SPECIAL          # noqa: E731   끊기지 않는 것: 봉인이 풀린 뒤의 한 번 · 시계
    for key in [k for k in K3 if k != 'caught' and (ONLY is None or k in ONLY)]:
        if key in SPECIAL: w.enter(key); fr = run_on(w, 140, lambda r: r['pat'] == D3[key]['tid'], step=3 if key == 'seal' else 12)
        else: fr = film(w, key, pick=lambda r: r['pat'], step=3)
        fr = [x for x in fr if x[1] is not None]; bad, seen = {}, Counter()
        for r, sn in fr:
            for sid, down in ((1, 0), (2, 1)):
                w.back(sn); e0 = len(w.ev); skill_hit(w, sid, down=down); w.tick(); w.tick(); z = w.rows[-1]; reel = [e['n'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'] in ('p3_stagger', 'p3_kd_fly', 'p3_flinch', 'p3_catch_open')]; q = []; hid = r['gone'] or r['inv']; seen['감춰짐' if hid else '보임'] += 1
                if hid or firm(key, r):
                    if reel or z['mhp'] != r['mhp'] and (hid or key in LAP3): q.append(('감춰졌거나 끊기지 않는 때인데 흔들렸다', z['mhp'], reel))
                    if z['pat'] != r['pat'] and r['pt'] + 3 < D3[key]['ln']: q.append(('패턴이 끊겼다', z['pat']))
                elif not reel or z['pat'] or quiet3(w): q.append(('끊기지 않는다', z['pat'], reel, quiet3(w)))
                if q: bad[r['pt'], sid] = q
        ck(f'{key}: {len(fr)}틱마다 스킬을 맞혀도 {"끊기지 않는다" if key in SPECIAL else "그 틱에 끊기고 남는 것이 없다(감춰진 동안에는 닿지 않는다)"}', fr and not bad, (len(bad), dict(list(bad.items())[:4]), dict(seen)))
    w.errors()


# ===================================================================================================== 다음 싸움
def next_():
    hr = REG['arenas'][next(b['arena'] for b in REG['boss'] if b['id'] == 'scarlet')]          # 홍련은 제 경기장에 선다
    def hers(w, n=30):
        """홍련이 선 뒤 싸움으로 넘기고 n 틱: 그녀의 점수 · 몸 · 태그의 수"""
        s = w.s; w.start('scarlet')
        for _ in range(900):
            if (H.hr(s, '#ph') or 0) == 0 and (s.sc('#sq', 'hr') or 0) >= 1 and w.sc('#mbSt', 'mb') == 0: break
            H.world_sc(s)
        H.call_sc(s, 'core/intro/done'); H.hold(s, True); w.place(2.4, hr['cx'] + .5, hr['cz'] + .5)
        for _ in range(n): full.tick(s)
        b = w.body; skip = {'#clk', '#rec', '#ai_mv', '#ai_t', '#ai_sd'}; sc = {k[0]: v for k, v in s.scores.items() if k[1] == 'hr' and isinstance(k[0], str) and v is not None and k[0] not in skip}
        return dict(hr=sc, mb={k: w.sc(k, 'mb') for k in FLAGS}, bar={k: w.sc(k, 'bu') for k in ('#buSub', '#buSubMax', '#buSubCol')}, brow='bal' in s.storage and s.storage['rlk:bal'].get('brow') if 'rlk:bal' in s.storage else None, b20=bool(s.storage.get('rlk:bal', {}).get('b20')), bal=(w.B('bal'), w.B('balMax')), body=sorted(b.tags), parts=sorted(t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_hr_') and not t.startswith('rlk_hr_fx')), rd=[t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_')])
    w = World3(boss='scarlet', ready=False); w.fn('mboss/cleanup', C0); w.run(5); base = hers(w)          # 라이덴이 나온 적 없는 세계의 홍련
    for name, make in (('다섯 손의 한가운데', lambda w: (w.ready(wait=2), w.begin('pass'), w.run(30))), ('소용돌이의 손', lambda w: (w.ready(6.5, wait=2), w.begin('rift'), w.run(25))), ('홍련과 등을 맞대고', lambda w: (w.ready(6.5, wait=2, n='low'), w.begin('round'), w.run(40))), ('시계의 한가운데', lambda w: (w.clock(2), w.run(60))), ('장면 f 의 한가운데', lambda w: (w.out(), w.run(600))), ('장면 j 의 한가운데', lambda w: (w.scene_j(None), w.run(300))), ('장면 h 의 한가운데', lambda w: (w.end(), w.run(700)))):
        w = World3(); make(w); w.fn('boss/test/abort'); w.run(60); got = hers(w); diff = {k: ({x: (base[k].get(x), got[k].get(x)) for x in set(base[k]) | set(got[k]) if base[k].get(x) != got[k].get(x)} if isinstance(base[k], dict) else (base[k], got[k])) for k in base if base[k] != got[k]}
        ck(f'{name}에서 그만둔 다음의 홍련전은 처음부터 홍련만 있던 세계와 같은 값으로 시작한다', not diff, str(diff)[:600]); s = w.s; H.heal(s); H.start_pattern(s, 1); n0 = len(w.ev); w.run(60); j = [e for e in w.ev[n0:] if e['k'] == 'judge']; ck(f'{name}: 홍련의 첫 패턴(a1)이 돈다', len(j) >= 1, j)
        w.fn('boss/test/abort'); w.run(40); q = next_ok(w); ck(f'{name}: 그다음의 라이덴도 처음 값으로 시작한다', not q, q); w.errors(name)


for part in PARTS: way_part(part) if part in WAYS else {'next': next_}.get(part, globals().get(part))()
done()
