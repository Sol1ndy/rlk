"""test_cut2.py: 라이덴 2페이즈의 싸움이 끊기는 모든 길. 때마다 틱을 담아 두고, 담아 둔 틱마다 끊어 본다.

    python3 -B test_cut2.py <팩> [부분[:때,…] …]

death leave abort kill reload uninstall          그 길로 끊는다            skill   스킬에 맞는 모든 틱: 마디는 이어지고 다른 패턴은 휘청하며 끊긴다
scene   60 % 의 장면 c 를 끊는다(나감 · 사망 · 그만두기 · 죽이기 · /reload · 지우기)            next    2페이즈 다음의 홍련 · 그다음의 라이덴
hp      2페이즈가 시작될 때 플레이어의 체력이 가득 찬다: 들어가는 길마다, 난이도마다
때 = drums 북의 마디 다섯 · fill 사이의 패턴 · blink 갑주째 감춰진 틱 · open 빈틈 · burst 터진 뒤 · out 다섯째 북이 터진 뒤

끊은 다음 틱: 보이고(몸이 남는 길이면), 퍼펙트 패링의 멈춤이 켜져 있고, 판정 · 창 · 고리 · 허물 · 예약이 없다. 때마다 두 틱은 더 돌려 본다: 싸움이 남는 길이면 찢은 북이 그대로이고 음악이 돌아오고 다시 제대로 친다, 끝나는 길이면 다음 싸움이 처음 값으로 시작한다."""
from collections import Counter
from lib2 import *  # noqa: F401,F403

WHEN = ('drums', 'fill', 'blink', 'open', 'burst', 'out'); WAYS = dict(death='사망', leave='나감', abort='abort', kill='kill', reload='/reload'); ENDS = ('사망', 'abort', 'kill'); DO = {**STAY, **GONE}
PARTS, ONLY = parts((*WAYS, 'uninstall', 'skill', 'scene', 'next', 'hp'))
def whens(all_=WHEN): return [k for k in all_ if ONLY is None or k in ONLY]


def film(w, key, plan=None, shots=None, rings=None, dist=DIST, more=0, **have):
    """패턴 하나를 돌리며 틱마다 담는다 -> [(그 틱의 상태, 담은 것)]. 앞의 순간이동부터, 뒤의 빈틈 · 휘청까지, 그리고 more 틱 더"""
    w.ready(dist, wait=2, n=nth(key)); w.set(**have); w.choose(key); out, seen, plan, n = [], False, dict(plan or {}), 0; tid = D2[key]['tid']
    for _ in range(320):
        a = due(plan, w.sc('#pt') + 1 if w.sc('#pat') == tid else -1)
        for src, k in (('proj', shots), ('ring', rings)): a = k if k and a is None and w.coming(src) else a
        w.face(); w.P('curHealth', HPMAX); r = w.tick(f=a == 'F', q=a == 'S'); w.lock(True); seen = seen or r['pat'] == tid
        if seen or r['bk']: out.append((r, w.snap()))
        if seen and r['pat'] == 0 and r['opn'] == 0 and r['bk'] == 0:
            n += 1
            if n > more: break
    return out


def frames(w):
    """{때: [(이름, 그 틱의 상태, 담은 것)]}"""
    out = {k: [] for k in WHEN}; tag = lambda key, r: f'{key} {r["pt"] if r["pat"] else "앞 " + str(r["bk"]) if r["bk"] else "뒤"}{" 멈춤" if r["hold"] else ""}'; add = lambda k, key, fr, step: out[k].extend((tag(key, r), r, sn) for i, (r, sn) in enumerate(fr) if i % step == 0 or r['hold'])          # noqa: E731
    want = set(whens())
    if 'drums' in want: [add('drums', k, [x for x in film(w, k) if x[0]['pat']], 9) for k in DRUM]
    if 'fill' in want: [add('fill', k, [x for x in film(w, k) if x[0]['pat'] and not x[0]['gone']], 6) for k in FILL]
    if 'blink' in want:
        for k, d in (('blinks', DIST), ('spears', DIST), ('cuts', 12.0), ('drum3', 12.0)): add('blink', k, [x for x in film(w, k, dist=d) if x[0]['bk'] or x[0]['gone']], 1)
    if 'open' in want:
        for k in ('cuts', 'blinks', 'spears'): add('open', k, [x for x in film(w, k, perfect2(k), shots='F') if x[0]['opn'] and not x[0]['pat'] or x[0]['hold']], 7)
    for when, ks, st in (('burst', ('drum1', 'drum4'), 4), ('out', ('drum5',), 5)):
        if when in want:
            for k in ks: fr = film(w, k, perfect2(k), more=12 if when == 'burst' else 0); last = D2[k]['hits'][-1]; add(when, k, [x for x in fr if not x[0]['pat'] or x[0]['pt'] >= last], st)
    return out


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
        if w.sc('#btHold', 'cb') == 0 or w.body is None: break
        w.tick()
    if name == '사망': w.tick()          # 사망의 알림은 한 틱 늦게 모듈에 닿는다


