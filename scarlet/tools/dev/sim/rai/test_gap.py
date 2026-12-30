"""test_gap.py: 막을 수 있는 공격을 이론상 모두 퍼펙트로 막을 수 있는가. 두 보스, 난이도 다섯.

    python3 -B test_gap.py <팩> [table] [p1] [p2] [p3[:난이도,…]]

퍼펙트로 막으면 세계가 다섯 틱(STOP) 멎으므로 다음 타는 패링의 쿨타임(#parGap, 열 틱)보다 일찍 오지 않는다. 막지 못했을 때의 가장 짧은 사이는 LEAST 다. 라이덴의 북은 막든 맞든 다섯 틱 멎는다(lib2 의 EVEN).
헛누른 F 뒤의 타는 그 F 의 창이 막거나, 쿨타임이 먼저 끝난다(sk/test_keys.py 의 chain).
table         약속표에서: 패턴마다 이웃한 두 타의 사이를 난이도의 빠르기(#qk opt)로 도는 진짜 틱으로 센다. 던지는 창은 던지는 틱으로, 홍련의 연격은 치는 틱으로. 마지막 창이 수명을 다해 닿을 때와 이어지는 타의 사이도
p1 · p2 · p3  라이덴의 패턴마다 끝까지 돌려 실제로 닿은 틱의 사이를 잰다(보통 · 극한의 빠르기): 서서, 다가가며, 물러나며, 옆으로 걸으며, 그리고 다 퍼펙트로 막으며. 창을 던지는 패턴은 멀리서 물러날 때와 마지막 창에서 닷지할 때도. p3 은 봉인이 풀린 뒤의 한 번과 시계의 세 바퀴까지, 다섯 난이도에서(p3:easy,hard 처럼 고를 수 있다)"""
from lib import *  # noqa: F401,F403
PARTS, ONLY = parts(('table', 'p1', 'p2', 'p3'))
SPEED = {'극한': (3, 21), '보통': (1, 10)}
STOP, LEAST = 5, {10: 8, 21: 7}          # 퍼펙트 패링에 세계가 멎는 틱 · 멈춤이 없을 때의 가장 짧은 사이(난이도의 빠르기마다)


def real(t, q):
    """패턴의 틱 t 를 지나는 진짜 틱: 한 진짜 틱에 한 걸음, 남는 q % 가 쌓이면 두 걸음"""
    r = 0
    while r + r * q // 100 < t: r += 1
    return r


def narrow(ts, q): r = [real(t, q) for t in sorted(set(ts))]; return min((b - a for a, b in zip(r, r[1:])), default=99)


def table():
    from mboss_raiden import api2 as A2, api3 as A3
    from mboss_scarlet import api as HR
    rows = {}
    for p in API.PATTERNS: rows[f'라이덴 1 {p.key}'] = [API.ev(h.clip, h.event) for h in API.HITS[p.key] if h.mode == 'F'] + [API.ev(p.clip, f't{i + 1}') for i in range(API.SHOTS[p.key]['n'] if p.key in API.SHOTS else 0)]
    for p in A2.PATTERNS2: rows[f'라이덴 2 {p.key}'] = [A2.ev(h.clip, h.event) for h in A2.HITS2[p.key] if h.mode == 'F'] + [A2.ev(p.clip, f't{i + 1}') for i in range(A2.SHOTS2[p.key]['n'] if p.key in A2.SHOTS2 else 0)]
    for p in A3.PATTERNS3: rows[f'라이덴 3 {p.key}'] = [A3.ev(h.clip, h.event) for h in A3.HITS3[p.key] if h.mode == 'F']
    for k, hits in HR.HITS.items():
        if k in ('a8', 'a13'): continue          # 연격은 한 타짜리 클립을 이어 튼다: 치는 틱은 아래에서
        for ph in (1, 2): rows[f'홍련 {ph} {k}'] = [HR.ev(h[0], h[1]) + (HR.Q_AIR_T0 if k == 'q' and h[0] == 'q_air' else 0) for i, h in enumerate(hits) if h[-1] == 'P' and HR.HIT_PH.get(k, {}).get(i, ph) == ph]
    rows.update({'홍련 연격 1': list(HR.G1_STRIKES), '홍련 연격 2': list(HR.G2_STRIKES)})
    for who, A, shots, hit in (('라이덴 1', API, API.SHOTS, lambda k: API.hit_ticks(k)[0]), ('라이덴 2', A2, A2.SHOTS2, lambda k: A2.ev(A2.PAT2[k].clip, 'h1'))):
        for k, s in shots.items(): rows[f'{who} {k}: 가장 늦게 닿는 창'] = [A.ev(k if A is API else A2.PAT2[k].clip, f't{s["n"]}') + s['life'] + 1, hit(k)]
    ck('표를 다 읽었다: 라이덴의 세 페이즈, 홍련의 두 페이즈와 연격 둘', len(rows) >= 11 + 10 + 21 + 30 and sum(len(ts) >= 2 for ts in rows.values()) >= 40, (len(rows), sum(len(ts) >= 2 for ts in rows.values())))
    for lv in range(5):
        w = World(lv=lv, pace=True, light=True); gap, q = w.sc('#parGap', 'tmp'), w.sc('#qk', 'opt'); low = {k: narrow(ts, q) for k, ts in rows.items() if k.split()[-1] not in A2.RHYTHM}; beat = {k: min(A2.beat(b - a, q) for a, b in zip(ts, ts[1:])) for k, ts in rows.items() if k.split()[-1] in A2.RHYTHM}
        ck(f'난이도 {lv}(빠르기 +{q} %): 쿨타임은 열 틱이고, 퍼펙트로 막으면 막을 수 있는 다음 타가 그보다 일찍 오는 곳이 없다', gap == 10 and STOP + min(low.values()) >= gap and not {k: v for k, v in low.items() if v + STOP < gap}, {k: v for k, v in low.items() if v + STOP < gap}); ck(f'난이도 {lv}: 막지 못했을 때도 두 타의 사이가 {LEAST[q]}틱보다 짧은 곳이 없다', min(low.values()) >= LEAST[q], {k: v for k, v in low.items() if v < LEAST[q]})
        ck(f'난이도 {lv}: 라이덴의 북 다섯은 막든 맞든 박과 박 사이가 쿨타임보다 짧지 않다', len(beat) == 5 and min(beat.values()) >= gap, beat)
        a, b = w.sc('#parW1', 'tmp'), w.sc('#parW3', 'tmp'); ck(f'난이도 {lv}: 퍼펙트의 창({b}틱)은 쿨타임보다 짧고, 쿨타임은 막기의 창({a}틱)보다 길지 않다', 0 < b < gap <= a, (b, gap, a)); note(f'난이도 {lv}: 가장 짧은 사이 {min(low.values())}틱: ' + ' · '.join(k for k, v in low.items() if v == min(low.values())))


