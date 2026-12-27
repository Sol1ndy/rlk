"""test_cut3.py: 라이덴 3페이즈의 싸움과 갑주가 벗겨지는 장면이 끊기는 모든 길. 때마다 틱을 담아 두고, 담아 둔 틱마다 끊어 본다.

    python3 -B test_cut3.py <팩> [부분[:때,…] …]

death leave abort kill reload uninstall          그 길로 끊는다            skill   스킬에 맞는 모든 틱: 패턴은 휘청하며 끊기고, 처음의 검기와 사라지는 박자와 장면은 끊기지 않는다
next    3페이즈의 때마다 그만둔 다음의 홍련 · 그다음의 라이덴
때 = runs 패턴 · hides 감춰진 틱 · throw 던진 칼 · rift 소용돌이 · five 큰 검기 · star 다섯 줄의 별 · catch 칼 잡는 손과 붙잡힌 칼 · open 빈틈 · fade 사라지는 박자 · hang 늘어진 손 · last 칼이 날아간다 · bare 빈손 · ready 3페이즈의 처음 · out 갑주가 벗겨지는 장면

끊은 다음 틱: 보이고(몸이 남는 길이면), 퍼펙트 패링의 멈춤이 켜져 있고, 판정 · 칼 · 검기 · 팔 · 줄 · 허물 · 예약이 없다. 때마다 두 틱은 더 돌려 본다: 싸움이 남는 길이면 체력과 떨어진 손이 그대로이고 음악이 돌아오고 다시 제대로 친다,
끝나는 길이면 다음 싸움이 처음 값으로 시작한다."""
from lib3 import *  # noqa: F401,F403

WHEN = ('runs', 'hides', 'throw', 'rift', 'five', 'star', 'catch', 'open', 'fade', 'hang', 'last', 'bare', 'ready', 'out'); WAYS = dict(death='사망', leave='나감', abort='abort', kill='kill', reload='/reload'); ENDS = ('사망', 'abort', 'kill'); DO = {**STAY, **GONE}
LATE = ('fade', 'hang', 'last', 'bare')          # 체력이 떨어진 손의 수로 정해지는 때
PARTS, ONLY = parts((*WAYS, 'uninstall', 'skill', 'next'))
def whens(all_=WHEN): return [k for k in all_ if ONLY is None or k in ONLY]


def film(w, key, plan=None, dist=None, move=None, at=None, more=0, **have):
    """패턴 하나를 돌리며 틱마다 담는다 -> [(그 틱의 상태, 담은 것)]. 앞의 순간이동부터, 뒤의 빈틈까지, 그리고 more 틱 더"""
    w.ready(D3[key]['at'] if dist is None else dist, wait=2, n=home(key)); w.set(**have); w.test(D3[key]['tid']); out, seen, plan, at, n = [], False, dict(plan or {}), dict(at or {}), 0; tids = (D3[key]['tid'], D3['caught']['tid'])
    for _ in range(320):
        pt = w.sc('#pt') + 1 if w.sc('#pat') == tids[0] else -1; kw = w.hand(plan, pt)
        if pt in at: at.pop(pt)(w)
        (move or World3.face)(w); w.P('curHealth', HPMAX); r = w.tick(**kw); w.lock(True); seen = seen or r['pat'] in tids
        if seen or r['bk']: out.append((r, w.snap()))
        if seen and r['pat'] not in tids and r['opn'] == 0 and r['bk'] == 0:
            n += 1
            if n > more: break
    return out


def run_on(w, n, f, plan=None):
    """지금부터 f(줄)이 참인 동안(n 틱까지) 틱마다 담는다"""
    out, plan = [], dict(plan or {})
    for _ in range(n):
        kw = w.hand(plan, w.sc('#pt') + 1 if w.sc('#pat') else -1); w.face(); w.P('curHealth', HPMAX); r = w.tick(**kw)
        if not f(r): break
        out.append((r, w.snap()))
    return out


def toward(w): w.walk(-.28, keep=2.4) if w.sc('#opn') and w.rows[-1]['d'] > 2.6 else w.face()