def back_in(w, name):
    """끊긴 뒤 이어지게 한다(나간 사람이 돌아온다 · 되살아난다)"""
    if name == '나감': w.pl.tags.add('player')
    if name == '사망': w.run(20); w.P('dead', 0); w.P('curHealth', HPMAX); w.fn('player/death/cleanup'); w.fn('player/on_respawn')


def ours(w): return sorted({t for e in w.s.ents if e.alive for t in e.tags if t.startswith(('rlk_rd_', 'rlk_mb_b', 'rlk_st_')) or t in ('rlk_mb_hz', 'rlk_mb_inv', 'rlk_mb_camh')})
FLAGS = ('#mbId', '#mbSt', '#mbOn', '#mbLive', '#mbTest', '#mbFloor', '#mbFloorHit', '#mbNpOwn', '#mbBalOff', '#mbBarOff', '#mbCine', '#mbNoLeash', '#mbPause', '#mbCam', '#mbQk', '#mbMusPh')          # 싸움과 싸움 사이에 넘어가면 안 되는 틀의 스위치
def scores(w):
    """새 싸움의 첫 틱의 점수: 라이덴의 것 모두와 틀의 스위치"""
    return {k: v for k, v in w.s.scores.items() if isinstance(k[0], str) and v and (k[1] == 'rdm' or k[1] == 'mb' and k[0] in FLAGS)}


def first_fight(w, limit=80):
    """지금 이 세계에서 라이덴의 싸움을 새로 시작한다 -> (싸움의 첫 틱의 점수, 몸의 태그, 막대)"""
    w.P('dead', 0); w.P('curHealth', HPMAX); w.pl.tags.add('player'); w.put(MID[0], MID[1] + 22); w.start(); w.to_fight(limit); w.lock(False); r = w.rows[-1]
    return scores(w), sorted(w.body.tags), (r['mhp'], r['bal'], r['ph'], r['vis'], r['on'])


def fresh():
    """2페이즈를 겪지 않은 세계의 첫 싸움, 씨앗 셋: 늘 같은 점수만 견준다(고른 것과 시각은 씨앗마다 다르다)"""
    a = [first_fight(w) for w in (World2(seed=s, ready=False) for s in (3, 11, 29)) if [w.fn('mboss/cleanup', C0), w.run(3)]]; same = {k: v for k, v in a[0][0].items() if all(x[0].get(k) == v for x in a[1:])}; vary = {k for x in a for k in x[0]} - set(same); return same, vary, a[0][1], a[0][2]


BASE = None
def next_ok(w):
    """다음 싸움이 처음 값으로 시작하는가 -> 어긋난 것들"""
    global BASE
    if BASE is None: BASE = fresh()
    same, vary, tags, bar = BASE; sc, tg, br = first_fight(w); diff = {f'{k[0]} {k[1]}': (same.get(k), sc.get(k)) for k in set(same) | set(sc) if k not in vary and same.get(k) != sc.get(k)}; out = []
    if diff: out.append(('점수', dict(list(diff.items())[:6])))
    if tg != tags: out.append(('몸의 태그', sorted(set(tg) ^ set(tags))))
    if br != bar: out.append(('체력 · 균형 · 페이즈', br, bar))
    n = sum(e.alive and API.TAGS['part'] in e.tags for e in w.s.ents)
    if not len(API.PARTS) <= n <= len(API.PARTS) + 2: out.append(('부품', n))
    return out