def last(key):
    """창을 던지는 패턴의 마지막 창이 떠나는 틱(아니면 0)"""
    from mboss_raiden import api2 as A2
    return API.ev(key, f't{API.SHOTS[key]["n"]}') if key in API.SHOTS else A2.ev(A2.PAT2[key].clip, f't{A2.SHOTS2[key]["n"]}') if key in A2.SHOTS2 else 0


def near(w):
    """던진 창이 두 걸음(1.8칸씩) 안까지 왔거나 다음 틱에 치는가: 난이도의 빠르기로 한 틱에 두 걸음을 갈 때도 늦지 않게 누른다"""
    return w.coming('proj') or any(e.alive and PROJ.FLY in e.tags and PROJ.DONE not in e.tags and math.dist((e.pos[0], e.pos[2]), (w.av.pos[0], w.av.pos[2])) < 3.7 for e in w.s.ents)


def played(name, world, keys, guard, speed=SPEED):
    """패턴마다 네 가지로 걸으며, 그리고 다 막으며 끝까지: 실제로 친 판정(막을 수 있는 것)의 틱 사이"""
    from mboss_raiden import api2 as A2
    ways = {'서서': None, '다가가며': lambda w: w.walk(-WALK), '물러나며': lambda w: w.walk(WALK), '옆으로': lambda w: w.strafe(WALK)}
    for what, (lv, q) in speed.items():
        w = world(lv=lv, pace=True); gap, low, met, n, m = w.sc('#parGap', 'tmp'), {}, {}, 0, 0
        for key in keys:
            more = {f'{d}칸 밖에서 물러나며': (ways['물러나며'], {'dist': d}) for d in (16, 20, 24)} | {f'물러나다 마지막 창의 {k}틱 뒤에 닷지': (ways['물러나며'], {'plan': {last(key) + k: 'S'}}) for k in (1, 4, 7)} if last(key) else {}
            for way_, (f, how) in {**{k: (f, {}) for k, f in ways.items()}, **more}.items():
                r = w.play(key, move=f, after=2, wait=2, **how); ts = sorted({e['t'] for e in r.of('judge') if not e['np']}); n += len(ts)
                for a, b in zip(ts, ts[1:]):
                    if b - a < low.get(key, (99,))[0]: low[key] = (b - a, way_, a - r.rows[0]['t'])
                w.P('curHealth', HPMAX)
            r = w.play(key, guard(key), after=2, wait=2, act=(lambda pt: {'f': True} if near(w) else {}) if last(key) else None); js = [e for e in r.of('judge') if not e['np']]; m += len(js); ts = sorted({e['t'] for e in js}); w.P('curHealth', HPMAX)
            if not all(e['parT'] == 3 for e in js) or any(b - a < gap for a, b in zip(ts, ts[1:])): met[key] = ([e['parT'] for e in js], [b - a for a, b in zip(ts, ts[1:])])
        bad = {k: v for k, v in low.items() if v[0] < (gap if k in A2.RHYTHM else LEAST[q])}; ck(f'{name} · {what}: 실제로 닿은 두 타의 사이가 {LEAST[q]}틱보다(북은 {gap}틱보다) 짧은 곳이 없다({n}타)', n > 2 * len(keys) and not bad, bad); ck(f'{name} · {what}: 막을 수 있는 {m}타를 다 퍼펙트로 막고, 그때의 사이는 패링의 쿨타임 {gap}틱보다 짧지 않다', m > len(keys) and not met, met); note(f'{name} · {what}: ' + ' · '.join(f'{k} {v[0]}' for k, v in low.items())); w.errors()


def p1(): played('1페이즈', World, KEYS, perfect)


def p2():
    from lib2 import World2, K2, perfect2
    played('2페이즈', World2, [k for k in K2 if k != 'rings'], perfect2)


def p3():
    from lib3 import World3, K3, perfect3
    levels = {'쉬움': (0, 10), '보통': (1, 10), '어려움': (2, 10), '극한': (3, 21), '간고등어': (4, 10)}; names = dict(zip(('easy', 'normal', 'hard', 'extreme', 'fish'), levels)); played('3페이즈', World3, [k for k in K3 if k != 'caught'], perfect3, {k: levels[k] for k in ([names[x] for x in ONLY] if ONLY else levels)})


for part in PARTS: globals()[part]()
done()
