"""test_p1.py: 1페이즈의 열 가지 패턴을 하나씩 돌려 본다. 기대하는 값은 모두 약속표(api)에서 셈한다.

    python3 -B test_p1.py <팩> [부분[:패턴,…] …]

still   가만히 서서 다 맞는다: 타격의 틱 · 판정의 모양 · 세기 · 밀어냄 · 별 · 소리 · 몸을 옮기는 틱과 빠르기 · 도는 틱 · 서는 자리
dist    1.5 · 2.5 · 5 · 9 · 14칸에서: 시작할 거리 밖이면(그리고 always 면) 순간이동으로, 안이면 바로 시작하고, 타격이 같은 틱에 닿는다
walk    뒤로 · 오른쪽 · 왼쪽으로 걸어도 닿는다(내려꽂기와 바닥의 번개만 걸어서 벗어날 수 있다)
parry   다 퍼펙트로 막는다: 이어지는 음 · 빈틈의 클립과 길이 · 막은 타마다 세계가 다섯 틱 멎는다
miss    한 타씩 놓친다: 빈틈의 조건(win), 지나가며 베기의 움찔
tiers   누르는 때마다의 단계(0 ~ 12틱 앞), 난이도 넷
dodge   발목 쓸기: 퍼펙트 닷지 · 늦은 닷지 · 막기 · 맞기, 이어 치는 패턴을 닷지로
hits    도는 동안 평타를 맞혀도 끊기지 않는다
greed   콤보의 넷째 타에 흘려내기: 확률 · 그 타의 피해와 균형 0 · 다시 나오기까지 · 나오면 안 되는 때
"""
from lib import *  # noqa: F401,F403
from mboss_raiden.react import cid

NAMES = ('still', 'dist', 'walk', 'parry', 'miss', 'tiers', 'dodge', 'hits', 'greed')
PARTS, ONLY = parts(NAMES)
EPS = .012                                                                # 자리를 1/100칸으로 옮기는 것의 어긋남
def keys(all_=KEYS): return [k for k in all_ if ONLY is None or k in ONLY]
HITTING = [k for k in KEYS if D[k]['hits']]


def shape_ok(e, h):
    """판정이 약속표의 타와 같은가 (모양 · 치수 · 세기 · 밀어냄 · 막을 수 있는가 · 넘어뜨리는가)"""
    dims = {'sector': lambda: (e['r'] / 10, e['ang']), 'disc': lambda: (e['r'] / 10,), 'line': lambda: (e['r'] / 10, e['hw'] / 10)}[h.shape]()          # 틀의 단위는 10분의 1칸, 줄은 온 너비
    return all(abs(a - b) < .02 for a, b in zip(dims, h.dims)) and (e['kb'], e['np'], e['st']) == (h.kb, int(h.mode == 'S'), h.strong), dims


def allowed(key):
    """몸을 옮겨도 되는 틱: 발을 떼는 창(MOVES)과 달리는 틱(DASH)"""
    out = {t for a, b in API.MOVES[API.PAT[key].clip] for t in range(a, b + 1)}
    if key == 'pass': out |= {t for h in D[key]['hits'] for t in range(h - API.DASH['ticks'], h + 1)}
    return out


def fast(key, pt):
    """그 틱에 옮길 수 있는 가장 먼 거리"""
    if key == 'pass' and any(h - API.DASH['ticks'] <= pt <= h for h in D[key]['hits']): return 7.6 / API.DASH['ticks']
    if key == 'drop' and pt >= API.ev('drop', 'a1'): return API.STEP
    locked = any(h - x.lock <= pt < h for h, x in zip(D[key]['hits'], API.HITS[key]))
    return API.LUNGE if locked else API.STEP


def seen_star(w, e, at):
    """별이 아바타에 가려지는가: 카메라(아바타의 3.5칸 뒤, 바닥에서 2.7칸 위)에서 별까지의 줄이 아바타의 몸을 지나는가"""
    f = way(at['cam']); x, y, z = e['pos'][0] - at['at'][0], e['pos'][1] - 201, e['pos'][2] - at['at'][1]
    ahead, right = x * f[0] + z * f[1], -x * f[1] + z * f[0]
    if ahead <= -3.4: return False
    k = 3.5 / (3.5 + ahead); h, s = 2.7 + (y - 2.7) * k, abs(right * k)
    return not (ahead > 0 and ((h < 1.9 and s < .28) or (h < 1.45 and s < .45)))


