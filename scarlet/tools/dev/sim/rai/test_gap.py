"""test_gap.py: 막을 수 있는 공격과 공격의 사이는 패링의 쿨타임(player/def/press 의 #parGap)보다 짧지 않다. 두 보스, 난이도 다섯.

    python3 -B test_gap.py <팩> [table] [p1] [p2] [p3]

그래서 이론상 모든 공격을 퍼펙트로 막을 수 있다: 앞 타를 막은 F 는 바로 다시 눌리고, 헛누른 F 의 쿨타임도 다음 타 앞에서 끝난다.
table         약속표에서: 패턴마다 이웃한 두 타의 사이를 난이도의 빠르기(#qk opt)로 도는 진짜 틱으로 센다. 던지는 창은 던지는 틱으로, 홍련의 연격은 치는 틱으로. 마지막 창이 수명을 다해 닿을 때와 이어지는 타의 사이도 센다
p1 · p2 · p3  라이덴의 패턴마다 끝까지 돌려 실제로 닿은 틱의 사이를 잰다(보통 · 극한의 빠르기): 서서, 다가가며, 물러나며, 옆으로 걸으며. 창을 던지는 패턴은 멀리서 물러날 때와 마지막 창에서 뒤로 닷지할 때도 잰다"""
from lib import *  # noqa: F401,F403
PARTS, _ = parts(('table', 'p1', 'p2', 'p3'))
SPEED = {'극한': (3, 21), '보통': (1, 10)}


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
    ck('표를 다 읽었다: 라이덴의 세 페이즈, 홍련의 두 페이즈와 연격 둘', len(rows) >= 11 + 10 + 20 + 30 and sum(len(ts) >= 2 for ts in rows.values()) >= 40, (len(rows), sum(len(ts) >= 2 for ts in rows.values())))
    for lv in range(5):
        w = World(lv=lv, pace=True, light=True); gap, q = w.sc('#parGap', 'tmp'), w.sc('#qk', 'opt'); low = {k: narrow(ts, q) for k, ts in rows.items()}
        ck(f'난이도 {lv}(빠르기 +{q} %): 막을 수 있는 두 타의 사이가 패링의 쿨타임 {gap}틱보다 짧은 곳이 없다', gap >= 7 and not {k: v for k, v in low.items() if v < gap}, {k: v for k, v in low.items() if v < gap})
        a, b = w.sc('#parW1', 'tmp'), w.sc('#parW3', 'tmp'); ck(f'난이도 {lv}: 퍼펙트의 창({b}틱)은 쿨타임보다 짧고, 쿨타임은 막기의 창({a}틱)보다 짧다', 0 < b < gap < a, (b, gap, a)); note(f'난이도 {lv}: 가장 짧은 사이 {min(low.values())}틱: ' + ' · '.join(k for k, v in low.items() if v == min(low.values())))


def last(key):
    """창을 던지는 패턴의 마지막 창이 떠나는 틱(아니면 0)"""
    from mboss_raiden import api2 as A2
    return API.ev(key, f't{API.SHOTS[key]["n"]}') if key in API.SHOTS else A2.ev(A2.PAT2[key].clip, f't{A2.SHOTS2[key]["n"]}') if key in A2.SHOTS2 else 0


def played(name, world, keys):
    """패턴마다 네 가지로 걸으며 끝까지: 실제로 친 판정(막을 수 있는 것)의 틱 사이"""
    ways = {'서서': None, '다가가며': lambda w: w.walk(-WALK), '물러나며': lambda w: w.walk(WALK), '옆으로': lambda w: w.strafe(WALK)}
    for what, (lv, q) in SPEED.items():
        w = world(lv=lv, pace=True); gap, low, n = w.sc('#parGap', 'tmp'), {}, 0
        for key in keys:
            more = {f'{d}칸 밖에서 물러나며': (ways['물러나며'], {'dist': d}) for d in (16, 20, 24)} | {f'물러나다 마지막 창의 {k}틱 뒤에 닷지': (ways['물러나며'], {'plan': {last(key) + k: 'S'}}) for k in (1, 4, 7)} if last(key) else {}
            for way_, (f, how) in {**{k: (f, {}) for k, f in ways.items()}, **more}.items():
                r = w.play(key, move=f, after=2, wait=2, **how); ts = sorted({e['t'] for e in r.of('judge') if not e['np']}); n += len(ts)
                for a, b in zip(ts, ts[1:]):
                    if b - a < low.get(key, (99,))[0]: low[key] = (b - a, way_, a - r.rows[0]['t'])
                w.P('curHealth', HPMAX)
        bad = {k: v for k, v in low.items() if v[0] < gap}; ck(f'{name} · {what}: 실제로 닿은 두 타의 사이가 패링의 쿨타임 {gap}틱보다 짧은 곳이 없다({n}타)', n > 2 * len(keys) and not bad, bad); note(f'{name} · {what}: ' + ' · '.join(f'{k} {v[0]}' for k, v in low.items())); w.errors()


def p1(): played('1페이즈', World, KEYS)


def p2():
    from lib2 import World2, K2
    played('2페이즈', World2, [k for k in K2 if k != 'rings'])


def p3():
    from lib3 import World3, RUN3
    played('3페이즈', World3, [k for k in RUN3 if k != 'caught'])


for part in PARTS: globals()[part]()
done()
