"""큰 칼과 번개를 쥔 빈손이 지나온 자리(3페이즈의 궤적). `trail.py`(1페이즈)의 규칙과 도구, `trail2.py`(2페이즈)의 셈을 쓴다: 이미 지나온 자리만, 두 틱 앞에 불러 두고, 날의 뒤에서 펴고, 효과의 시계가 치운다.
읽어 들여도 아무 파일도 쓰지 않는다.

    trail3.swing(clip, event)            한 타의 궤적 {틱: [명령]}. 틱은 클립의 틱이고, 1페이즈처럼 몸의 발밑에서 몸이 보는 쪽으로 그 틱의 걸음 뒤에 부른다(`at @s`)
    자리 표(api3.TRACK3)가 없거나, 그 타에 날이 지나가지 않으면(던진 칼 · 별 · 맞부딪는 두 손바닥) {} 를 준다. 오프닝의 검기는 그것을 날린 휘두름(swing)의 궤적을 준다.
    소용돌이에서 나온 팔의 칼도 같다: 부르는 자리는 그대로 몸이고, 줄들이 스스로 그 팔의 부품(rig3/arm/<타>)이 선 자리로 간다. 길은 셋째 리그의 자리 표(MANIFEST 의 arms)에 있다.

2페이즈와 다른 것
- 칼날(2.8칸)의 바깥 절반이 지나온 자리에 넓은 붓자국이 남는다: 끝이 간 길이 가장 희고, 안으로 갈수록 결이 드물고 옅다. 갈라진 붓이지 면이 아니다.
  그림은 여러 벌(VARS3)이 차례로 이어진다: 한 벌을 되풀이하면 몸을 돌아 벤 자리가 겹겹의 고리로 보인다.
- 칼은 7 ~ 12틱마다 다른 쪽에서 온다. 자국은 펴고 나서 LIFE3 틱이고, 타격 뒤 LAST_IN 틱이면 아무것도 없다. 앞뒤의 타와는 그 사이에서 칼이 가장 느린 틱에서 나뉜다.
- 칼이 감춰진 동안(던졌다 · 원판 뒤에 숨겼다)과 몸이 보이지 않는 동안의 자세는 길이 아니다.
- 퍼펙트로 막혀도 이어 치는 동안에는 남는다: 화면 효과 parry 의 빛이 그때에는 없다(fx/e/p3/clock).
- 빈손은 자국을 남기지 않는다: 손바닥이 지나온 길에서 짧은 번개 두 가닥이 뜯긴다.
"""
import json
import math
from pathlib import Path

try:
    from . import api, api3, trail as T, trail2 as T2
except ImportError:                      # 혼자 돌릴 때
    import api
    import api3
    import trail as T
    import trail2 as T2

BACK3, ON3 = 5, 3                        # 타격 앞뒤로 볼 틱의 한도
LIFE3, LAST, LAST_IN = 4, 6, 4           # 펴고 나서 스러지는 틱, 타격 뒤 이만큼이면 없다: 홀로 선 타, MORE 틱 안에 다음 타가 오는 타
MORE = 12
WALL3 = 0.46                             # 지나온 면이 카메라를 옆으로 스칠 때 끝이 간 길에 세우는 띠의 너비(칸)
VOLTS3, SPAN3, KMAX3 = 4, 1.9, 1.20       # 테두리의 번개: 줄기의 수의 한도, 한 줄기의 길이쯤(칸), 그림을 키우는 한도
ARC3, CUTS3, SHORT3 = 13, 6, 0.6         # 한 조각이 굽는 만큼(도: 그림은 12도다), 한 틱의 조각의 한도, 이보다 짧게는 나누지 않는다(칸)
TEAR = 2                                 # 번개는 타격까지 이만큼의 틱에 간 길에 핀다. 빈손은 지나쳐 가는 한 틱을 더한다
ASIDE3 = {'front': 32, 'mid': 26, 'above': 50, 'away': 24, 'edge': 14}      # 그 자리에 선 라이덴이 카메라의 줄에서 비켜서 있는 각도(도)