# ===================================================================================================== 가만히
def still():
    w = World(); w.count_lines(); w.run(20); base = max(w.cmds[-20:]), max(w.mine[-20:])
    for key in keys():
        with group(f'{key}: 가만히 서서 다 맞는다'): said = still_one(w, key, base)
        for x in said or (): note(x)
    w.errors()


def still_one(w, key, base):
    d, p = D[key], API.PAT[key]; hs = API.HITS[key]; r = w.play(key, after=30)
    ck(f'{key}: 시작해서 클립의 끝 {d["len"]}틱에 놓는다', r.started and r.end is not None and r.pat[-1]['pt'] == d['len'] - 1, (r.started, r.end, r.pat[-1:] and r.pat[-1]['pt'], d['len']))
    if not r.started: return
    if hs:
        ck(f'{key}: 타격의 틱 {d["hits"]}', r.hits == list(d['hits']), r.hits)
        made = r.of('hz', src='body'); ck(f'{key}: 판정이 타격의 틱에 치도록 놓이고, 모양과 값이 약속표대로', [e['pt'] + e['tell'] for e in made] == list(d['hits']) and all(shape_ok(e, h)[0] for e, h in zip(made, hs)), [(e['pt'], shape_ok(e, h), {k: e[k] for k in ('r', 'hw', 'ang', 'kb', 'np', 'st', 'tell')}) for e, h in zip(made, hs) if not shape_ok(e, h)[0]] or [e['pt'] for e in made])
        ck(f'{key}: 세기 {d["pct"]} % = {lose(key)}', r.lost == lose(key), r.lost)
        push = [e['v'] for e in r.of('push') if e['pat'] == r.tid and not e.get('src')]; ck(f'{key}: 밀어냄은 {[h.kb for h in hs]}, 넘어뜨리는 것 {sum(h.strong for h in hs)}번', len([v for v in push if v]) >= sum(h.kb > 0 and not h.strong for h in hs) and len(r.of('struck')) == sum(h.strong for h in hs), (push, len(r.of('struck'))))
    shots = d['shots']; want = sorted([*d['stars'], *(API.ev(p.clip, f't{i + 1}') for i in range(shots['n']))] if shots else d['stars'])
    ck(f'{key}: 금빛 별은 {want} 틱에만, 도우미 소리도 같은 틱', sorted(r.ticks('star')) == want and sorted(r.ticks('starsnd')) == want, (r.ticks('star'), r.ticks('starsnd')))
    v = sorted(d['signs']); ck(f'{key}: 보라 별과 윤곽선은 {v} 틱에만', sorted(r.ticks('fx', 'star_v')) == v and sorted(r.ticks('outline')) == v, (r.ticks('fx', 'star_v'), r.ticks('outline')))
    near = [(e['pt'], fmt(e['pos'])) for e in r.of('star') if e['pat'] == r.tid and e['pt'] in d['stars'] and r.at(e['pt']) and not seen_star(w, e, r.at(e['pt']))]; ck(f'{key}: 별이 아바타에 가리지 않는다(카메라 3.5칸 뒤)', not near, near)
    clips = [n for n in r.plays if not n.startswith(('walk', 'side', 'idle', 'arrive'))]; ck(f'{key}: 클립은 {p.clip} 하나', clips == [p.clip], r.plays)
    # 몸의 길
    gone = {x['pt'] for x in r.pat if x['gone']}; mv = {t: m for t, m in r.moved().items() if t not in gone}; ok = allowed(key)
    ck(f'{key}: 발을 떼는 창에서만 움직인다', set(mv) <= ok and not set(mv) & (set(d['hits']) - ({*d['hits']} if key == 'pass' else set())), {t: m for t, m in mv.items() if t not in ok})
    ck(f'{key}: 한 틱에 옮기는 거리는 정해진 만큼까지', all(m <= fast(key, t) + EPS for t, m in mv.items()), {t: (m, fast(key, t)) for t, m in mv.items() if m > fast(key, t) + EPS})
    tn = {t: a for t, a in r.turned().items() if t not in gone}; ck(f'{key}: 한 틱에 {API.TURN}도까지 돈다', all(a <= API.TURN + .5 for a in tn.values()), {t: a for t, a in tn.items() if a > API.TURN + .5})
    locks = {t for h, x in zip(d['hits'], hs) for t in range(h - x.lock + 1, h + 1)}; ck(f'{key}: 겨눔을 잠근 뒤 타격까지 돌지 않는다', not {t for t in tn if t in locks}, {t: a for t, a in tn.items() if t in locks})
    if hs:
        at = [r.at(h) for h in d['hits']]; aim = [abs(wrap(yaw_to(x['pos'], x['at']) - x['yaw'])) for x in at]; far = API.DASH['stop'] + .1 if key == 'pass' else API.DROP['land'] if key == 'drop' else None
        ck(f'{key}: 타격할 때의 거리 {r.reach}, 플레이어를 본다', all((API.NEAR - .05 <= x <= API.FAR + .05) if far is None else abs(x - far) < .15 for x in r.reach) and all(a < 25 for a in aim), (r.reach, fmt(aim)))
    # 소리: 때를 알려 주는 소리가 없다. 휘두르는 소리는 2틱 앞, 번개는 타격과 함께
    sn = [(e['pt'], e['n']) for e in r.of('snd') if e['pat'] == r.tid]; ch = [t for t, n in sn if n == 'charge']; ck(f'{key}: 번개가 붙는 소리는 처음에 한 번', len(ch) <= 1 and all(t <= 2 for t in ch), ch)
    loud = [(t, n) for t, n in sn if n in ('charge', 'draw', 'stamp', 'creak', 'catch', 'ring', 'lance_form') and any(h - API.QUIET <= t < h for h in d['hits']) and n != 'catch']; ck(f'{key}: 타격 앞 {API.QUIET}틱에 때를 알려 주는 소리가 없다', not loud, loud)
    if hs and key != 'drop': sw = {t for t, n in sn if n in ('swing', 'swing_big', 'thrust')}; ck(f'{key}: 휘두르는 소리는 타격 2틱 앞', {h - 2 for h in d['hits']} <= sw and all(any(h - 3 <= t <= h for h in d['hits']) for t in sw), sorted(sw))
    # 타격의 번개: 소리(zap · 마지막은 zap_big)와 튀는 번개는 타격의 틱에만, 크게 갈라지는 것(cut)은 한 타에서 물의 바람(wind)과 함께. 내려꽂기는 하늘에서 온다
    zap = [(t, n) for t, n in sn if n in ('zap', 'zap_big', 'sky')]; own_ = set(d['hits'])
    if hs: ck(f'{key}: 번개의 소리는 타격의 틱마다, 마지막은 크게', [t for t, _ in zap] == list(d['hits']) and zap[-1][1] == ('sky' if key == 'drop' else 'zap_big'), zap)
    thr = {t for h, t in zip(hs, d['hits']) if API.BY.get(p.clip, {}).get(h.event) == 'thrust'}          # 찌르는 타에는 cut 이 없다: 그 틱에는 리그의 번개 창이 서 있다
    cut_, wind = r.ticks('fx', 'cut'), r.ticks('fx', 'wind'); ck(f'{key}: 큰 번개와 바람은 한 타의 틱에 하나씩 함께(찌르기는 바람만)', len(wind) <= 1 and set(wind) <= own_ and cut_ == [t for t in wind if t not in thr], (cut_, wind))
    # 날의 번개(VOLT)
    lv, cur, ve = {}, 'off', {e['pt']: e['n'] for e in r.of('volt') if e['pat'] == r.tid and e['n'] in API.VOLTS}
    for t in range(d['len']): cur = lv[t] = ve.get(t, cur)
    want = {t: next((v for a, b, v in API.VOLT[p.clip] if a <= t <= b), 'off') for t in lv}; ck(f'{key}: 날의 번개가 표(VOLT)대로 바뀐다', all(lv[t] == want[t] for t in lv if t not in gone), {t: (lv[t], want[t]) for t in lv if t not in gone and lv[t] != want[t]})
    ck(f'{key}: 끝난 뒤에 남은 것이 없다', not w.left(fx=False) and w.vis and not r.rows[-1]['inv'], (w.left(), w.vis))
    ck(f'{key}: 한 틱의 명령(온 게임)이 평균 830, 한 번에 1,400까지', sum(r.cmds) / len(r.cmds) <= 830 and max(r.cmds) <= 1400, (round(sum(r.cmds) / len(r.cmds)), max(r.cmds)))
    ml = [(x['pt'], n) for x, n in zip(r.rows, r.mine) if x['pat'] == r.tid and x['pt'] > 1]; mean = sum(n for _, n in ml) / len(ml); top = max(ml, key=lambda x: x[1]); ck(f'{key}: 모듈 자신의 줄이 한 틱에 평균 90, 한 번에 140까지', mean <= 90 and top[1] <= 140, (round(mean), top))
    return [f'{key}: 타격 {r.hits}, 잃은 체력 {r.lost}; 서는 거리 {r.reach}, 옮긴 길 {sum(mv.values()):.2f}칸; 한 틱의 명령 가장 많이 {max(r.cmds)}, 보통 {sorted(r.cmds)[len(r.cmds) // 2]}(쉬는 틱 {base[0]}); 모듈의 줄 평균 {mean:.0f}, 가장 많이 {top[1]}({top[0]}틱; 쉬는 틱 {base[1]})']


