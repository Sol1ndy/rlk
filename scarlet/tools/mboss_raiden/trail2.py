"""언월도와 큰 손이 지나온 자리(2페이즈의 궤적). `trail.py`(1페이즈)의 규칙과 도구를 그대로 쓴다: 이미 지나온 자리만, 두 틱 앞에 불러 두고, 날의 뒤에서 펴고, 효과의 시계가 치운다. 읽어 들여도 아무 파일도 쓰지 않는다.

    trail2.swing(clip, event)            한 타의 궤적 {틱: [명령]}. 틱은 클립의 틱이고, 1페이즈처럼 몸의 발밑에서 몸이 보는 쪽으로 그 틱의 걸음 뒤에 부른다(`at @s`)
    자리 표(api2.TRACK2)가 없거나 벼락의 타(by 'b')면 {} 를 준다. 가라앉은 만큼(#dk × SINK)은 여기서 내린다: 부르는 쪽은 1페이즈와 같다.

1페이즈와 다른 것
- 날이 길고(2.7칸) 한 틱에 4칸을 간다: 지나온 면이 화면의 반이다. 면을 채우지 않는다. 끝이 간 길의 흰 줄 하나와, 안으로 갈수록 드물고 토막토막 끊긴 옅은 줄 셋뿐이고 LIFE2 틱이면 스러진다.
- 줄의 끊긴 곳이 조각마다 다르다(그림 두 벌을 번갈아 쓴다): 자로 그은 동심원으로 보이지 않는다.
- 꼬리는 타격까지 간 길의 RAMP2 에 걸쳐 진해진다: 처음 휘두를 때의 줄은 실이다.
- 테두리의 번개는 타격의 앞 두 틱에 끝이 간 길에만 핀다(1페이즈의 그림 edge).
- 큰 손은 면을 남기지 않는다: 손의 너비만큼 벌어진 짧은 바람 줄뿐이다.
"""
import json
import math
from pathlib import Path

try:
    from . import api, api2, trail as T
except ImportError:                      # 혼자 돌릴 때
    import api
    import api2
    import trail as T

HOOK = 0.45                              # 언월도의 날은 등 쪽으로 휘었다: 그 끝은 표의 tip(자루의 축의 끝)보다 이만큼 뒤에 온다. 축을 따라 그리면 궤적이 날을 앞선다
DEPTH2 = 1.70                            # 날 끝에서 안쪽으로 그리는 깊이(칸)
SHARE2 = (0.26, 0.36, 0.50)              # 부채꼴 그림이 덮는 몫(도는 점에서 끝까지의 길이 가운데)
ARC2 = 12                                # 부채꼴 그림이 굽은 정도(도): 한 조각은 10 ~ 14도다
BACK2, ON2, HAND_BACK, HAND_ON = 5, 3, 4, 1      # 타격 앞뒤로 볼 틱의 한도: 언월도, 손
START, STOP = 0.60, 0.80                 # 끝의 빠르기(칸/틱): 휘두름이 시작하는, 끝나는 값
RAMP2 = 0.70                             # 꼬리: 타격까지 간 거리의 이 몫에 걸쳐 가장 진해진다
LIFE2, LAST, LAST_IN = 4, 7, 4           # 펴고 나서 스러지는 틱, 타격 뒤 이만큼이면 없다: 홀로 선 타, 곧 다음 타가 오는 타
HAND_W = 1.05                            # 손의 바람 줄이 벌어진 너비
VOLTS2, SPAN2, KMAX2 = 4, 2.0, 1.15       # 테두리의 번개: 줄기의 수의 한도, 한 줄기의 길이쯤(칸), 그림을 키우는 한도
NEAR2 = 1.6                              # 카메라에 이보다 가까운 조각은 놓지 않는다(칸): 텍셀 하나가 화면에서 손톱만 해진다. 순간이동할 쪽이 막혀 반대쪽에 섰을 때의 일이다
ASIDE2 = {'front2': 25, 'side_r': 56, 'side_l': 56, 'far2': 20}      # 그 자리에 선 라이덴이 카메라의 줄에서 비켜서 있는 각도(도)

KINDS2 = (*(f'fan{round(s * 100)}{v}' for s in SHARE2 for v in 'ab'), 'stripa', 'stripb', 'hand')
CP2 = {k: T.CP0 + i for i, k in enumerate((*KINDS2, *(f'rim_{k}' for k in KINDS2 if k != 'hand')))}      # 글꼴 FONT2 의 글자
FONT2 = f'{api.FONT}_p2'
_SRC = [None]


def use(track):
    """자리 표를 바꿔 끼운다(시험). None = 파일의 것"""
    _SRC[0] = track


def clip_track(clip):
    if _SRC[0] is None:
        p = Path(api2.__file__).resolve().parents[2] / api2.TRACK2
        _SRC[0] = json.loads(p.read_text(encoding='utf-8')) if p.exists() else {}
    return _SRC[0].get('clips', {}).get(clip)


def _hits(clip):
    return next((hs for hs in api2.HITS2.values() if hs and hs[0].clip == clip), [])