VARS3 = 'abcdef'                         # 한 모양의 그림의 벌들: 차례로 이어져 한 바퀴가 된다(tools/raiden_fx/p3.py 의 _brush)
KINDS3 = tuple(k + v for k in (*(f'fan{round(s * 100)}' for s in T2.SHARE2), 'strip', 'wall') for v in VARS3)
CHEST = 1.1                              # 소용돌이가 보는 곳: 플레이어의 발 위로(칸)
MANIFEST = 'tools/raiden3_rig_manifest.json'
CP3 = {k: T.CP0 + i for i, k in enumerate((*KINDS3, *(f'rim_{k}' for k in KINDS3)))}      # 글꼴 FONT3 의 글자
FONT3 = f'{api.FONT}_p3'
HERE = 'execute rotated ~ 0 run tp'        # 부른 조각을 놓을 자리로 옮긴다
TR3, LIVE3 = 'rlk_rd_sw', 'rlk_rd_f3'      # 이 궤적의 태그와, 3페이즈의 시계(fx/e/p3/clock)가 보는 태그. 1페이즈의 것(api.TAGS 의 trail)은 달지 않는다: 그 시계는 퍼펙트로 막힌 틱마다 거둔다. 이 페이즈의 타는 거의 다 이어 치는 것이다
BORN3 = f'function {api.NS}fx/e/p3/trail'   # 방금 부른 조각에 점수를 주고 두 시계를 돌린다
_SRC = [None]


def use(track):
    """자리 표를 바꿔 끼운다(시험). None = 파일의 것"""
    _SRC[0] = track


def clip_track(clip):
    if _SRC[0] is None:
        p = Path(api3.__file__).resolve().parents[2] / api3.TRACK3
        _SRC[0] = json.loads(p.read_text(encoding='utf-8')) if p.exists() else {}
    return _SRC[0].get('clips', {}).get(clip)


def _arm(event):
    """소용돌이에서 나온 팔의 칼: (그 길, 카메라). 틱은 클립의 틱, 자리는 소용돌이의 가운데에서 본 것이다. 표의 틀은 플레이어의 가슴 쪽으로 기울어 있다: 눕지 않은 틀로 돌린다"""
    p = Path(api3.__file__).resolve().parents[2] / MANIFEST
    edge = json.loads(p.read_text(encoding='utf-8')).get('arms', {}).get(event, {}).get('edge') if p.exists() else None
    if not edge:
        return None, None
    (deg, d, up), t0 = api3.RIFT3['at'][event][0], api3.ev('p3_rift', event) - api3.RIFT3['open']
    out, a, tilt = [i for i, e in enumerate(edge) if e], math.radians(deg), math.atan2(CHEST - up, d)
    c, s = math.cos(tilt), math.sin(tilt)
    at = [[(x, y * c + z * s, z * c - y * s) for x, y, z in edge[min(max(i - t0, out[0]), out[-1])]] for i in range(t0 + len(edge))]
    return T.Way({'tip': [p for p, _ in at], 'base': [p for _, p in at], 'f0': t0 + out[0]}), lambda u: (T.EYE[0] * math.sin(a), T.EYE[1] - up, d + T.EYE[0] * math.cos(a))


def _hits(clip):
    return next((hs for hs in api3.HITS3.values() if hs and hs[0].clip == clip), [])


def _tick(hit):
    """날이 그 타를 하는 틱. 날린 검기는 칼을 떠나는 틱이다"""
    return api3.ev(hit.clip, api3.WAVE3['five']['on'] if hit.kind == 'wave' else hit.event)


def _seen(clip, tr, h):
    """(처음, 끝): h 틱의 앞뒤로 몸과 칼이 끊이지 않고 보이는 틱"""
    evs, size = api3.CLIPS3[clip][2], tr.get('bs')
    gone = [(evs[b], evs['a' + b[1:]]) for b in api3.BLINKS3.get(clip, {})]
    off = lambda t: size and max(map(abs, size[t])) < 0.01      # noqa: E731
    lo = max([a for _b, a in gone if a <= h] + [t + 1 for t in range(h) if off(t)], default=0)
    return lo, min([b for b, _a in gone if b >= h] + [t - 1 for t in range(h, len(tr['tip'])) if off(t)], default=999)