# ===================================================================================================== 거리
def dist():
    w = World()
    for key in keys(HITTING):
        d, p = D[key], API.PAT[key]; bad, how = [], []
        for x in (1.5, 2.5, 5.0, 9.0, 14.0):
            r = w.play(key, dist=x, after=2, wait=2); inr = p.rng[0] <= x <= p.rng[1] and not p.always; pre = [q for q in r.rows if q['pat'] != r.tid and q['bk'] >= 1 and (not r.pat or q['t'] < r.pat[0]['t'])]; t0 = pre[0]['t'] if pre else None
            if not r.started: bad.append((x, '시작하지 않는다')); continue
            if inr and pre: bad.append((x, '순간이동 없이 시작할 거리에서 순간이동했다'))
            if not inr and (t0 is None or r.pat[0]['t'] - t0 != API.BLINK_LEAD): bad.append((x, f'순간이동의 {API.BLINK_LEAD}틱째에 시작하지 않는다', t0 and r.pat[0]['t'] - t0))
            if not inr and r.pat[0]['pt'] == 0:
                q = r.at(6); want = API.SPOTS[p.pre][0]
                if q is None or not abs(q['d'] - want) < 1.2: bad.append((x, '도착한 거리', q and round(q['d'], 2), want))
            if r.hits != list(d['hits']): bad.append((x, r.hits))
            how.append((x, 'blink' if t0 is not None else 'walk', r.reach))
        ck(f'{key}: 1.5 ~ 14칸에서 같은 틱에 닿는다', not bad, bad); note(f'{key}: ' + ' · '.join(f'{x}칸 {"순간이동" if b == "blink" else "그대로"} → {q}' for x, b, q in how))
    w.errors()