def works(w, dk):
    """다시 싸우는가: 한가해지고, 찢은 북이 그대로이고, 네 번 베기가 제 틱에 치고 막으면 빈틈이 온다"""
    out = []
    for _ in range(160):
        if w.idle(): break
        w.face(); w.lock(True); w.tick()
    r = w.rows[-1]
    if not w.idle() or not r['vis'] or r['inv'] or r['ph'] != PH['p2']: return [('다시 싸우지 않는다', {v: r[v] for v in ('ph', 'pat', 'opn', 'bk', 'vis', 'inv')})]
    if r['dk'] != dk: out.append(('찢은 북의 수', r['dk'], dk))
    if (r['mhp'], r['bal']) != (FLOOR, 0): out.append(('체력', r['mhp'], r['bal']))
    w.heal(); w.place(DIST); e0 = len(w.ev); w.test(D2['cuts']['tid']); plan = perfect2('cuts')
    for _ in range(70): w.face(); w.tick(f=due(plan, w.sc('#pt') + 1 if w.sc('#pat') == D2['cuts']['tid'] else -1) == 'F')
    j = [(e['pt'], e['parT']) for e in w.ev[e0:] if e['k'] == 'judge']
    want = [(h, 3) for h in D2['cuts']['hits']]
    if j != want and not (w.sc('#dk') > dk and j == want[:len(j)]): out.append(('네 번 베기', j))          # 막은 몫으로 남은 북이 터졌으면 거기까지다
    return out