def _way(tr, by):
    """그 끝이 가는 길: 언월도는 날의 끝, 손은 손날"""
    tip, base = ([T.add(p, T.mul(e, -HOOK)) for p, e in zip(tr['tip'], tr['edge'])], tr['base']) if by == 'g' else (tr[f'knife_{by}'], tr[f'palm_{by}'])
    return T.Way({'tip': tip, 'base': base, 'f0': tr.get('f0', 0)})


def window(way, h, back, on, lo=0, hi=999):
    """(처음, 끝): 타격 틱에서 앞뒤로 끝이 빠른 동안. lo ~ hi 밖은 보지 않는다"""
    a = b = h
    while a > max(h - back, way.f0, lo) and way.speed(a) >= START:
        a -= 1
    while b < min(h + on, way.n, hi) and way.speed(b + 1) >= STOP:
        b += 1
    return a, b


def _strength(way, a, h):
    """u 틱에 지나간 조각의 진하기 0 ~ 1"""
    far = lambda u: sum(way.speed(i) for i in range(a + 1, int(u) + 1)) + (u - int(u)) * way.speed(int(u) + 1)      # noqa: E731
    full = max(far(float(h)) * RAMP2, 0.1)
    return lambda u: T.smooth(-0.08, 1, far(u) / full) * T.smooth(0.2, 1.6, way.pace(u))


def sweep(way, s, share):
    """s−1 틱에서 s 틱까지 날이 쓸고 지나간 조각: [(그림, 가운데, 너비, 높이, 그 가운데의 틱)]"""
    out, us = [], T._cuts(way, s - 1, s, ARC2 + 2)
    for i, (ua, ub) in enumerate(zip(us, us[1:])):
        (pa, ta), (pb, tb) = way.at(ua), way.at(ub)
        x, m, o, v = T.sub(tb, ta), T.lerp(ta, tb, 0.5), T._pivot((pa, ta), (pb, tb)), 'ab'[(s + i) % 2]
        r = T.norm(T.sub(tb, o)) if o else 0.0
        if T.R_MIN < r < T.R_MAX + 2:
            up = T.unit(T.sub(m, o))
            top, y, kind = T.add(m, T.mul(up, r * (1 - math.cos(math.radians(ARC2 / 2))))), T.mul(up, r * share), f'fan{round(share * 100)}{v}'
        else:
            top, y, kind = m, T.mul(T.unit(T.add(T.unit(T.sub(ta, pa)), T.unit(T.sub(tb, pb)))), DEPTH2), f'strip{v}'
        if T.norm(T.cross(x, T.unit(y))) >= 0.03:
            out.append((kind, T.sub(top, T.mul(y, 0.5)), x, y, (ua + ub) / 2))
    return out


def eyes(clip, h):
    """타격 h 때의 두 카메라(라이덴이 화면의 왼쪽일 때, 오른쪽일 때): 몸의 틀에서 본 자리"""
    evs, pat = api2.CLIPS2[clip][2], next(p for p in api2.PATTERNS2 if p.clip == clip)
    spot = ([k for t, k in sorted((evs[b], k) for b, k in api2.BLINKS2.get(clip, {}).items()) if t < h] or [pat.pre])[-1]
    a = math.radians(ASIDE2[spot])
    return [(k * T.EYE[0] * math.sin(a), T.EYE[1], api2.D + T.EYE[0] * math.cos(a)) for k in (-1, 1)]