# ===================================================================================================== 걷는 플레이어
def walk():
    w = World(); ways = {'뒤로': lambda w: w.walk(WALK), '오른쪽': lambda w: w.strafe(WALK), '왼쪽': lambda w: w.strafe(-WALK), '앞으로': lambda w: w.walk(-WALK)}
    for key in keys(HITTING):
        d = D[key]; miss, at = {}, []
        for name, f in ways.items():
            r = w.play(key, move=f, after=2, wait=2); got = r.hits
            if got != list(d['hits']): miss[name] = got
            at.append((name, fmt([(r.at(h) or r.rows[-1])['d'] for h in d['hits']])))
        if key == 'drop': note(f'{key}: 걸어서 벗어나는 쪽 {sorted(miss) or "없다"}')
        ck(f'{key}: 걸어서는 벗어나지 못한다', not miss or key == 'drop' and '앞으로' not in miss, miss); note(f'{key}: 타격할 때의 거리 ' + ' · '.join(f'{n} {q}' for n, q in at))
    w.errors()


# ===================================================================================================== 다 막는다
def freezes(r):
    """멈춘 틱이 시작한 패턴의 틱"""
    return [b['pt'] for a, b in zip(r.rows, r.rows[1:]) if b['hold'] and not a['hold']]


def open_ok(r, key, long=True):
    """-> 빈틈이 약속대로인가, 그 값"""
    p, o = API.PAT[key], r.opening()
    if o is None: return False, None
    ev = API.CLIPS[p.open][2]; ln = D[key]['op']; ln = (ln[1] if long else ln[0]) if isinstance(ln, tuple) else ln
    return o[0] == p.open and abs(o[1] - (ev['open'] + ln)) <= 1, (o, ev['open'] + ln)