def frames(w):
    """{때: [(이름, 그 틱의 상태, 담은 것)]}"""
    out = {k: [] for k in WHEN}; tag = lambda key, r: f'{key} {r["pt"] if r["pat"] else "앞 " + str(r["bk"]) if r["bk"] else "뒤"}{" 멈춤" if r["hold"] else ""}'; add = lambda k, key, fr, step: out[k].extend((tag(key, r), r, sn) for i, (r, sn) in enumerate(fr) if i % step == 0 or r['hold'] and i % 2)          # noqa: E731
    want = set(whens()); here = lambda r: r['pat'] and not r['gone']          # noqa: E731
    if 'runs' in want: [add('runs', k, [x for x in film(w, k) if here(x[0])], 11) for k in ('pass', 'pass7', 'empty', 'hide_a', 'hide2_c')]
    if 'hides' in want:
        add('hides', 'pass', [x for x in film(w, 'pass', dist=12.0) if x[0]['bk'] or x[0]['gone']], 1)
        for k in ('throw', 'star', 'five'): add('hides', k, [x for x in film(w, k) if x[0]['bk'] or x[0]['gone']], 2)
    for k in ('throw', 'rift', 'five', 'star'):
        if k in want: add(k, k, [x for x in film(w, k) if here(x[0])], 5)
    if 'catch' in want: add('catch', 'catch', [x for x in film(w, 'catch') if here(x[0])], 9); add('catch', 'caught', [x for x in film(w, 'catch', at={16: lambda w: strike(w, 40, basic=1)}) if x[0]['pat'] == D3['caught']['tid']], 5)
    if 'open' in want: [add('open', k, [x for x in film(w, k, perfect3(k), move=toward) if x[0]['opn'] and not x[0]['pat'] or x[0]['hold']], 8) for k in ('pass', 'rift', 'five', 'star')]
    if 'fade' in want:
        for n in (1, 3, 5): w.fade(n); add('fade', f'fade{n}', run_on(w, 86, lambda r: r['ph'] == PH['fade'], perfect3(f'fade{n}') if n == 3 else None), 13)
    if 'hang' in want: w.fade(2); add('hang', 'fade2', [x for x in run_on(w, 86, lambda r: r['ph'] == PH['fade'], perfect3('fade2')) if x[0]['hng']], 6)
    if 'last' in want or 'bare' in want:
        w.fade(5); fr = run_on(w, 160, lambda r: r['ph'] in (PH['fade'], PH['bare']), perfect3('fade5')); add('last', 'fade5', [x for x in fr if x[0]['ph'] == PH['fade'] and (x[0]['pat'] == 0 or x[0]['pt'] >= 56 or x[0]['hold'])], 5) if 'last' in want else None; add('bare', 'bare', [x for x in fr if x[0]['ph'] == PH['bare']], 12) if 'bare' in want else None
    if 'ready' in want: w.ready(wait=2); w.go(81); w.until(lambda: w.sc('#ph') == PH['p3'], 260, '3페이즈에 들어가지 않는다'); add('ready', 'ready', run_on(w, 36, lambda r: r['pat'] == 0), 6)
    if 'out' in want: w.out(); add('out', 'out', run_on(w, 170, lambda r: r['ph'] == PH['out']), 9)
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


def ours(w): return sorted({t for e in w.s.ents if e.alive for t in e.tags if t.startswith(('rlk_rd_', 'rlk_mb_b', 'rlk_st_')) or t in ('rlk_mb_hz', 'rlk_mb_inv', 'rlk_mb_camh')})
FLAGS = ('#mbId', '#mbSt', '#mbOn', '#mbLive', '#mbTest', '#mbFloor', '#mbFloorHit', '#mbNpOwn', '#mbBalOff', '#mbBarOff', '#mbCine', '#mbNoLeash', '#mbPause', '#mbCam', '#mbQk', '#mbMusPh')          # 싸움과 싸움 사이에 넘어가면 안 되는 틀의 스위치
def scores(w): return {k: v for k, v in w.s.scores.items() if isinstance(k[0], str) and v and (k[1] == 'rdm' or k[1] == 'mb' and k[0] in FLAGS or k == ('#btRun', 'tmp'))}          # 새 싸움의 첫 틱의 점수


