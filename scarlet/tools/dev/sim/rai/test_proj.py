"""test_proj.py: 날아가는 번개 창(cast)과 바닥을 달리는 번개(wave). 기대하는 값은 SHOTS · LINES 의 수로 셈한 기하이다.

    python3 -B test_proj.py <팩> [부분 …]

lance   생기는 틱과 자리 · 던지는 틱 · 빠르기 · 닿는 틱 · 세기: 서서 · 걸어서 · 막아서 · 피해서. 빗나간 창은 life 틱이나 경기장의 끝에서 사라진다
line    떠나는 자리 · 방향 · 빠르기 · 길이, 막을 수 없다, 닷지로 피한다, 한 번에 한 번만 맞는다
gap     갈래 사이: 바닥의 자리마다 맞는가가 기하(half + 아바타의 .3)와 같은가, 시작할 거리(rng) 안에서 틈에 설 수 있는가, 걸어서 틈으로 갈 수 있는가
clear   던진 뒤 · 달리는 동안 끊는 길마다 모두 사라지고 그 뒤에 맞지 않는다
"""
from lib import *  # noqa: F401,F403

NAMES = ('lance', 'line', 'gap', 'clear')
PARTS, ONLY = parts(NAMES)
S, W = API.SHOTS['cast'], API.LINES['wave']; AV = .3                                    # 아바타의 반너비: 판정은 몸의 둘레로 잰다
FAN = [(API.ev('wave', e), a) for e, a in W['fan'].items()]; T_ = [API.ev('cast', f't{i + 1}') for i in range(S['n'])]; F_ = [API.ev('cast', f'f{i + 1}') for i in range(S['n'])]


def lances(w): return {i: [e for e in w.s.ents if e.alive and f'{PROJ.LANCE}{i}' in e.tags] for i in range(S['n'])}          # 창마다 표식 하나
def pictures(w, i): return [e for e in w.s.ents if e.alive and f'{API.LANCE_TAG}{i}' in e.tags]          # 그 그림
def middle(es): return tuple(sum(e.pos[k] for e in es) / len(es) for k in range(3))


# ===================================================================================================== 번개 창
def track(w, key='cast', **k):
    """cast 를 돌리며 틱마다 창의 자리를 적는다 -> (Run, {창: [(틱, 자리)]}). apart = 그림이 표식에서 떨어진 가장 먼 거리"""
    path = {i: [] for i in range(S['n'])}; move = k.pop('move', None); track.apart = 0
    def see(w):
        for i, es in lances(w).items():
            if es:
                path[i].append((w.s.t, middle(es))); pic = pictures(w, i)
                if API.fx('lance', i=i): track.apart = max(track.apart, max((math.dist(e.pos, es[0].pos) for e in pic), default=9))
        (move or (lambda w: w.face()))(w)
    r = w.play(key, move=see, **k); return r, path