def parry():
    w = World()
    for key in keys([k for k in HITTING if API.PAT[k].win in ('last', 'all')]):
        d = D[key]; n = len(d['hits']) + (d['shots']['n'] if d['shots'] else 0); r = w.play(key, perfect(key), shots='F' if d['shots'] else None)
        ck(f'{key}: 다 퍼펙트로 막힌다, 피해 0', r.hits == list(d['hits']) and all(e['parT'] == 3 for e in r.of('judge')) and len(r.of('judge')) == n and not any(e['v'] for e in r.of('lose')), (r.hits, [(e['pt'], e['parT'], e['src']) for e in r.of('judge')], [e['v'] for e in r.of('lose')]))
        notes = [int(e['n'].split('/')[1]) for e in r.of('snd') if e['n'].startswith('note/')]; ck(f'{key}: 음이 1 ~ {n} 로 이어진다', notes == list(range(1, n + 1)), notes)
        ok, got = open_ok(r, key); ck(f'{key}: 빈틈 {API.PAT[key].open} {d["op"]}틱', ok, got)
        ck(f'{key}: 막은 타마다(던진 창도) 세계가 다섯 틱 멎는다', freezes(r) == [e['pt'] for e in r.of('judge')] and sum(x['hold'] for x in r.rows) == 5 * n, (freezes(r), sum(x['hold'] for x in r.rows)))
        met = {e['pt'] for e in r.of('fx', 'burst')}; ck(f'{key}: 막힌 다음 틱에 쇠와 번개가 튄다', all(h + 1 in met or h in met for h in d['hits'][:-1]) and r.of('snd', 'strike'), sorted(met))
        z = r.rows[-1]; ck(f'{key}: 빈틈 뒤에 다시 쉰다', z['opn'] == 0 and z['pat'] == 0 and z['vis'] and not z['inv'], {k: z[k] for k in ('opn', 'pat', 'vis', 'inv')})
        note(f'{key}: 빈틈 {got}, 빈틈 동안의 거리 {fmt([min(x["d"] for x in r.rows if x["opn"]), max(x["d"] for x in r.rows if x["opn"])]) if any(x["opn"] for x in r.rows) else None}')
    w.errors()


# ===================================================================================================== 한 타씩 놓친다
def miss():
    w = World()
    for key in keys([k for k in HITTING if API.PAT[k].win in ('last', 'all')]):
        d, win = D[key], API.PAT[key].win; n = len(d['hits']); bad, fl = [], []
        for i in range(1, n + 1):
            r = w.play(key, perfect(key, skip=(i,)), after=3, shots='F' if d['shots'] else None, wait=2); o = r.opening(); want = win == 'last' and i != n
            if [e['parT'] == 3 for e in r.judged] != [j != i for j in range(1, n + 1)]: bad.append((i, '막은 타가 다르다', r.tiers))
            if (o is not None) != want: bad.append((i, '빈틈', o))
            if win == 'all': fl.append('flinch' in r.plays)
            lost = [e['v'] for e in r.of('lose', src='body') if e['v']]
            if lost != [lose(key)[i - 1]]: bad.append((i, '잃은 체력', lost, lose(key)[i - 1]))
        ck(f'{key}: 한 타를 놓치면 ' + ('마지막만 아니면 빈틈이 그대로 온다' if win == 'last' else '빈틈이 없다'), not bad, bad)
        if win == 'all': ck(f'{key}: 마지막이 퍼펙트인데 다는 아니면 움찔한다', fl == [True] * (n - 1) + [False], fl)
    w.errors()