def first_fight(w, limit=80):
    """지금 이 세계에서 라이덴의 싸움을 새로 시작한다 -> (싸움의 첫 틱의 점수, 몸의 태그, 막대)"""
    w.P('dead', 0); w.P('curHealth', HPMAX); w.pl.tags.add('player'); w.put(MID[0], MID[1] + 22); w.start(); w.to_fight(limit); w.lock(False); r = w.rows[-1]
    return scores(w), sorted(w.body.tags), (r['mhp'], r['bal'], r['bmax'], r['ph'], r['vis'], r['on'])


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
    """검기와 다섯째 판의 한 번은 넘어뜨린다. 누워 있는 다섯 초 동안은 F 가 듣지 않으므로 일으킨다"""
    if w.sc('#kd', 'sk'): w.fn('player/kd/up')


def works(w, when, r0):
    """다시 싸우는가: 때마다 이어져야 하는 것. r0 = 끊기기 앞의 줄"""
    late = when in LATE; out = []; want = (PH['bare'],) if when == 'bare' else (PH['fade'], PH['bare']) if when == 'last' else (PH['fade'],) if late else (PH['p3'],)
    for _ in range(420 if when == 'out' else 260):
        if w.sc('#ph') in want and (w.sc('#pat') if late and when != 'bare' and w.sc('#ph') != PH['bare'] else w.idle()) and w.sc('#bk') == 0: break
        w.face(); w.P('curHealth', HPMAX); w.lock(not late); w.tick()
    up(w)
    r = w.rows[-1]
    if r['ph'] not in want or not r['vis'] or r['inv'] and not late: return [('다시 싸우지 않는다', {v: r[v] for v in ('ph', 'pat', 'opn', 'bk', 'vis', 'inv')})]
    if late and r['ph'] == PH['fade']:
        if r['hnd'] not in (r0['hnd'], r0['hnd'] + (r0['hng'] > 0)) or r['mhp'] != HP10 - HP2 * r['hnd']: out.append(('떨어진 손 · 체력', r['hnd'], r['mhp'], '앞', r0['hnd'], r0['mhp']))
        n = r['hnd'] + 1; key = f'fade{n}'; w.until(lambda: w.sc('#pat') == D3[key]['tid'] and w.sc('#pt') <= 3, 200, f'{key} 가 처음부터 오지 않는다'); up(w); q = w.round(n, perfect3(key), fresh=False)
        if q.hits != list(D3[key]['hits']) or q.next != ((PH['fade'], f'fade{n + 1}') if n < 5 else q.next) or n == 5 and 'p3_last' not in q.plays: out.append((key, q.hits, q.tiers, q.next))
        return out
    if r['ph'] == PH['bare']:
        strike(w, 40); w.run(6); return [('빈손의 라이덴을 때려도 끝나지 않는다', w.sc('#ph'))] if w.body is not None and w.sc('#ph') == PH['bare'] else []
    if when not in ('out', 'ready') and r['mhp'] != r0['mhp']: out.append(('체력', r['mhp'], r0['mhp']))
    if r['bmax'] != PIPS3: out.append(('균형의 칸', r['bmax']))
    w.heal(); w.place(2.6); e0 = len(w.ev); w.test(D3['pass']['tid']); plan = perfect3('pass')
    for _ in range(80): w.face(); w.tick(**w.hand(plan, w.sc('#pt') + 1 if w.sc('#pat') == D3['pass']['tid'] else -1))
    j = [(e['pt'], e['parT']) for e in w.ev[e0:] if e['k'] == 'judge']; o = any(e['n'] == 'p3_pass_open' for e in w.ev[e0:] if e['k'] == 'play')
    return out + ([('다섯 손', j, o)] if j != [(h, 3) for h in D3['pass']['hits']] or not o else [])