def way_part(part):
    name = WAYS[part]; w = World2(); w.s.cache['rlk:flow/on_death'] = []; w.s.cache['rlk:flow/door/won'] = []; fr = frames(w)
    for when in whens():
        bad, late = {}, {}; fs = fr[when]; mid = {len(fs) // 3, (len(fs) * 4) // 5}
        for i, (tag, r, sn) in enumerate(fs):
            w.back(sn); go(w, name); q = quiet(w) + ['몸이 없다'] * (w.body is None and name not in ENDS)
            if w.body is not None and w.sc('#pat') and name != '나감': q.append(f'#pat {w.sc("#pat")}')
            if q: bad[tag] = q
            if i not in mid: continue
            e1 = len(w.ev); back_in(w, name); c = []; end = name in ENDS or when == 'out' and not (r['pat'] and w.sc('#ph') == PH['p2'])          # 마지막 타를 막고 멈춘 틱에 끊기면 그 타의 몫은 없어도 된다: 북이 남고 싸움이 이어진다
            for _ in range({'kill': 110, '사망': 40, 'abort': 45}.get(name, 260 if when == 'out' and end else 45)):          # 다섯째 북이 터진 뒤에는 나갔다 와도 끝까지 간다
                if when == 'out' and w.sc('#mbOn', 'mb') == 0 and name != '사망': break
                if w.body is not None: w.face(); w.lock(True)
                w.tick()
            j = [e['pt'] for e in w.ev[e1:] if e['k'] == 'judge']; c += [f'끊긴 뒤에 타격 {j[:4]}'] * bool(j)
            if end:
                if w.body is not None or w.sc('#mbOn', 'mb') or ours(w): c.append(('싸움이 끝나지 않았다', w.sc('#mbOn', 'mb'), w.sc('#ph'), ours(w)[:5]))
                else: c += [('음악이 남았다', w.sc('#mbMusPh', 'mb'))] * bool(w.sc('#mbMusPh', 'mb')) + [('바람 소리가 남았다', r['dk'])] * w.gale; c += next_ok(w)
            else:
                dk = r['dk']; c += works(w, dk + (when == 'burst' and r['pat'] != 0 and w.sc('#dk') > dk)); m = w.sc('#mbMusPh', 'mb'); c += [('음악', m, '바람', w.gale, w.sc('#dk'))] * (bool(m) != (w.sc('#dk') < 4) or w.gale != (w.sc('#dk') == 4)); x = quiet(w); c += x if x and not w.sc('#opn') else []
            if c: late[tag] = c
        ck(f'{name} · {when}: {len(fs)}틱마다 끊어도 다음 틱에 보이고 · 멈춤이 켜져 있고 · 남은 것이 없다', fs and not bad, f'{len(bad)}곳: {dict(list(bad.items())[:5])}'); ck(f'{name} · {when}: ' + ('싸움이 끝나고 다음 싸움이 처음 값으로 시작한다' if name in ENDS else '끝까지 가고 다음 싸움이 처음 값으로 시작한다' if when == 'out' else '찢은 북 그대로 다시 싸운다, 음악도 돌아온다'), fs and not late, dict(list(late.items())[:3]))
    w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 지우기
def uninstall():
    w = World2(); fr = frames(w); bad = {}; n = 0
    for when in whens():
        for tag, r, sn in fr[when][::2]:
            w.back(sn); n += 1; w.fn('mboss/uninstall', C0); s = w.s; o = {x for _, x in s.scores if x.startswith('rd') and x != 'rd'}; st = [k for k in s.storage if k.startswith('rlk:rd') and s.storage[k]]
            if o or ours(w) or st or w.scheds() or w.state()['on'] != 1 or w.gale: bad[when, tag] = (sorted(o), ours(w)[:4], st, w.scheds(), w.state()['on'], w.gale)
    ck(f'uninstall: {n}번 언제 지워도 점수판 · 태그 · 저장소 · 예약이 남지 않는다', n and not bad, (len(bad), dict(list(bad.items())[:4]))); w.errors()


# ===================================================================================================== 스킬
def skill():
    w = World2(); w.s.cache['rlk:flow/door/won'] = []
    for key in K2:
        if ONLY and not ({'drums'} if key in DRUM else {'fill', 'blink'}) & ONLY: continue
        fr = film(w, key, dist=DIST); bad, seen = {}, Counter(); fr = [x for x in fr if x[0]['pat']]
        for i, (r, sn) in enumerate(fr[::2]):
            for sid, down in ((1, 0), (5, 1)):
                w.back(sn); e0 = len(w.ev); skill_hit(w, sid, down=down); w.tick(); w.tick(); z = w.rows[-1]; reel = [e for e in w.ev[e0:] if e['k'] == 'play' and e['n'] == 'p2_reel']; q = []; hid = r['gone'] or r['inv']; seen['감춰짐' if hid else '보임'] += 1
                if hid:
                    if reel or z['dp']: q.append(('감춰졌는데 닿았다', z['dp'], len(reel)))
                elif key in DRUM:
                    if reel or z['pat'] != D2[key]['tid'] and r['pt'] < API2.CLIPS2[API2.PAT2[key].clip][0] - 3 or not z['dp']: q.append(('마디', z['pat'], z['dp'], len(reel)))
                elif not reel or z['pat'] or quiet(w): q.append(('끊기지 않는다', z['pat'], len(reel), quiet(w)))
                if q: bad[r['pt'], sid] = q
        ck(f'{key}: {len(fr[::2])}틱마다 스킬을 맞혀도 {"마디가 이어지고 깎이기만 한다" if key in DRUM else "그 틱에 끊기고 남는 것이 없다(감춰진 동안에는 닿지 않는다)"}', fr and not bad, (len(bad), dict(list(bad.items())[:4])))
    w.errors()


# ===================================================================================================== 장면
def scene():
    ticks = (2, 45, 120, 235, 400, 499, 500, 502, 540, 592, 640, 668); w = World2(); w.s.cache['rlk:flow/on_death'] = []; World.ready(w); sn = {}
    def look(w):
        t = w.sc('#stT', 'st')
        if t in ticks and t not in sn: sn[t] = w.snap()
    w.scene(look=look); ck('장면의 틱을 담았다', set(sn) == set(ticks), sorted(sn))
    for name in ('사망', 'abort', 'kill'):
        bad = {}
        for t in ticks:
            w.back(sn[t]); DO[name](w); w.run(3); back_in(w, name); w.run(110 if name == 'kill' else 30)
            if w.body is not None or w.sc('#stOn', 'st') or w.sc('#mbCam', 'mb') == 1 or ours(w): bad[t] = ('끝나지 않았다', w.body is not None, '#stOn', w.sc('#stOn', 'st'), ours(w)[:5])
            elif t in ticks[2::4]: q = next_ok(w); bad.update({t: q} if q else {})
        ck(f'장면 · {name}: {len(ticks)}틱마다 끊으면 장면도 싸움도 끝나고 카메라가 풀리고 다음 싸움이 처음 값으로 시작한다', not bad, (len(bad), dict(list(bad.items())[:3])))
    for name in ('나감', '/reload'):
        bad = {}
        for t in ticks[1::3]:
            w.back(sn[t]); go(w, name); n = 0; back_in(w, name)
            for n in range(1500):
                if w.sc('#ph') == PH['p2'] and w.sc('#stOn', 'st') == 0: break
                w.tick(keys='s' if w.sc('#stT', 'st') > 3 else '')
            else: bad[t] = ('2페이즈로 이어지지 않는다', w.sc('#ph'), w.sc('#stOn', 'st'), w.sc('#stT', 'st')); continue
            q = works(w, 0)
            if q: bad[t] = q
        ck(f'장면 · {name}: 끊겨도 이어서 2페이즈가 시작된다', not bad, bad)
    bad = {}
    for t in ticks: w.back(sn[t]); w.fn('mboss/uninstall', C0); w.fn('story/stop'); o = {x for _, x in w.s.scores if x.startswith('rd') and x != 'rd'}; bad.update({t: (sorted(o), ours(w)[:5], w.scheds())} if o or ours(w) or w.scheds() else {})
    ck('장면 · 지우기: 남는 것이 없다', not bad, (len(bad), dict(list(bad.items())[:3]))); w.errors()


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
        mb = {k: w.sc(k, 'mb') for k in FLAGS}
        return dict(hr=sc, mb=mb, bar={k: w.sc(k, 'bu') for k in ('#buSub', '#buSubMax', '#buSubCol')}, brow='bal' in s.storage and s.storage['rlk:bal'].get('brow') if 'rlk:bal' in s.storage else None, on=w.state()['on'], bal=w.B('bal'), body=sorted(b.tags), parts=sorted(t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_hr_') and not t.startswith('rlk_hr_fx')), rd=[t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_')])
    w = World2(boss='scarlet', ready=False); w.fn('mboss/cleanup', C0); w.run(5); base = hers(w)          # 라이덴이 나온 적 없는 세계의 홍련
    for name, make in (('마디의 한가운데', lambda w: (w.ready(n=2), w.begin('drum3'), w.run(60))), ('갑주째 감춰진 틱', lambda w: (w.ready(n=1), w.begin('blinks'), w.run(5))), ('터진 북의 휘청', lambda w: (w.play('drum1', perfect2('drum1'), after=0, limit=100), w.run(4)))):
        w = World2(); make(w); w.fn('boss/test/abort'); w.run(40); got = hers(w); diff = {k: ({x: (base[k].get(x), got[k].get(x)) for x in set(base[k]) | set(got[k]) if base[k].get(x) != got[k].get(x)} if isinstance(base[k], dict) else (base[k], got[k])) for k in base if base[k] != got[k]}
        ck(f'{name}에서 그만둔 다음의 홍련전은 처음부터 홍련만 있던 세계와 같은 값으로 시작한다', not diff, str(diff)[:600]); s = w.s; H.heal(s); H.start_pattern(s, 1); n0 = len(w.ev); w.run(60); j = [e for e in w.ev[n0:] if e['k'] == 'judge']; ck(f'{name}: 홍련의 첫 패턴(a1)이 돈다', len(j) >= 1, j)
        w.fn('boss/test/abort'); w.run(40); q = next_ok(w); ck(f'{name}: 그다음의 라이덴도 처음 값으로 시작한다', not q, q); w.errors(name)