def lance():
    w = World(); dmg = hp_of(S['dmg']); d0 = START['cast']; r, path = track(w, after=20); t0 = r.t0
    made = [r.ticks('fx', 'lance')]; ck(f'창이 생기는 틱 {F_}', not API.fx('lance', i=0) or sorted(made[0]) == F_, made); ck(f'창 {S["n"]}개가 저마다 선다', all(path.values()), {k: len(v) for k, v in path.items()})
    if not all(path.values()): return w.errors()
    at = {i: {t - t0: p for t, p in ps} for i, ps in path.items()}; bad = []          # 다음 틱이 시작하기 전에 본 것 = 그 틱이 끝난 자리
    for i, ps in at.items():
        for t in range(F_[i], T_[i]):
            a, q = S['at'][i], r.at(t); f = way(q['yaw']); want = (q['pos'][0] + f[1] * a[0] + f[0] * a[2], 201 + a[1], q['pos'][1] - f[0] * a[0] + f[1] * a[2])          # ^왼 ^위 ^앞
            if t not in ps or math.dist(ps[t], want) > .12: bad.append((i, t, t in ps and fmt(ps[t]), fmt(want)))
    ck('떠 있는 동안 라이덴의 둘레 정해진 곳에 있다, 그림은 표식과 함께 간다', not bad and track.apart < .31, (bad[:4], track.apart))
    star = [(e['pt'], e['pos']) for e in r.of('star') if e['pt'] in T_]; ck(f'금빛 별은 던지는 틱 {T_} 에 그 창에 뜬다', [t for t, _ in star] == T_ and all(math.dist(p, at[i].get(t, p)) < 2.2 for i, (t, p) in enumerate(star)), [(t, fmt(p)) for t, p in star])
    speed = {i: [round(math.dist(ps[t], ps[t + 1]), 2) for t in sorted(ps) if t >= T_[i] and t + 1 in ps] for i, ps in at.items()}; ck(f'한 틱에 {S["speed"]}칸씩 곧게 난다', all(v and all(abs(x - S['speed']) < .06 for x in v[:-1]) for v in speed.values()), speed)
    fly = [e for e in r.flown]; when = [e['t'] - t0 for e in fly]; ck(f'가만히 서 있으면 셋 다 한 번씩 맞는다: {dmg}씩', [e['v'] for e in r.of('lose', src='proj')] == [dmg] * S['n'], ([e['v'] for e in r.of('lose', src='proj')], when))
    ck('던진 뒤 3 ~ 8틱에 닿는다(창마다 같은 만큼)', len(when) == S['n'] and all(3 <= a - b <= 8 for a, b in zip(when, T_)) and max(a - b for a, b in zip(when, T_)) - min(a - b for a, b in zip(when, T_)) <= 1, [a - b for a, b in zip(when, T_)]); note(f'{d0}칸에서 던진 뒤 {[a - b for a, b in zip(when, T_)]}틱에 닿는다: 별에서 닿기까지 그만큼이다')
    e = [x for x in r.of('hz', src='proj')]; ck('판정은 창마다 하나, 막을 수 있고 밀지 않는다', len(e) == S['n'] and all((x['np'], x['kb'], x['tell'], x['st']) == (0, S['kb'], 1, 0) for x in e), [(x['np'], x['kb'], x['tell'], x['st']) for x in e])
    # 막기 · 피하기 · 걷기
    r = w.play('cast', shots='F', after=5, wait=2); j = r.flown; ck('창 셋을 퍼펙트로 막는다: 피해 0, 음 1 ~ 3, 창이 흩어진다', [q['parT'] for q in j] == [3] * S['n'] and not any(q['v'] for q in r.of('lose', src='proj')) and [e['n'] for e in r.of('snd') if e['n'].startswith('note/')] == [f'note/{i}' for i in range(1, S['n'] + 1)] and (not API.fx('lance_hit') or len(r.of('fx', 'lance_hit')) >= S['n']) and not any(lances(w).values()), ([q['parT'] for q in j], [e['n'] for e in r.of('snd') if e['n'].startswith('note/')], len(r.of('fx', 'lance_hit'))))
    bl = [x['bal'] for x in r.rows]; ck('퍼펙트로 막은 창마다 균형치 한 칸', bl[0] - bl[-1] == S['n'], (bl[0], bl[-1]))
    # 물러나며 막으면 셋째는 순간이동으로 몸이 감춰진 뒤에 닿는다: 그 창도 막은 것으로 센다
    for k in (1, .8, .6, .4, 1.2, 1.4):          # 셋째가 감춰진 틱에 닿는 빠르기를 찾는다(퍼펙트마다 다섯 틱씩 멎으므로 걸음에 따라 다르다)
        r2 = w.play('cast', shots='F', after=5, wait=2, move=lambda w: w.walk(WALK * k)); j2 = r2.flown; b2 = [x['bal'] for x in r2.rows]
        if any(x['gone'] and q['t'] == x['t'] for q in j2 for x in r2.rows): break
    ck('물러나며 막아 몸이 감춰진 뒤에 닿은 창도 한 칸', len(j2) == S['n'] and all(q['parT'] == 3 for q in j2) and b2[0] - b2[-1] == S['n'] and any(x['gone'] and q['t'] == x['t'] for q in j2 for x in r2.rows), (b2[0], b2[-1], [(q['t'] - r2.t0, q['parT']) for q in j2], [x['t'] - r2.t0 for x in r2.rows if x['gone']][:3]))
    ck('창을 다 막아도 마지막 베기를 못 막으면 빈틈이 없다', r.opening() is None and r.lost == lose('cast'), (r.opening(), r.lost))
    r = w.play('cast', {D['cast']['hits'][0] - 1: 'F'}, after=5, wait=2); ck('창을 다 맞아도 마지막 베기를 퍼펙트로 막으면 빈틈', r.opening() is not None, r.opening())
    out = {}
    for name, kw in {'오른쪽으로 걷기': dict(move=lambda w: w.strafe(WALK)), '왼쪽으로 걷기': dict(move=lambda w: w.strafe(-WALK)), '뒤로 걷기': dict(move=lambda w: w.walk(WALK)), '앞으로 걷기': dict(move=lambda w: w.walk(-WALK))}.items():
        r = w.play('cast', after=0, wait=2, **kw); out[name] = len([q for q in r.of('lose', src='proj') if q['v']])
    ck('걸어서는 창을 피하지 못한다', all(v == S['n'] for v in out.values()), out); note('걸으며 맞는 창의 수', out)
    r = w.play('cast', shots='S', after=0, wait=2); got = [(q['dodged'], q['pdg']) for q in r.flown]; ck('닷지로 피한다(닿기 직전)', len(got) >= 1 and not any(q['v'] for q in r.of('lose', src='proj')[:1]), (got, [q['v'] for q in r.of('lose', src='proj')]))
    side = {}
    for keys in ('l', 'r'):          # 던진 뒤 옆으로 구르기: 첫 창과 셋째 창(닷지의 쉬는 틱 때문에 하나 걸러)
        k = [0]
        def act(pt): return dict(q=pt in (T_[0] + 2, T_[2] + 2), keys=keys)
        r = w.play('cast', act=act, after=0, wait=2); side[keys] = [(e['t'] - r.t0, e['v']) for e in r.of('lose', src='proj')]
    ck('던진 뒤에 옆으로 구르면 그 창은 맞지 않는다', all(sum(v > 0 for _, v in q) <= 1 for q in side.values()), side)
    # 빗나간 창: 멀리 비켜 선다
    base = w.play('cast', at={T_[-1] + 1: lambda w: w.put(w.av.pos[0] + 6, w.av.pos[2])}, after=0, wait=2); r, path = track(w, at={t + 1: (lambda w: w.put(w.av.pos[0] + (5 if w.av.pos[0] < MID[0] + 3 else -5), w.av.pos[2])) for t in T_}, after=30, wait=2)
    t0 = r.t0; life = {i: max(t for t, _ in ps) - t0 - T_[i] for i, ps in path.items() if ps}; ck(f'빗나간 창은 {S["life"]}틱 안에, 경기장 안에서 사라진다', all(v <= S['life'] + 1 for v in life.values()) and all(off(p[0], p[2]) <= API.WALK + S['speed'] + .5 for ps in path.values() for _, p in ps), (life, max(off(p[0], p[2]) for ps in path.values() for _, p in ps)))
    ck('남은 것이 없다', not w.left(fx=False) and w.sc('#pj') == 0 and not any(lances(w).values()), w.left()); w.errors()