def pieces(way, a, b, h, look, hand=False):
    """{틱: [(그림, 가운데, 너비, 높이, 불투명도)]}: 그 틱에 펴는 카드(그 앞 한 틱에 지나간 자리)"""
    rs = sorted(T.norm(T.sub(q[1], o)) for q, o in ((way.at(s), T._pivot(way.at(s - 1), way.at(s))) for s in range(a + 1, b + 1)) if o)
    share = min(SHARE2, key=lambda k: abs(k * (rs[len(rs) // 2] if rs else 4.5) - DEPTH2))
    out, dense = {}, _strength(way, a, h)
    for s in range(a + 1, b + 1):
        rows = []
        if hand:
            ta, tb = way.at(s - 1)[1], way.at(s)[1]
            x, m = T.sub(tb, ta), T.lerp(ta, tb, 0.5)
            got = [('hand', m, x, T.mul(T._side(m, T.unit(x), look), HAND_W), s - 0.5)]
        else:
            got = sweep(way, s, share)
        for kind, c, x, y, u in got:
            k, edge = dense(u), T.add(c, T.mul(y, 0.5))
            if k < T.WEAK or math.dist(edge, look) < NEAR2:
                continue
            op, way_ = round(T.FULL * k * (1 - (1 - T.CLEAR / T.FULL) * (s - u) / LIFE2)), x
            x, n = T._face(c, x, y, look)
            if n >= T.EDGE or hand:
                rows.append((kind, c, x, y, op))
            else:                                                         # 지나간 면이 카메라를 옆으로 스친다: 끝이 간 길에 선 좁은 띠(1페이즈의 그림)
                up = T.mul(T.unit(T.cross(way_, y)), T.WALL['blade'])
                rows.append(('wall', edge, T._face(edge, way_, up, look)[0], up, op))
        if rows:
            out[s] = rows
    return out


def summon(i, kind, xf, op, dur):
    """1페이즈의 조각을 부르는 줄에 이 글꼴의 글자를 끼운다"""
    ln = T.summon(i, 'wall', xf, op, dur)
    if kind == 'wall':
        return ln
    text = ''.join(chr(CP2[k]) for k in (kind, f'rim_{kind}') if k in CP2)
    text = text[0] + (chr(T.GAP) + text[1] if len(text) > 1 else '')
    return ln.replace(T._text('wall'), f'{{text:"",extra:[{{text:"{text}",font:"{FONT2}",color:"white"}}]}}')


def seat(sel):
    """부른 조각을 몸의 그 틱의 자리로. 갑주가 가라앉은 만큼 내린다"""
    return [f'execute {"unless" if k == 0 else "if"} score #dk {api.OBJ} matches {"1..4" if k == 0 else k} rotated ~ 0 run tp {sel} ~ ~{T.num(-k * api2.SINK) if k else ""} ~ ~ ~' for k in range(5)]


def lines(sides, last):
    """막의 명령 {틱: [명령]}. sides = 두 카메라에서 본 조각(pieces), last = 이 틱까지는 모두 사라진다"""
    out = {}
    for s in sorted({*sides[0], *sides[1]}):
        dur = min(LIFE2, last - s)
        if dur < 2:
            continue
        out.setdefault(max(s - T.LEAD, 0), []).extend(T.pick(*[[summon(s, k, T.card(c, x, y), op, dur) for k, c, x, y, op in p.get(s, ())] for p in sides]) + [T.BORN])
        out.setdefault(max(s - T.LATE, 0), [])[:0] = [*seat(T.sel(s)), f'scoreboard players set {T.sel(s)} {api.OBJ} {T.LATE + dur + 1}']
        out.setdefault(s, [])[:0] = [f'execute as {T.sel(s)} run data modify entity @s {{}} merge from entity @s data.a']
    return out


def volts(way, a, h, last, look):
    """날의 테두리를 뒤따르는 번개 {틱: [명령]}: 타격의 앞 두 틱에 끝이 간 길을 나눈 마디마다 한 줄기"""
    rows, (long, low) = {}, T.CARD['edge']
    us = [max(a, h - 2) + i / 8 for i in range((h - max(a, h - 2)) * 8 + 1)]
    far = [0.0]
    for p, q in zip(us, us[1:]):
        far.append(far[-1] + math.dist(way.at(p)[1], way.at(q)[1]))
    n = min(VOLTS2, max(1, round(far[-1] / SPAN2)))
    ends = [next(u for u, d in zip(us, far) if d >= far[-1] * i / n - 1e-6) for i in range(n + 1)]
    for ua, ub in zip(ends, ends[1:]):
        (_, ta), (_, tm), (_, tb) = way.at(ua), way.at((ua + ub) / 2), way.at(ub)
        size, i, x, m = min(KMAX2, math.dist(ta, tb) / long), math.ceil(ub - 1e-6), T.unit(T.sub(tb, ta)), T.lerp(ta, tb, 0.5)
        for k, eye in enumerate(look):
            if min(math.dist(p, eye) for p in (ta, tm, tb)) >= NEAR2:
                y = T._side(m, x, eye, T.sub(tm, m))
                rows.setdefault(i, ([], []))[k].append(T.spark(i, 'edge', T.add(m, T.mul(y, low * size)), x, y, size, min(5, last - i)))
    return {i: [*T.pick(*r), *seat(f'@e[type=minecraft:item_display,tag={T.BT}{i}]'), T.CLOCK] for i, r in rows.items()}


def swing(clip, event):
    tr, hits = clip_track(clip), _hits(clip)
    hit = next((x for x in hits if x.event == event), None)
    if not tr or not hit or hit.by == 'b':
        return {}
    h = api2.ev(clip, event)
    look, group = eyes(clip, h), any(0 < api2.ev(clip, x.event) - h < api2.GROUP for x in hits)
    gone = [(a, b) for a, b in ((api2.CLIPS2[clip][2][e], api2.CLIPS2[clip][2]['a' + e[1:]]) for e in api2.BLINKS2.get(clip, {}))]      # 몸이 보이지 않는 동안
    lo, hi = max((a for _b, a in gone if a <= h), default=0), min((b for b, _a in gone if b >= h), default=999)
    sides, bolts = ({}, {}), {}
    for by in hit.by:
        way, hand = _way(tr, by), by != 'g'
        a, b = window(way, h, HAND_BACK if hand else BACK2, HAND_ON if hand else ON2, lo, hi)
        if a < b:
            for side, eye in zip(sides, look):
                for s, rows in pieces(way, a, b, h, eye, hand).items():
                    side.setdefault(s, []).extend(rows)
            bolts = bolts if hand else volts(way, a, h, h + LAST_IN + 1, look)
    out = lines(sides, h + (LAST_IN if group else LAST))
    for t, ls in bolts.items():
        out.setdefault(t, []).extend(ls)
    if out:
        out[min(out)][:0] = T.LOOK
    return dict(sorted(out.items()))