# ===================================================================================================== 누르는 때
def tiers():
    for lv in LV:
        w = World(lv=lv); k = {2: 1, 3: 1, 4: -1}.get(lv, 0)          # 어려움 · 극한은 창이 1틱씩 좁고, 간고등어는 1틱씩 넓다
        want = [3] * (4 - k) + [2] * 3 + [1] * (4 - k * 0) + [0] * 3; want = want[:13]
        for key, i in (('tri', 0), ('drop', 0)):
            if ONLY and key not in ONLY: continue
            d = D[key]; h = d['hits'][i]; w.ready(START[key], wait=2); w.begin(key)
            for _ in range(200):
                if w.sc('#pat') == d['tid'] and w.sc('#pt') == h - 14: break
                w.face(); w.tick()
            sn = w.snap(); got, lost = [], []
            for lead in range(13):
                w.back(sn); n = len(w.ev)
                for _ in range(15): w.face(); pt = w.sc('#pt') + 1; w.tick(f=pt == h - lead)
                j = [e for e in w.ev[n:] if e['k'] == 'judge']; l = [e['v'] for e in w.ev[n:] if e['k'] == 'lose']; got.append(j[0]['parT'] if j else None); lost.append(l[0] if l else None)
            full_ = lose(key, lv)[i]; cut = {3: 0, 2: full_ // 5, 1: full_ // 2, 0: full_}
            ck(f'{key} · {LV[lv]}: 0 ~ 12틱 앞에 누르면 {"".join(map(str, want))}', got == want, got); ck(f'{key} · {LV[lv]}: 단계마다의 피해', all(b is not None and abs(b - cut[a]) <= 1 for a, b in zip(got, lost) if a is not None), (lost, cut))
        w.errors(f'{LV[lv]}: 모의기가 모르는 명령 · 없는 함수')


# ===================================================================================================== 닷지
def dodge():
    w = World()
    for key in keys([k for k in HITTING if API.PAT[k].win == 'dodge']):
        d = D[key]; hs = d['hits']; res = {}
        for name, plan in {'퍼펙트 닷지': {h - 1: 'S' for h in hs}, '막기': {h - 1: 'F' for h in hs}, '가만히': {}, **({'첫 번만 피함': {hs[0] - 1: 'S'}, '마지막만 피함': {hs[-1] - 1: 'S'}} if len(hs) > 1 else {})}.items(): res[name] = w.play(key, plan, after=3, wait=2)
        r = res['퍼펙트 닷지']; ok, got = open_ok(r, key, True); ck(f'{key}: 퍼펙트 닷지로 다 피하면 피해 0, 긴 빈틈 {d["op"][1]}틱', not any(r.lost) and ok, (r.lost, got, [(e['pt'], e['dodged'], e['pdg']) for e in r.judged]))
        for name in ('막기', '가만히'): r = res[name]; ck(f'{key}: {name} = 맞는다, 빈틈 없음', r.lost == lose(key) and r.opening() is None and all(e['np'] == 1 for e in r.judged), (r.lost, r.opening()))
        if len(hs) > 1:
            r = res['첫 번만 피함']; ck(f'{key}: 첫 번만 피하면 둘째에 맞고 빈틈이 없다', [bool(v) for v in r.lost] == [False, True] and r.opening() is None, (r.lost, r.opening())); r = res['마지막만 피함']; ok, got = open_ok(r, key, True); ck(f'{key}: 마지막만 피해도 긴 빈틈', [bool(v) for v in r.lost] == [True, False] and ok, (r.lost, got))
        # 일찍 뒤로 닷지: 보스의 타격에는 「퍼펙트가 아닌 닷지」 가 없다. 사거리를 벗어나면 짧은 빈틈, 아니면 맞는다
        far, near, bad = [], [], []
        for back in (False, True):
            for lead in range(4, 10):
                if len(hs) > 1 and hs[-1] - lead <= hs[-2]: continue
                r = w.play(key, act=lambda pt: dict(q=pt == hs[-1] - lead, keys='b'), move=(lambda w: w.walk(WALK) if w.sc('#kd', 'sk') != 1 else w.face()) if back else None, after=2, wait=2); hit = [e for e in r.judged if e['pt'] == hs[-1]]; o = r.opening()
                (near if hit else far).append((lead, '걸으며' if back else '서서'))
                if (o is not None) != (not hit) or not hit and not open_ok(r, key, False)[0]: bad.append((lead, back, bool(hit), o))
        ck(f'{key}: 일찍 닷지해 사거리를 벗어나면 짧은 빈틈 {d["op"][0]}틱, 벗어나지 못하면 맞고 빈틈이 없다', not bad, bad); note(f'{key}: 일찍(4 ~ 9틱 앞) 뒤로 닷지 {len(far) + len(near)}가지 가운데 벗어난 것 {far or "없다"}')
    for key in keys([k for k in HITTING if API.PAT[k].win in ('last', 'all')]):          # 이어 치는 패턴을 닷지로: 다시 쓸 수 있을 때마다
        d = D[key]; plan, last = {}, -99
        for h in d['hits']:
            if h - 1 - last >= 18: plan[h - 1] = 'S'; last = h - 1
        r = w.play(key, plan, after=3, wait=2); hit = {e['pt']: e['v'] for e in r.of('lose', src='body')}
        ck(f'{key}: 닷지로 {[t + 1 for t in plan]} 틱의 타를 피한다, 빈틈은 없다', not any(hit.get(t + 1) for t in plan) and (r.opening() is None), (hit, r.opening())); note(f'{key}: 닷지 {sorted(plan)} 틱 → 맞은 타 {[t for t, v in hit.items() if v]}')
    w.errors()


# ===================================================================================================== 평타를 맞히며
def hits():
    w = World()
    for key in keys(HITTING):
        d = D[key]; r = w.play(key, act=lambda pt: dict(lc=pt >= 0 and pt % 4 == 0), after=3, wait=2); deal = [e for e in r.of('dealt') if e['pat'] == r.tid]; hid = [e for e in deal if e['inv']]
        ck(f'{key}: 평타를 맞아도 끊기지 않고 같은 틱에 친다', r.hits == list(d['hits']) and r.plays.count(API.PAT[key].clip) == 1 and not r.of('play', 'stagger'), (r.hits, r.plays))
        ck(f'{key}: 감춰진 동안에는 피해를 입지 않는다', not any(e['v'] or e['bal'] for e in hid), [(e['pt'], e['v'], e['bal']) for e in hid if e['v'] or e['bal']])
        note(f'{key}: 넣은 평타 {len(deal)}번, 피해 {sum(e["v"] for e in deal)}, 균형 {sum(e["bal"] for e in deal)}, 감춰진 동안 {len(hid)}번')
    w.errors()


# ===================================================================================================== 욕심
def greed():
    w = World(); w.ready(2.4, wait=2); w.lock(False); sn0 = None
    def rest(rec=60): w.back(w.base); w.lock(False); w.sc('#rec', 'rdm', rec); w.place(2.4); w.sc('#gr', 'rdm', 0); w.tick()
    rest(); sn0 = w.snap(); tid = D['turn']['tid']; n, turned, wrong = 150, 0, []
    for i in range(n):
        w.back(sn0); w.s.erng.seed(i * 7919 + 13); random.seed(i); e0 = len(w.ev); h0, b0 = w.B('mhpC'), w.B('bal'); strike(w, 60, basic=1, step=3); w.tick(); r = w.rows[-1]
        if r['pat'] == tid or w.sc('#pat') == tid:
            turned += 1
            if w.B('mhpC') != h0 or w.B('bal') != b0 or r['pt'] != 0: wrong.append((i, h0 - w.B('mhpC'), b0 - w.B('bal'), r['pt']))
        elif w.B('mhpC') == h0: wrong.append((i, '흘려내지 않았는데 피해가 없다'))
    p = API.GREED['chance'] / 100; sd = math.sqrt(p * (1 - p) / n)
    ck(f'turn: 콤보의 넷째 타에 {API.GREED["chance"]} % 로 시작한다', abs(turned / n - p) < 3.2 * sd, (turned, n)); ck('turn: 흘려낸 타는 피해도 균형도 0, 같은 틱에 0틱', not wrong and turned > 0, wrong[:6]); note(f'turn: {turned}/{n} = {100 * turned / n:.0f} %')
    # 넷째 타가 아니면
    k = 0
    for i in range(24):
        w.back(sn0); w.s.erng.seed(i); random.seed(i); strike(w, 60, basic=1, step=i % 3); w.tick(); k += w.sc('#pat') == tid
    ck('turn: 첫째 ~ 셋째 타에는 나오지 않는다', k == 0, k)
    # 나오면 안 되는 때: 스무 번씩
    def tries(make, n):
        w.back(sn0); make(); w.s.erng.seed(1); sn = w.snap(); c = 0
        for i in range(n): w.back(sn); w.s.erng.seed(i * 31 + 5); random.seed(i); strike(w, 60, basic=1, step=3); w.tick(); c += w.sc('#pat') == tid
        return c
    def never(name, make): c = tries(make, 20); ck(f'turn: {name}에는 나오지 않는다', c == 0, c)
    def after(key, plan, clip):          # 패턴 뒤에 그 클립의 나머지를 보는 동안(빈틈은 닫혔고 #stg 가 남았다)
        w.play(key, plan, after=0, wait=2, limit=D[key]['hits'][-1] + 2); w.lock(False); w.sc('#gr', 'rdm', 0)
        for _ in range(80):
            if w.sc('#opn') == 0 and w.sc('#stg') > 1 and w.sc('#pat') == 0: break
            w.tick()
        assert w.sc('#stg') > 1 and w.sc('#ok') == cid(clip), (clip, w.sc('#stg'), w.sc('#ok'), w.rows[-1])
    def pat(): w.sc('#lock', 'rdm', 1); w.begin('tri'); w.run(5)
    def opening():
        w.play('tri', perfect('tri'), after=0, wait=2, limit=D['tri']['hits'][-1] + 14); assert w.sc('#opn') > 0, w.rows[-1]
    def blink(): w.test(98); w.lock(False); w.tick(); w.tick()
    def grog(): cut_groggy(w); w.run(6); assert w.B('grgT') > 0, w.rows[-1]
    def cool(): w.sc('#gr', 'rdm', API.GREED['cool'] - 1); w.tick()
    for name, f in (('패턴이 도는 중', pat), ('빈틈', opening), ('순간이동 중', blink), ('그로기', grog), (f'앞의 것에서 {API.GREED["cool"]}틱 안', cool), ('움찔하는 동안', lambda: after('pass', perfect('pass', skip=(1,)), 'flinch'))): never(name, f)
    c = tries(lambda: after('tri', perfect('tri'), API.PAT['tri'].open), 50); ck('turn: 빈틈이 닫히고 자세를 되찾는 동안에는 나온다', abs(c / 50 - p) < .23, (c, 50))
    # 다시 나올 수 있게 되는 때
    w.back(sn0); got = False
    for i in range(40):
        w.back(sn0); w.s.erng.seed(i); random.seed(i); strike(w, 60, basic=1, step=3); w.tick()
        if w.sc('#pat') == tid: got = True; break
    ck('turn: 나온 뒤에 다시 셈이 시작한다', got and API.GREED['cool'] - 2 <= w.sc('#gr') <= API.GREED['cool'] + 1, (got, w.sc('#gr')))
    r = w.play('turn', perfect('turn'), dist=2.4); ck('turn: 두 번을 막으면 빈틈', open_ok(r, 'turn')[0] and r.hits == list(D['turn']['hits']), (r.hits, r.opening()))
    w.errors()


for part in PARTS: globals()[part]()
done()