# ===================================================================================================== 바닥을 달리는 번개
def geo(her, yaw, fan, at):
    """(가장 가까운 갈래까지의 거리 - (half + 아바타), 그 갈래를 따라 잰 거리)"""
    best = None
    for a in fan:
        f = way(yaw + a); x, z = at[0] - her[0], at[1] - her[1]; along, side = x * f[0] + z * f[1], abs(x * f[1] - z * f[0]); e = side - W['half'] - AV
        if W['from'] - AV <= along <= W['from'] + W['len'] + AV and (best is None or e < best[0]): best = (e, along)
    return best or (9.0, 99.0)


def heads(w): return [(e.id, k, tuple(e.pos), e.rot[0]) for e in w.s.ents if e.alive for k in range(1, len(FAN) + 1) if f'{PROJ.LINE_T}{k}' in e.tags]          # 달리는 번개의 머리


def line():
    w = World(); run = {}
    def see(w): w.face(); [run.setdefault((k, i), []).append((w.s.t, p, y)) for i, k, p, y in heads(w)]
    r = w.play('wave', move=see, after=20); dmg = hp_of(W['dmg']); bad, spd, dirs = [], [], {}
    for (k, _), h in run.items():
        t, fan = FAN[k - 1]; q = r.at(t); h = [(a - r.t0, math.dist((p[0], p[2]), q['pos']), y) for a, p, y in h]; a = round(wrap(h[0][2] - q['yaw'])); dirs.setdefault(k, []).append(a); step = [c[1] - b[1] for b, c in zip(h, h[1:])]; spd += step[:-1]
        if h[0][0] != t or abs(h[0][1] - W['from']) > .1: bad.append((t, a, '떠나는 틱과 자리', h[0][:2]))
        if not W['len'] - W['speed'] - .1 <= h[-1][1] - W['from'] + W['speed'] <= W['len'] + W['speed'] + .1: bad.append((t, a, '길이', h[-1][:2]))
        if any(abs(wrap(x[2] - h[0][2])) > .5 for x in h): bad.append((t, a, '곧게 가지 않는다'))
    ck(f'떠나는 틱 {[t for t, _ in FAN]}, 갈래 {[a for _, a in FAN]}도, 라이덴의 앞 {W["from"]}칸에서, 길이 {W["len"]}칸', {k: sorted(v) for k, v in dirs.items()} == {k: sorted(a) for k, (_, a) in enumerate(FAN, 1)} and not bad, (dirs, bad[:4])); ck(f'한 틱에 {W["speed"]}칸', spd and all(abs(x - W['speed']) < .03 for x in spd), sorted(set(fmt(spd))))
    if API.fx('run'): fx_ = r.of('fx', 'run'); near = [min(math.dist((e['pos'][0], e['pos'][2]), (p[0], p[2])) for h in run.values() for a, p, y in h if abs(a - e['t']) <= 1) if any(abs(a - e['t']) <= 1 for h in run.values() for a, p, y in h) else 9 for e in fx_]; ck('머리가 지나는 자리마다 번개를 그린다', len(fx_) >= sum(len(h) for h in run.values()) - len(run) and max(near, default=9) < 1.3, (len(fx_), max(near, default=9)))
    lost = [(e['pt'], e['v']) for e in r.of('lose')]; d0 = r.at(FAN[0][0])['d']; arr = FAN[0][0] + (d0 - W['from'] - AV) / W['speed']; ck(f'가만히 서 있으면 첫 번의 가운데 갈래에 한 번 맞고({dmg}), 둘째는 양옆으로 지나간다', [v for _, v in lost] == [dmg], lost)
    ck(f'번개의 머리가 지나가는 틱에 맞는다({d0:.1f}칸)', lost and abs(lost[0][0] - arr) <= 1.6, (lost, round(arr, 1))); e = r.of('hz', src='proj'); ck('막을 수 없고 끝에서 민다', e and all((x['np'], x['kb'], x['tell']) == (1, W['kb'], 1) for x in e), [(x['np'], x['kb'], x['tell']) for x in e])
    r = w.play('wave', shots='F', after=0, wait=2); ck('막기는 듣지 않는다', [e['v'] for e in r.of('lose')] == [dmg], [(e['pt'], e['v']) for e in r.of('lose')]); r = w.play('wave', shots='S', after=0, wait=2); ck('닷지로 피한다', not any(e['v'] for e in r.of('lose')) and r.of('judge'), [(e['pt'], e['dodged'], e['v']) for e in r.of('judge') if 'v' in e] or [(e['pt'], e['v']) for e in r.of('lose')])
    near = {}
    for x in (2.0, 3.0): r = w.play('wave', dist=5.6, at={FAN[0][0] - 1: lambda w, x=x: w.place(x)}, after=0, wait=2, move=lambda w: w.face()); near[x] = [(e['pt'], e['v']) for e in r.of('lose')]
    ck('갈래가 겹치는 가까운 자리에서도 한 번에 한 번만 맞는다', all(len([1 for t, v in q if v and t < FAN[1][0]]) <= 1 for q in near.values()), near); ck('라이덴은 땅의 번개가 달리는 동안 다음 것을 하지 않고, 끝나면 남은 것이 없다', not w.left(fx=False) and w.sc('#pj') == 0, w.left()); w.errors()