# ===================================================================================================== 시작할 때의 체력
def hp():
    """체력만 가득 찬다(에너지는 그대로). 장면이 도는 동안에는 그대로이고, 싸움의 첫 틱에 막대(네모 120)는 이미 가득하다. 싸우는 동안에는 다시 차지 않고, 죽은 플레이어는 차지 않는다"""
    LOW, BE, BU = 60, 7, 9; FULL = (HPMAX, BE, BU)
    def low(w): w.P('curHealth', LOW); w.sc('#be', 'sk', BE); w.sc('#bu', 'sk', BU)
    def now(w): return w.P('curHealth'), w.sc('#be', 'sk'), w.sc('#bu', 'sk')
    for lv in LV:
        w = World2(lv=lv); low(w); w.to2(0); got = now(w); w.P('curHealth', LOW); w.lock(True); w.run(30); ck(f'{LV[lv]}, 장면 없이: 가득 찬 체력으로 시작하고 다시 차지 않는다', (got, w.P('curHealth')) == (FULL, LOW), (got, w.P('curHealth')))
    w.P('dead', 1); w.P('curHealth', 0); w.sc('#ph', 'rdm', 3); w.fn('boss/raiden/p2/begin', w.bctx()); ck('죽은 플레이어의 체력은 차지 않는다', (w.sc('#ph'), w.P('curHealth')) == (PH['p2'], 0), (w.sc('#ph'), w.P('curHealth')))
    for name, skip in (('끝까지 본 장면', None), ('건너뛴 장면', 30)):
        w = World2(); World.ready(w); seen = []
        def look(w):
            if not seen: low(w)
            seen.append((w.sc('#ph'), *now(w), w.sc('#hHp', 'sk')))
        w.scene(skip=skip, look=look); w.tick(); play = [x for x in seen if x[0] == PH['p2']]
        ck(f'{name}: 도는 동안에는 그대로이고, 싸움이 시작된 틱에 가득하다', len(seen) > len(play) >= 1 and all(x[1:4] == (LOW, BE, BU) for x in seen if x[0] != PH['p2']) and all(x[1:4] == FULL for x in play) and now(w) == FULL, (len(seen), seen[:1], seen[-2:], now(w))); ck(f'{name}: 싸움의 첫 틱에 막대가 이미 가득하다', w.sc('#hHp', 'sk') == 120, (seen[-2:], w.sc('#hHp', 'sk'))); w.errors(name)


for part in PARTS: way_part(part) if part in WAYS else {'next': next_}.get(part, globals().get(part))()
done()