def eyes(clip, h, way):
    """타격 h 때의 두 카메라(라이덴이 화면의 왼쪽일 때, 오른쪽일 때): 틱 -> 그 틱의 몸의 틀에서 본 자리"""
    evs, pat = api3.CLIPS3[clip][2], next(p for p in api3.PATTERNS3 if p.clip == clip)
    if way.run:                                                           # 별: 가로지르는 줄의 각도
        a, ahead = abs(api3.STAR3['at'][[evs[f'h{i}'] for i in range(1, 6)].index(h)]), lambda u: api3.STAR3['stop'] + way.run[1] - way.go(u)
    else:
        spot = ([k for t, k in sorted((evs[b], k) for b, k in api3.BLINKS3.get(clip, {}).items()) if t < h] or [pat.pre or 'front'])[-1]
        far = {'above': api3.DROP3['land'], 'front': api3.D3}.get(spot, api3.FAR3.get(clip, api3.D3))
        a, ahead = ASIDE3[spot], lambda u: far
    a = math.radians(a)
    return [lambda u, k=k: (k * T.EYE[0] * math.sin(a), T.EYE[1], ahead(u) + T.EYE[0] * math.cos(a)) for k in (-1, 1)]


def _cuts(way, s):
    """s−1 틱에서 s 틱까지를 나눈 소수의 틱. 날이 도는 만큼, 그리고 끝이 간 길이 꺾이는 만큼 잘게 나눈다: 모난 마디가 보이지 않는다"""
    us = [s - 1 + i / 12 for i in range(13)]
    ends, turn = [way.at(u) for u in us], [0.0]
    arm, go = [T.sub(t, p) for p, t in ends], [T.sub(q[1], p[1]) for p, q in zip(ends, ends[1:])]
    for i in range(12):
        turn.append(turn[-1] + max(T.angle(arm[i], arm[i + 1]), T.angle(go[i - 1], go[i]) if i else 0, 1e-6))
    n = max(min(math.ceil(turn[-1] / ARC3), CUTS3, round(sum(map(T.norm, go)) / SHORT3)), 1)
    cut = lambda d: next(u + (v - u) * (d - a) / (b - a) for u, v, a, b in zip(us, us[1:], turn, turn[1:]) if d <= b)      # noqa: E731
    return [us[0], *(cut(turn[-1] * k / n) for k in range(1, n)), us[-1]]


def sweep(way, s, share):
    """T2.sweep 과 같다. 나누는 자리만 _cuts 다"""
    out, us = [], _cuts(way, s)
    for ua, ub in zip(us, us[1:]):
        (pa, ta), (pb, tb) = way.at(ua), way.at(ub)
        x, m, o = T.sub(tb, ta), T.lerp(ta, tb, 0.5), T._pivot((pa, ta), (pb, tb))
        r = T.norm(T.sub(tb, o)) if o else 0.0
        if T.R_MIN < r < T.R_MAX + 2:
            up = T.unit(T.sub(m, o))
            top, y, kind = T.add(m, T.mul(up, r * (1 - math.cos(math.radians(T2.ARC2 / 2))))), T.mul(up, r * share), f'fan{round(share * 100)}'
        else:
            top, y, kind = m, T.mul(T.unit(T.add(T.unit(T.sub(ta, pa)), T.unit(T.sub(tb, pb)))), T2.DEPTH2), 'strip'
        if T.norm(T.cross(x, T.unit(y))) >= 0.03:
            out.append((kind, T.sub(top, T.mul(y, 0.5)), x, y, (ua + ub) / 2))
    return out