def gap():
    w = World(); bad, edge_, n = [], 0, 0
    for k, (t, fan) in enumerate(FAN):
        w.ready(START['wave'], wait=2); w.begin('wave')
        while w.sc('#pt') < t - 1 or w.sc('#pat') != D['wave']['tid']: w.face(); w.tick()
        sn = w.snap(); her, yaw = w.rows[-1]['pos'], w.rows[-1]['yaw']
        for d in (3.0, 4.5, 5.5, 6.5, 7.5, 9.0, 11.0, 14.0, 17.5):
            for a in range(-35, 36, 5):
                f = way(yaw + a); at = (her[0] + f[0] * d, her[1] + f[1] * d); m, along = geo(her, yaw, fan, at)
                if abs(m) < .1 or abs(d - W['from'] - W['len']) < 1.2 or off(*at) > RING: edge_ += 1; continue          # 금 위의 자리는 어느 쪽이어도 좋다
                w.back(sn); w.put(*at); e0 = len(w.ev)
                for _ in range(int((d - W['from']) / W['speed']) + 5): w.tick()
                got = [e['v'] for e in w.ev[e0:] if e['k'] == 'lose' and e['v']]; n += 1
                if bool(got) != (m < 0) or len(got) > 1: bad.append((t, d, a, round(m, 2), got))
    ck(f'바닥의 {n}자리에서 맞는가가 기하와 같다(갈래에서 {W["half"]} + {AV}칸 안)', not bad, (len(bad), bad[:6]))
    # 틈: 갈래 사이의 한가운데. 어디서 시작하든 번개가 떠나는 때의 거리에서 잰다(그녀는 던지기 앞에 물러난다)
    room = lambda fan, d: round(d * math.sin(math.radians(min(b - a for a, b in zip(fan, fan[1:])) / 2)) - W['half'] - AV, 2); lo, hi = API.PAT['wave'].rng; real = {}          # noqa: E731
    for d in (2.6, lo, (lo + hi) / 2, hi, 13.0): r = w.play('wave', dist=d, after=0, wait=2); real[d] = [(round(r.at(t)['d'], 1), room(fan, r.at(t)['d'])) for t, fan in FAN]
    ck(f'어디서 시작하든(2.6 ~ 13칸) 번개가 떠날 때 갈래 사이에 설 수 있다', all(v > 0 for q in real.values() for _, v in q), real); note('떠날 때의 거리와 틈의 여유(한가운데에서 한쪽으로 비켜도 되는 칸): ' + ' · '.join(f'{d}칸에서 시작 → ' + ', '.join(f'{a}칸 {v:+.2f}' for a, v in q) for d, q in real.items()))
    note('거리마다의 여유(첫 번): ' + ' · '.join(f'{d}칸 {room(FAN[0][1], d):+.2f}' for d in (5.5, 6.0, 6.5, 7.0, 7.5, 8.5, 10.0)))
    # 걸어서: T 틱에 옆으로 걷기 시작해 x 칸에서 선다
    tab, ok = {}, 0
    for T in (6, 9, 12, 14, 16):
        for x in (.9, 1.1, 1.3, 1.5, 1.8, 99.0):
            moved = [0.0]
            def step(w, T=T, x=x, moved=moved):
                pt = w.sc('#pt') if w.sc('#pat') == D['wave']['tid'] else -1
                if pt >= T and moved[0] < x: s = min(WALK, x - moved[0]); moved[0] += s; w.strafe(s)
                else: w.face()
            r = w.play('wave', move=step, after=0, wait=2); lost = [e['pt'] for e in r.of('lose') if e['v']]; tab[T, x] = lost
    free = [k for k, v in tab.items() if not v]; ck('걸어서 두 번을 모두 피하는 길이 있다', bool(free), tab); note(f'걸어서 다 피한 (시작한 틱, 옮긴 칸): {free} / {len(tab)}'); note('쉬지 않고 옆으로 걷기: ' + ' · '.join(f'{T}틱부터 → {tab[T, 99.0] or "안 맞음"}' for T in (6, 9, 12, 14, 16))); w.errors()