def way_part(part):
    name = WAYS[part]; w = World3(); w.s.cache['rlk:flow/on_death'] = []; w.s.cache['rlk:flow/door/won'] = []; fr = frames(w)
    for when in whens():
        bad, late = {}, {}; fs = fr[when]; mid = {len(fs) // 3, (len(fs) * 4) // 5}; end = name in ENDS
        for i, (tag, r, sn) in enumerate(fs):
            w.back(sn); go(w, name); q = (quiet3(w) if name != '나감' or when != 'out' else quiet(w)) + ['몸이 없다'] * (w.body is None and not end)
            if when in LATE and KEY3.get(w.sc('#pat')) in FADES: q = [x for x in q if '멈춤이 꺼진' not in x]          # 그 판이 벌써 다시 돌고 있다
            if when in LATE and w.sc('#gone') == 0: q = [x for x in q if not x.startswith('#gone 0 #bk')]          # 다음 판을 시작할 자리로 떠나는 길이다
            anew = str(tag).startswith('five') and w.sc('#pat') == D3['five']['tid'] and w.sc('#pt') <= 2          # 35 % 의 검기는 쉬지 않고 처음부터 다시 온다(p3/unfive). 막은 틱의 짧은 멈춤에서도 그렇다: 빈틈이 시작돼야 끝난 것이다
            if w.body is not None and w.sc('#pat') and name != '나감' and when not in LATE and not anew: q.append(f'#pat {w.sc("#pat")}')
            if q: bad[tag] = q
            if name == '나감' and when in ('last', 'bare', 'out') and w.left(spent=False):          # 이때의 그녀는 기다린다(p3/pause): 떠 있던 카드는 제 시계로 사라진다
                x = away(w)
                if x: bad[tag] = bad.get(tag, []) + [f'60틱 뒤에도 남은 카드 {x}']
                w.back(sn); go(w, name)
            if i not in mid: continue
            e1 = len(w.ev); back_in(w, name); c = []
            for _ in range({'kill': 110, '사망': 40, 'abort': 45}.get(name, 6)):
                if w.body is not None: w.face(); w.lock(True)
                w.tick()
            if end:
                j = [e['pt'] for e in w.ev[e1:] if e['k'] == 'judge']; c += [f'끊긴 뒤에 타격 {j[:4]}'] * bool(j)
                if w.body is not None or w.sc('#mbOn', 'mb') or ours(w): c.append(('싸움이 끝나지 않았다', w.sc('#mbOn', 'mb'), w.sc('#ph'), ours(w)[:5]))
                else: c += [('음악이 남았다', w.sc('#mbMusPh', 'mb'))] * bool(w.sc('#mbMusPh', 'mb')) + [('바람 소리가 남았다',)] * w.gale; c += next_ok(w)
            else:
                try: c += works(w, when, r)
                except AssertionError as e: c.append(str(e)[:200])
                m, quiet_ = w.sc('#mbMusPh', 'mb'), w.sc('#ph') == PH['bare'] or w.sc('#ph') == PH['fade'] and w.sc('#hnd') >= 4 or w.body is None or w.sc('#ph') not in (PH['p3'], PH['fade'], PH['bare']); c += [('음악', m, w.sc('#ph'), w.sc('#hnd'))] * (bool(m) == quiet_ and w.body is not None and w.sc('#ph') in (PH['p3'], PH['fade'], PH['bare'])); x = quiet3(w); c += x if x and not w.sc('#pat') and not w.sc('#opn') else []
            if c: late[tag] = c
        ck(f'{name} · {when}: {len(fs)}틱마다 끊어도 다음 틱에 보이고 · 멈춤이 켜져 있고 · 남은 것이 없다', fs and not bad, f'{len(bad)}곳: {dict(list(bad.items())[:5])}'); ck(f'{name} · {when}: ' + ('싸움이 끝나고 다음 싸움이 처음 값으로 시작한다' if end else '그대로 다시 싸운다, 체력도 떨어진 손도 음악도 그대로다'), fs and not late, dict(list(late.items())[:3]))
    w.errors(f'{name}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 지우기
def uninstall():
    w = World3(); fr = frames(w); bad = {}; n = 0
    for when in whens():
        for tag, r, sn in fr[when][::2]:
            w.back(sn); n += 1; w.fn('mboss/uninstall', C0); s = w.s; o = {x for _, x in s.scores if x.startswith('rd') and x != 'rd'}; st = [k for k in s.storage if k.startswith('rlk:rd') and s.storage[k]]
            if o or ours(w) or st or w.scheds() or w.state()['on'] != 1 or w.gale: bad[when, tag] = (sorted(o), ours(w)[:4], st, w.scheds(), w.state()['on'], w.gale)
    ck(f'uninstall: {n}번 언제 지워도 점수판 · 태그 · 저장소 · 예약이 남지 않는다', n and not bad, (len(bad), dict(list(bad.items())[:4]))); w.errors()


# ===================================================================================================== 스킬
def skill():
    w = World3(); w.s.cache['rlk:flow/door/won'] = []; firm = lambda key, r: key == 'five' or key in FADES or r['ph'] in (PH['fade'], PH['out'])          # noqa: E731   끊기지 않는 것: 처음의 검기 · 사라지는 박자 · 장면
    for key in [k for k in K3 if k != 'caught' and (ONLY is None or k in ONLY)]:
        if key in FADES: w.fade(int(key[4])); fr = run_on(w, 58, lambda r: r['ph'] == PH['fade'] and r['pt'] < 58)
        else: fr = [x for x in film(w, key) if x[0]['pat']]
        bad, seen = {}, Counter()
        for r, sn in fr[::3]:
            for sid, down in ((1, 0), (2, 1)):
                w.back(sn); e0 = len(w.ev); skill_hit(w, sid, down=down); w.tick(); w.tick(); z = w.rows[-1]; reel = [e['n'] for e in w.ev[e0:] if e['k'] == 'play' and e['n'] in ('p3_stagger', 'p3_kd_fly', 'p3_flinch', 'p3_catch_open')]; q = []; hid = r['gone'] or r['inv']; seen['감춰짐' if hid else '보임'] += 1
                if hid or firm(key, r):
                    if reel or z['mhp'] != r['mhp'] and (hid or key in FADES): q.append(('감춰졌거나 끊기지 않는 때인데 흔들렸다', z['mhp'], reel))
                    if z['pat'] != r['pat'] and r['pt'] + 3 < D3[key]['ln']: q.append(('패턴이 끊겼다', z['pat']))
                elif not reel or z['pat'] or quiet3(w): q.append(('끊기지 않는다', z['pat'], reel, quiet3(w)))
                if q: bad[r['pt'], sid] = q
        ck(f'{key}: {len(fr[::3])}틱마다 스킬을 맞혀도 {"끊기지 않는다" if key == "five" or key in FADES else "그 틱에 끊기고 남는 것이 없다(감춰진 동안에는 닿지 않는다)"}', fr and not bad, (len(bad), dict(list(bad.items())[:4]), dict(seen)))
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
        return dict(hr=sc, mb={k: w.sc(k, 'mb') for k in FLAGS}, bar={k: w.sc(k, 'bu') for k in ('#buSub', '#buSubMax', '#buSubCol')}, brow='bal' in s.storage and s.storage['rlk:bal'].get('brow') if 'rlk:bal' in s.storage else None, b20=bool(s.storage.get('rlk:bal', {}).get('b20')), on=w.state()['on'], bal=(w.B('bal'), w.B('balMax')), body=sorted(b.tags), parts=sorted(t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_hr_') and not t.startswith('rlk_hr_fx')), rd=[t for e in s.ents if e.alive for t in e.tags if t.startswith('rlk_rd_')])
    w = World3(boss='scarlet', ready=False); w.fn('mboss/cleanup', C0); w.run(5); base = hers(w)          # 라이덴이 나온 적 없는 세계의 홍련
    for name, make in (('다섯 손의 한가운데', lambda w: (w.ready(wait=2), w.begin('pass'), w.run(30))), ('소용돌이의 손', lambda w: (w.ready(6.5, wait=2), w.begin('rift'), w.run(25))), ('사라지는 박자', lambda w: (w.fade(3), w.run(30))), ('빈손', lambda w: (w.fade(5), w.round(5, perfect3('fade5'), fresh=False, after=40))), ('갑주가 벗겨지는 장면', lambda w: (w.out(), w.run(95)))):
        w = World3(); make(w); w.fn('boss/test/abort'); w.run(60); got = hers(w); diff = {k: ({x: (base[k].get(x), got[k].get(x)) for x in set(base[k]) | set(got[k]) if base[k].get(x) != got[k].get(x)} if isinstance(base[k], dict) else (base[k], got[k])) for k in base if base[k] != got[k]}
        ck(f'{name}에서 그만둔 다음의 홍련전은 처음부터 홍련만 있던 세계와 같은 값으로 시작한다', not diff, str(diff)[:600]); s = w.s; H.heal(s); H.start_pattern(s, 1); n0 = len(w.ev); w.run(60); j = [e for e in w.ev[n0:] if e['k'] == 'judge']; ck(f'{name}: 홍련의 첫 패턴(a1)이 돈다', len(j) >= 1, j)
        w.fn('boss/test/abort'); w.run(40); q = next_ok(w); ck(f'{name}: 그다음의 라이덴도 처음 값으로 시작한다', not q, q); w.errors(name)


for part in PARTS: way_part(part) if part in WAYS else {'next': next_}.get(part, globals().get(part))()
done()