def pieces(way, a, b, h, look):
    """{틱: [(그림, 가운데, 너비, 높이, 불투명도)]}: 그 틱에 펴는 카드(그 앞 한 틱에 지나간 자리), 그때의 몸의 틀에서"""
    rs = sorted(T.norm(T.sub(q[1], o)) for q, o in ((way.at(s), T._pivot(way.at(s - 1), way.at(s))) for s in range(a + 1, b + 1)) if o)
    share = min(T2.SHARE2, key=lambda k: abs(k * (rs[len(rs) // 2] if rs else 4.5) - T2.DEPTH2))
    out, dense, n = {}, T2._strength(way, a, h), h                        # n = 조각의 차례
    for s in range(a + 1, b + 1):
        rows, here, eye = [], (0.0, 0.0, way.go(s)), look(s)
        for kind, c, x, y, u in sweep(way, s, share):
            n, c = n + 1, T.sub(c, here)
            k, edge = dense(u), T.add(c, T.mul(y, 0.5))
            if k < T.WEAK or math.dist(edge, eye) < T2.NEAR2:
                continue
            op, way_ = round(T.FULL * k * (1 - (1 - T.CLEAR / T.FULL) * (s - u) / LIFE3)), x
            x, front = T._face(c, x, y, eye)
            if front < T.EDGE:                                            # 지나온 면이 카메라를 옆으로 스친다: 끝이 간 길에 선 띠
                kind, c, y = 'wall', edge, T.mul(T.unit(T.cross(way_, y)), WALL3)
                x = T._face(c, way_, y, eye)[0]
            rows.append((kind + VARS3[(n if x == way_ else -n - 1) % len(VARS3)], c, x, y, op))      # 뒤에서 보면 그림이 뒤집힌다: 벌의 차례도 거꾸로다
        if rows:
            out[s] = rows
    return out


def summon(i, kind, xf, op, dur):
    """1페이즈의 조각을 부르는 줄에 이 글꼴의 글자를 끼운다"""
    text = chr(CP3[kind]) + chr(T.GAP) + chr(CP3[f'rim_{kind}'])
    return _own(T.summon(i, 'wall', xf, op, dur).replace(T._text('wall'), f'{{text:"",extra:[{{text:"{text}",font:"{FONT3}",color:"white"}}]}}'))


def _own(line):
    """1페이즈의 궤적의 태그를 이 궤적의 것으로"""
    return line.replace(f'"{T.TR}"', f'"{TR3}","{LIVE3}"')


def lines(sides, last):
    """막의 명령 {틱: [명령]}. sides = 두 카메라에서 본 조각(pieces), last = 이 틱까지는 모두 사라진다"""
    out = {}
    for s in sorted({*sides[0], *sides[1]}):
        dur = min(LIFE3, last - s)
        if dur < 2:
            continue
        out.setdefault(max(s - T.LEAD, 0), []).extend(T.pick(*[[summon(s, k, T.card(c, x, y), op, dur) for k, c, x, y, op in p.get(s, ())] for p in sides]) + [BORN3])
        out.setdefault(max(s - T.LATE, 0), [])[:0] = [f'{HERE} {T.sel(s)} ~ ~ ~ ~ ~', f'scoreboard players set {T.sel(s)} {api.OBJ} {T.LATE + dur + 1}']
        out.setdefault(s, [])[:0] = [f'execute as {T.sel(s)} run data modify entity @s {{}} merge from entity @s data.a']
    return out


def volts(way, a, b, last, look, name, n=None):
    """지나온 길을 뒤따르는 번개 {틱: [명령]}: a 틱에서 b 틱까지 끝이 간 길을 나눈 마디마다 한 줄기. name = 번개의 그림(칼날의 테두리 edge, 빈손 dart), n = 줄기의 수(없으면 길이대로)"""
    rows, (long, low) = {}, T.CARD[name]
    us = [a + i / 8 for i in range((b - a) * 8 + 1)]
    far = [0.0]
    for p, q in zip(us, us[1:]):
        far.append(far[-1] + math.dist(way.at(p)[1], way.at(q)[1]))
    n = n or min(VOLTS3, max(1, round(far[-1] / SPAN3)))
    ends = [next(u for u, d in zip(us, far) if d >= far[-1] * i / n - 1e-6) for i in range(n + 1)]
    for ua, ub in zip(ends, ends[1:]):
        i = math.ceil(ub - 1e-6)
        here = (0.0, 0.0, way.go(i + 1))                                  # i 틱에 부를 때 몸은 이미 i + 1 의 자리에 있다
        ta, tm, tb = (T.sub(way.at(u)[1], here) for u in (ua, (ua + ub) / 2, ub))
        size, x, m = min(KMAX3, math.dist(ta, tb) / long), T.unit(T.sub(tb, ta)), T.lerp(ta, tb, 0.5)
        if size == KMAX3:                                                 # 마디가 그림보다 길다: 날에 가까운 쪽에 붙인다
            m = T.sub(tb, T.mul(x, KMAX3 * long / 2))
        for k, see in enumerate(look):
            eye = see(i + 1)
            if size >= 0.35 and min(math.dist(p, eye) for p in (ta, tm, tb)) >= T2.NEAR2:
                y = T._side(m, x, eye, T.sub(tm, m))
                rows.setdefault(i, ([], []))[k].append(_own(T.spark(i, name, T.add(m, T.mul(y, low * size)), x, y, size, min(5, last - i))))
    return {i: [*T.pick(*r), f'{HERE} @e[type=minecraft:item_display,tag={T.BT}{i}] ~ ~ ~ ~ ~', BORN3] for i, r in rows.items()}


def blade(way, h, lo, hi, look, last):
    """칼날이 지나온 자리와 그 테두리의 번개 {틱: [명령]}. lo ~ hi 밖의 틱은 보지 않는다. last = 타격 뒤 이만큼이면 없다"""
    a, b = T2.window(way, h, BACK3, ON3, lo, hi)
    if a >= h:
        return {}
    out = lines([pieces(way, a, b, h, eye) for eye in look], h + last)
    for t, ls in volts(way, max(a, h - TEAR), h, h + LAST_IN + 1, look, 'edge').items():
        out.setdefault(t, []).extend(ls)
    return out


def swing(clip, event):
    tr, hits = clip_track(clip), _hits(clip)
    hit = next((x for x in hits if x.event == event), None)
    if not tr or not hit or hit.kind in ('fly', 'burst', 'clap'):
        return {}
    h, near = _tick(hit), sorted(_tick(x) for x in hits if x.kind != 'burst')
    if hit.shape == 'rift':
        way, eye = _arm(event)
        out = blade(way, h, way.f0, way.n, [eye, eye], LAST_IN) if way else {}
        there = f'at @e[type=minecraft:item_display,tag=rlk_rd_arm_{event},limit=1] rotated ~ 0'
        return {t: [x.replace(HERE, f'execute {there} run tp') for x in ls] for t, ls in sorted(out.items())}
    if hit.kind == 'palm':
        way = T.Way({'tip': tr[f'palm_{hit.by}'], 'base': tr['chest']})
        out = volts(way, max(h - TEAR, _seen(clip, tr, h)[0]), min(h + 1, way.n), h + LAST_IN + 1, eyes(clip, h, way), 'dart', 2)
    else:
        way = T.Way(tr, run=(h, api3.STAR3['d'] - api3.STAR3['stop']) if hit.kind == 'dash' else None)
        (lo, hi), slow = _seen(clip, tr, h), lambda p, q: min(range(p + 1, q), key=lambda i: way.speed(i) + way.speed(i + 1))      # noqa: E731
        lo, hi = max([lo, *(slow(t, h) for t in near if h - 2 * BACK3 < t < h)]), min([hi, *(slow(h, t) for t in near if h < t < h + 2 * BACK3)])
        out = blade(way, h, lo, hi, eyes(clip, h, way), LAST_IN if any(0 < t - h <= MORE for t in near) else LAST)
    if out:
        out[min(out)][:0] = T.LOOK
    return dict(sorted(out.items()))