# ===================================================================================================== 끊기
def clear():
    w = World()
    for key, ts in (('cast', (T_[0] - 3, T_[0] + 2, T_[1] + 2, T_[2] + 3)), ('wave', (FAN[0][0] + 3, FAN[1][0] + 4, FAN[1][0] + 9))):
        w.ready(START[key], wait=2); w.begin(key); sns = []
        for _ in range(120):
            pt = w.sc('#pt') if w.sc('#pat') == D[key]['tid'] else -1
            if pt in ts: sns.append((pt, w.snap()))
            w.face(); w.tick()
        for name, f in {**STAY, **GONE}.items():
            bad = []
            for pt, sn in sns:
                w.back(sn); had = bool(w.shots()) or w.sc('#pj') > 0; w.put(*(w.av.pos[0] + 9, w.av.pos[2])); f(w); w.tick(); left = [e for e in w.hers() if not e.tags & {API.TAGS['fx'], API.TAGS['trail']}] + w.shots(); pj = w.sc('#pj'); n = len(w.ev); w.put(w.av.pos[0] - 9, w.av.pos[2])
                if not had: bad.append((pt, '날아가는 것이 없다'))
                if left or pj: bad.append((pt, [sorted(e.tags)[:3] for e in left[:2]], pj))
                for _ in range(14): w.tick()
                j = [e for e in w.ev[n:] if e['k'] == 'judge' and e['src'] == 'proj']
                if j: bad.append((pt, '끊은 뒤에 맞았다', len(j)))
            ck(f'{key} · {name}: 모두 사라지고 그 뒤에 맞지 않는다', len(sns) == len(ts) and not bad, bad)
    w.errors()


for part in PARTS: globals()[part]()
done()
