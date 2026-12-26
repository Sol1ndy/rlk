"""2페이즈의 효과(api2.FX2): 북으로 돌아가는 번개 · 찢어지는 가죽 · 벼락의 실 · 퍼지는 번개 고리. 그림과 모델은 bolts 의 표에 잇고(번개의 획은 1페이즈와 같다), 물과 불티는 build_raiden_fx 의 것을 쓴다.

- 북으로 돌아가는 번개(home)가 이 페이즈의 그림이다: 칼에서 북까지 이어진 굵은 가닥 하나. 칼 쪽부터 꺼져 마지막에는 북 쪽만 남는다: 어디에서 어디로 갔는지가 보인다.
- 가죽과 끈은 물건이다: 빛나지 않고, 날아가며 돌고, 물에 떨어진다. 걸음은 번개의 시계(e/next)가 넘긴다: 두 틱에 한 걸음.
  두 틱짜리 움직임에는 끝나는 때의 도장이 있어야 하는데(느린 화면: player/def/beat/st/left) 부를 때는 그 틱을 모른다. 아주 먼 때(FAR)를 적으면 언제 멈추어도 남은 길이가 제 길이로 읽힌다.
- 고리(ring)는 디스플레이 하나다: 반지름 1 로 지은 둘레를 옆으로만 늘인다(높이는 그대로). 넓어질수록 더 잘게 나눈 모델로 바꾸므로 토막 하나는 두 칸을 넘지 않는다. 걸음은 패턴의 틱(#pt)을 따른다:
  난이도의 빠르기가 패턴을 두 걸음 보낸 틱에는 고리도 두 걸음 간다. 판정이 지나는 자리와 그림이 어긋나지 않는다.
"""
import math

from mboss_raiden import api2, trail2 as T2
from raiden_fx import bolts as V

R = api2.RINGS2['rings']

DRUM_H = 4.3                                                    # 맨 위의 북의 높이(칸)
BIG = 1.4                                                       # 떠 있는 번개 창의 크기(1페이즈의 것에 대해): 11칸 밖의 다섯이 갑주의 장식으로 보이지 않게
FAR = 30000                                                     # 도장: 아주 먼 때
HIDE = ((0x7d, 0x6a, 0x4e), (0xa8, 0x91, 0x6d), (0xc8, 0xb4, 0x8f), (0xdc, 0xcb, 0xa9), (0xe9, 0xdc, 0xc1))       # 북의 가죽의 빛깔(tools/raiden/raiden_p2_halo.mjs 의 skin)
CORD = ((0x33, 0x12, 0x20), (0x4d, 0x1c, 0x2a), (0x7d, 0x2f, 0x3a), (0xb0, 0x4b, 0x4b))
IRON = (0x2a, 0x26, 0x32)
FOAM, PALE = (240, 250, 251), (186, 230, 238)
G, DRAG = 0.075, 0.09                                           # 가죽은 가벼워 곧 느려진다
PIECES = (                                                      # 터질 때 날아가는 것: (그림, 처음 자리, 처음 빠르기(칸/틱), 한 틱에 도는 각도, 크기). 자리는 북의 가운데에서 왼쪽 · 위 · 앞
    ('hide', (-0.10, 0.06, 0.18), (-0.17, 0.30, 0.52), 23, 1.30), ('hide', (0.10, 0.02, 0.18), (0.13, 0.22, 0.60), -19, 1.15), ('hide', (0.0, 0.12, 0.18), (0.03, 0.44, 0.34), 28, 1.00),
    ('hide', (-0.03, -0.12, 0.18), (-0.05, 0.12, 0.70), -25, 1.20), ('hide', (0.12, -0.06, 0.18), (0.36, 0.20, 0.30), 17, 0.90),
    ('cord', (-0.16, 0.0, 0.16), (-0.38, 0.28, 0.30), 16, 1.10), ('cord', (0.14, 0.10, 0.16), (0.24, 0.40, 0.42), -14, 1.20))
RING, NEW = 'rlk_rd_fr', 'rlk_rd_frn'                           # 퍼지는 고리, 이번 줄에 부른 것
SPRAY = ((5, ((-44, 0.50, 0.30), (8, 0.62, 0.36), (52, 0.46, 0.26))), (9, ((-66, 0.62, 0.34), (-20, 0.55, 0.30), (30, 0.66, 0.38))), (15, ((-82, 0.70, 0.40), (47, 0.60, 0.34), (88, 0.66, 0.36))),
         (23, ((-124, 0.80, 0.42), (112, 0.76, 0.40), (170, 0.70, 0.36))), (31, ((-150, 0.90, 0.46), (146, 0.84, 0.42))))       # 고리의 물보라: (개수로 적은 반지름, ((각도, 너비, 높이), …)). 카메라를 지난 뒤로는 옆과 뒤에서만 튄다


# =====================================================================================================================
# 1. 그림. 번개는 가닥으로(paint), 물건은 텍셀로 바로 그린다: 짓는 함수가 (r, 몇 번째, 나이) 를 받아 높이 x 너비 x 4 의 바이트를 준다
def home(r, v):
    """칼(왼쪽)에서 북(오른쪽)까지의 굵은 가닥 하나와 짧은 가지 셋. 칼 쪽부터 꺼진다"""
    P, n, side = V._paint(), 264, r.side()
    s = P.Strand(P.bent((2, 32), (n - 3, 32), r, 46, 12, 0.26, 0.30), 5.0, 4.0, tip=0.2, stay='end')
    return P.grow(s, r, tuple((t + r(-0.05, 0.05), k * r(0.85, 1.15), side * (-1) ** i) for i, (t, k) in enumerate(((0.20, 34), (0.46, 28), (0.72, 24)))), 1, 9, (20, 42), 0.1)


def zap(r, v):
    """북의 가죽 위를 달리는 번개: 한 점에서 테로 갈라져 나가 테를 넘는 가닥 넷과, 테를 따라 도는 짧은 가닥 하나"""
    P, c, a, out = V._paint(), 36.0, r(0, 6.283), []
    x, y = c + 7 * math.cos(a), c + 7 * math.sin(a)
    for t, n, w in ((0.0, 30, 1.8), (2.1, 25, 1.5), (3.6, 33, 1.8), (5.0, 19, 1.0)):
        t += a + r(-0.3, 0.3)
        out += P.bolt((x, y), (c + n * math.cos(t), c + n * math.sin(t)), r, w, 0.42, ((r(0.4, 0.6), n * 0.36, 0),) if n > 22 else (), 7, r(-4, 4), 0, 0.6)
    return out + [P.Strand(P.ring((c, c), r(21, 24), r(0, 360), r(80, 130), r, 7, 0.36), 1.2, tip=0.5, both=True)]


def pop(r, v):
    """터진 북의 테에서 밖으로 갈라지는 번개: 가운데는 비었다(빈 테가 보인다). 길이가 저마다 다른 가닥 일곱여덟"""
    P, c, a, out = V._paint(), 80.0, r(0, 6.283), []
    sizes = ((1.0, 0.45, 0.8, 0.36, 0.92, 0.55, 0.7), (0.9, 0.5, 1.0, 0.4, 0.66, 0.84, 0.34, 0.6), (0.96, 0.38, 0.62, 1.0, 0.5, 0.78, 0.42))[v]
    for i, k in enumerate(sizes):
        t, d = a + math.tau * (i + r(-0.24, 0.24)) / len(sizes), r(-0.14, 0.14)
        p, q = 14 + r(0, 3), 18 + 60 * k
        s = P.Strand(P.jag((c + p * math.cos(t), c + p * math.sin(t)), (c + q * math.cos(t + d), c + q * math.sin(t + d)), 0.36, r, 10), 2.2 if k > 0.75 else 1.5, 0, tip=0.7, stay='end')
        out += P.grow(s, r, ((r(0.35, 0.5), 22 * k, 0), (r(0.6, 0.72), 14 * k, 0)) if k > 0.6 else (), 0, 8)
    return out


def thread(r, v):
    """벼락에 앞서 내려온 실 한 가닥. 가로로 두 배 잘게 적는다(64텍셀 = 1칸)"""
    P, h, side = V._paint(), 447, r.side()
    s = P.Strand(P.bent((36 + r(-16, 16), -6), (36, h), r, 62, 22, 0.42, 0.20), 0.8, 0.8, tip=0.1)
    return P.grow(s, r, ((r(0.30, 0.45), r(26, 40), side), (r(0.62, 0.80), r(22, 34), -side)), 0, 11, (14, 30))


def ring_a(r, v):
    """고리의 한 토막을 앞에서 본 것: 물 위에 붙어 가는 가닥과 위로 튀는 짧은 가시. 두 끝은 높이가 같아 이웃한 토막과 이어진다"""
    P = V._paint()
    pts = P.jag((0, 9.5), (72, 9.5), 0.40, r, 8)
    k = 3.6 / max(3.6, *(abs(y - 9.5) for _x, y in pts))         # 낮은 그림을 넘지 않게
    s = P.Strand([(x, 9.5 + k * (y - 9.5)) for x, y in pts], 1.6, 1.6)
    return P.grow(s, r, ((r(0.2, 0.4), r(6, 9), -1), (r(0.6, 0.8), r(5, 8), -1)), 0, 5, (40, 80))


def ring_b(r, v):
    """고리의 한 토막을 위에서 본 것"""
    P = V._paint()
    s = P.Strand(P.jag((0, 12), (72, 12), 0.44, r, 9), 1.8, 1.8)
    return P.grow(s, r, ((r(0.15, 0.35), r(9, 13), 0), (r(0.55, 0.8), r(8, 12), 0)), 0, 6, (25, 55))


def _blank(w, h):
    import numpy as np
    return np.zeros((h, w, 4), np.uint8)


def hide(r, v, side):
    """찢어져 나온 가죽 한 조각(0 겉, 1 안): 길게 찢긴 모난 조각이고 한쪽 끝이 뾰족하다. 찢어진 가장자리는 밝고, 셋째와 넷째에는 테에 박혔던 못이 한 줄 남아 있다"""
    a = _blank(24, 24)
    pts = (((1, 9), (6, 5), (13, 6), (22, 2), (17, 9), (18, 13), (10, 14), (8, 18), (5, 13)), ((2, 3), (9, 6), (14, 4), (16, 9), (22, 13), (15, 14), (12, 21), (9, 13), (4, 11)),
           ((3, 6), (20, 5), (21, 9), (15, 11), (17, 16), (11, 13), (7, 20), (6, 12), (2, 11)), ((3, 16), (6, 9), (4, 4), (12, 7), (20, 5), (18, 11), (21, 17)))[v]
    pts = [(x + r(-0.8, 0.8), y + r(-0.8, 0.8)) for x, y in pts]

    def inside(x, y):
        k = False
        for (x0, y0), (x1, y1) in zip(pts, pts[1:] + pts[:1]):
            if (y0 > y) != (y1 > y) and x < (x1 - x0) * (y - y0) / (y1 - y0) + x0:
                k = not k
        return k
    on = [[inside(x + 0.5, y + 0.5) for x in range(24)] for y in range(24)]
    for y in range(24):
        for x in range(24):
            if not on[y][x]:
                continue
            rim = not all(0 <= y + j < 24 and 0 <= x + i < 24 and on[y + j][x + i] for i, j in ((1, 0), (-1, 0), (0, 1), (0, -1)))
            fold = (x + 2 * y) % 17 < 2                          # 접혔던 금
            a[y, x] = (*HIDE[(4 if rim else 2 if fold else 3) if side == 0 else (2 if rim else 1)], 255)
    if v >= 2 and side == 0:
        for x in range(5, 21, 4):
            y = next((y for y in range(24) if on[y][x]), 0) + 2 if v == 2 else next((y for y in range(23, 0, -1) if on[y][x]), 0) - 2
            if on[y][x]:
                a[y, x] = (*IRON, 255)
    return a


def cord(r, v, _look):
    """끊어진 끈의 끝: 두 줄로 꼰 붉은 끈이 한 번 휘고, 끝이 풀려 술이 된다"""
    a, bow = _blank(16, 40), r(2.0, 3.6) * r.side()
    at = lambda y: 7.5 + bow * math.sin(y / 27 * 3.1)                                                      # noqa: E731
    for y in range(28):
        for k in (-1, 0, 1):
            x = round(at(y)) + k
            a[y, x] = (*CORD[1 if k == -1 else 3 if (y + k) % 4 < 2 else 2], 255)
    for i in range(5):
        x, d = round(at(27)) - 2 + i, (i - 2) * 0.14 + r(-0.08, 0.08)
        for y in range(27, 27 + round(r(7, 12))):
            a[y, min(15, max(0, round(x + d * (y - 27))))] = (*CORD[2 if i % 2 else 1], 255)
    return a


def plip(r, v, age):
    """물에 떨어진 자리에서 튀는 작은 물(옆에서 본 것): 솟고, 벌어지고, 방울만 남는다"""
    a = _blank(24, 24)
    for i in range(9):
        lean, up, late = (i - 4) / 4 * r(0.7, 1.0), r(0.7, 1.15) * (1 - 0.35 * abs(i - 4) / 4), 0.10 * r()
        for back in range((5, 3, 1)[age]):
            q = (0.42, 0.70, 0.95)[age] - late - 0.05 * back
            x, y = 12 + 13 * lean * q, 23 - 60 * up * q * (1 - q * 0.86)
            if 0 <= y < 23.5 and 0 <= x < 24:
                a[int(y), int(x)] = (*(FOAM if back < 2 else PALE), 255)
                if age == 0 and x + 1 < 24:
                    a[int(y), int(x) + 1] = (*PALE, 255)
    return a


# 언월도와 큰 손이 지나온 자리(글꼴 trail2.FONT2 의 글자). 1페이즈의 결과 같은 빛깔이지만 줄은 넷뿐이고 가늘다. a 와 b 는 끊긴 곳만 다르다
# (바깥 가장자리에서의 깊이(텍셀) 처음, 끝, 빛깔(build_raiden_fx 의 이름), 막의 진하기, 테두리까지 겹친 진하기, 이어진 곳: 조각의 너비 0 ~ 1)
ALL = ((0, 1),)
RIMS = ((0, 1.2, 'RIM', 0.50, 0.78, ALL), (1.2, 3.1, 'VIOLET', 0.46, 0.66, ALL))
STREAKS = {
    'a': (*RIMS, (3.1, 4.2, 'DUSK', 0.36, 0.36, ((0, 0.62), (0.76, 1))), (11.2, 12.3, 'PALE_V', 0.50, 0.60, ((0, 0.34), (0.45, 1))), (12.3, 13.4, 'VIOLET', 0.46, 0.52, ((0, 0.30), (0.50, 1))),
          (25.0, 26.1, 'LILAC', 0.46, 0.46, ((0.18, 0.88),)), (42.0, 43.1, 'LILAC', 0.36, 0.36, ((0, 0.52),))),
    'b': (*RIMS, (3.1, 4.2, 'DUSK', 0.36, 0.36, ((0.12, 1),)), (11.2, 12.3, 'PALE_V', 0.50, 0.60, ((0, 0.78), (0.92, 1))), (12.3, 13.4, 'VIOLET', 0.46, 0.52, ((0.06, 0.70),)),
          (25.0, 26.1, 'LILAC', 0.46, 0.46, ((0, 0.40), (0.62, 1))), (42.0, 43.1, 'LILAC', 0.36, 0.36, ((0.30, 1),))),
    'hand': ((3.0, 4.6, 'PALE_V', 0.50, 0.50, ((0, 0.72),)), (4.6, 6.2, 'VIOLET', 0.40, 0.40, ((0, 0.72),)), (19.0, 20.4, 'LILAC', 0.36, 0.36, ((0.30, 1),)), (32.0, 33.4, 'PALE_V', 0.42, 0.42, ((0, 0.40), (0.55, 1))),
             (46.0, 47.4, 'LILAC', 0.36, 0.36, ((0.10, 0.80),)), (58.0, 59.6, 'VIOLET', 0.40, 0.40, ((0.24, 1),)), (59.6, 61.2, 'PALE_V', 0.50, 0.50, ((0.24, 1),))),
}


def letter(K, name):
    """trail2 의 한 글자: K.CELL 줄의 RGBA. 텍셀의 진하기는 build_raiden_fx.paint 와 같은 셈이다(불투명도가 반까지뿐이라 갑절로 적는다)"""
    rim, name = name.startswith('rim_'), name.removeprefix('rim_')
    share, n = int(name[3:5]) / 100 if name.startswith('fan') else 0, K.CELL
    half, grain, rows = math.radians(T2.ARC2 / 2), STREAKS['hand' if name == 'hand' else name[-1]], []
    for j in range(n):
        row = []
        for i in range(n):
            x, w = (i + 0.5) / n, (j + 0.5) / n
            if share:                                            # 도는 점에서 본 자리: 바깥 가장자리는 활처럼 굽었고 양옆은 도는 점으로 모인다
                X, Y = (2 * x - 1) * math.sin(half), 1 - w * share
                x, w = 0.5 + math.atan2(X, Y) / half / 2, (1 - math.hypot(X, Y)) / share
            hit = next((g for g in grain if g[0] <= w * n < g[1] and any(p <= x <= q for p, q in g[5])), None)
            a = 0 if not hit else 1 - (1 - hit[4]) / (1 - hit[3]) if rim else hit[3]
            row.append((*getattr(K, hit[2]), round(255 * min(a * 255 / T2.T.FULL, 1))) if a > 0.02 else (0, 0, 0, 0))
        rows.append(row)
    if not any(row[-1][3] for row in rows):
        rows[0][-1] = (*K.DUSK, 1)                               # 글자의 너비는 마지막으로 그려진 칸까지다
    return rows


PICS = {
    'home': (264, 64, 4, ('full', 'thin', 'left', 'last'), home),
    'zap': (72, 72, 4, ('full', 'thin', 'left', 'last'), zap),
    'pop': (160, 160, 3, ('full', 'thin', 'left', 'last'), pop),
    'thread': (72, 448, 4, ('full',), thread),
    'ring_a': (72, 16, 4, ('full', 'thin'), ring_a),
    'ring_b': (72, 24, 4, ('full', 'thin'), ring_b),
    'hide': (24, 24, 4, (0, 1), hide),
    'cord': (16, 40, 2, (0,), cord),
    'plip': (24, 24, 3, (0, 1, 2), plip),
}
COLS = {'home': 2, 'zap': 8, 'pop': 4, 'thread': 4, 'ring_a': 2, 'ring_b': 2, 'hide': 8, 'cord': 2, 'plip': 9}
V.SEED.update({n: 1700 + 37 * i for i, n in enumerate(PICS, len(V.PICS))})
V.PICS.update(PICS)                                             # 1페이즈의 표에 잇는다: 그림 · 모델 · 아이템 정의를 쓰는 일은 bolts 가 한다
V.COLS.update(COLS)


# =====================================================================================================================
# 2. 모델
def _home(v, f):
    """길이 1로 적은 누운 한 장(그림의 위 = 부른 쪽의 왼편). 가닥은 앞 위로 오르고 카메라는 뒤 위에 있으므로 옆에서도 아래에서도 이 장의 결을 옆으로 보는 일이 없다: 두 장을 엇걸면 가닥이 둘로 보인다"""
    return [((0, 0, 0.5), (0, 0, 0.5), ((1, -1)[v // 4] * 32 / 48, 0, 0), 'home', v % 4, f, 0)]


def _thread(v, f):
    """한 틱에 다 내려와 있고, 나이마다 다른 가닥이다: 일곱 틱 내내 살아 있다. 물 위에는 아무것도 그리지 않는다"""
    return [((0, 7.0, 0), (36 / 64 * (1, -1)[f % 2], 0, 0), (0, 7.0, 0), 'thread', (v + f) % 4, 0, 0)]


CUTS = (4, 8, 15, 26, 40, 66)                                   # 고리를 나누는 토막의 수: 넓어질수록 많다. 그림(1.5칸)이 제 길이 가까이로 놓인다: 눌리면 낙서가 된다
WIDE = (0.8, 2.0, 3.6, 6.4, 10.4, 17.2)                         # 그 나눔을 쓰는 반지름의 끝(칸): 토막은 0.6 ~ 1.96칸
SWAY = (0.20, 0.20, 0.15, 0.12, 0.10, 0.10)                     # 마디가 제자리에서 어긋나는 몫(토막의 길이에 대해)
LEAK = (0.0, 0.06, 0.12, 0.20, 0.28, 0.36)                      # 빠진 토막의 몫: 넓어질수록 끊긴다. 두 토막을 잇달아 비우지는 않는다(빈자리는 안전한 곳이 아니다)
UP, LIE = 16 / 48, 24 / 48                                      # 그림 두 장의 높이와 너비(칸)


def _ring(v, f):
    """반지름 1 의 둘레. 마디마다 안팎으로 어긋난 꺾인 선이고, 토막마다 물 위에 선 띠와 누운 띠가 한 장씩이다. 앞 = z"""
    P = V._paint()
    r, n = P.Rng(4100 + 31 * v + 7 * f), CUTS[f]
    mid = math.sqrt(WIDE[f] * (WIDE[f - 1] if f else 0.4))      # 이 나눔이 보이는 동안의 가운데 반지름: 옆으로 늘어나는 만큼을 미리 나누어 적는다
    at = []
    for i in range(n):
        t, k = math.tau * (i + r(-SWAY[f], SWAY[f])) / n, 1 + (r(-0.16, 0.16) if r() < 0.8 else r(-0.32, 0.32)) / mid
        at.append((k * math.sin(t), k * math.cos(t)))
    out, gap = [], False
    for i, (p, q) in enumerate(zip(at, at[1:] + at[:1])):
        gap = not gap and r() < LEAK[f]
        if gap:
            continue
        x, z, dx, dz, flip = (p[0] + q[0]) / 2, (p[1] + q[1]) / 2, (q[0] - p[0]) / 2, (q[1] - p[1]) / 2, int(r() < 0.5)
        n_, look = math.hypot(x, z), int(f == 5)
        out.append(((x, UP / 2 - 0.09, z), (dx, 0, dz), (0, UP / 2, 0), 'ring_a', int(r(0, 3.999)), look, flip))
        out.append(((x, 0.035 + 0.004 * (i % 3), z), (dx, 0, dz), (x / n_ * LIE / 2 / mid, 0, z / n_ * LIE / 2 / mid), 'ring_b', int(r(0, 3.999)), look, flip))
    return out


def _scrap(pic, half, high, back=None):
    """가죽 · 끈 한 장. 뒷면의 그림이 다르면 두 장을 등지게 붙인다"""
    def faces(v, f):
        front = ((0, 0, 0), (half, 0, 0), (0, high, 0), pic, v, 0, 0)
        return [front] if back is None else [(*front, 1), ((0, 0, 0), (-half, 0, 0), (0, high, 0), pic, v, back, 0, 1)]
    return faces


def way(start, v, t):
    """던져진 뒤 t 틱에 있는 자리"""
    e = (1 - math.exp(-DRAG * t)) / DRAG
    return start[0] + v[0] * e, start[1] + (v[1] + G / DRAG) * e - G / DRAG * t, start[2] + v[2] * e


def lands(start, v):
    return next(t for t in range(99) if way(start, v, t)[1] < -DRUM_H)


FALLS = sorted((lands(p, v), way(p, v, lands(p, v))) for _pic, p, v, _s, _k in PIECES[:4])      # 물에 떨어지는 때와 자리


def _plips(v, f):
    """조각이 떨어진 자리마다 튀는 작은 물. 첫 나이는 비었다(아직 날고 있다). 그 뒤는 나이 하나에 한 틱이고 자리마다 세 나이를 산다"""
    out = []
    for i, (t, (x, _y, z)) in enumerate(FALLS):
        age = f - 1 - (t - FALLS[0][0])
        if f and 0 <= age < 6:
            for a in (0.5, 0.5 + math.pi / 2):
                out.append(((x, 0.21, z), (0.24 * math.cos(a), 0, 0.24 * math.sin(a)), (0, 0.24, 0), 'plip', (v + i) % 3, age // 2, 0))
    return out


MODELS = {
    'home': (1.0, 8, 4, _home),
    'zap': (1.0, 8, 4, V._disc('zap', 36 / 72, (0, 160))),
    'pop': (1.2, 6, 4, V._disc('pop', 80 / 46, (0, 170))),
    'thread': (9.4, 4, 7, _thread),
    'ring': (1.25, 3, len(CUTS), _ring),
    'hide': (1.0, 4, 1, _scrap('hide', 12 / 64, 12 / 64, 1)),
    'cord': (1.0, 2, 1, _scrap('cord', 8 / 64, 20 / 64)),
    'plips': (4.0, 3, FALLS[-1][0] - FALLS[0][0] + 7, _plips),
}
V.MODELS.update(MODELS)
V.FIT.update({n: m[0] for n, m in MODELS.items()})
V.BEAT.update(home=2, ring=3)
V.AGES['ring'] = (1, *(math.floor(w / 0.4) + 1 for w in WIDE[:-1]))      # 고리의 아이템의 개수 = 반지름 / 0.4
V.PLAIN.update(('hide', 'cord', 'plips'))


# =====================================================================================================================
# 3. 명령
def fly(name, start, v, spin, size, seed):
    """물건 하나가 북에서 날아가 물에 든다"""
    r = V._paint().Rng(7000 + seed)
    first, axis = V.after(V.turn((0, 1, 0), r(-60, 60)), V.turn((0, 0, 1), r(0, 360))), (r(-1, 1), r(-0.5, 0.5), r(-1, 1))
    ts = range(0, lands(start, v) + 3, 2)
    steps = [f'transformation:{{translation:{V._v(way(start, v, t))},left_rotation:{V._v(V.after(V.turn(axis, spin * t), first))}}},start_interpolation:0,interpolation_duration:2,PortalCooldown:{FAR}' for t in ts]
    return V.card(name, (1,) + (2,) * (len(ts) - 1), size, at=start, rot=first, steps=steps)


def effects(K, inner):
    """api2.FX2 의 효과들: 이름 -> (설명, 줄). K = build_raiden_fx 의 물 · 불티(flat jet drop spark)와 시계를 돌리는 줄(BORN CLOCK), inner = 안에서만 부르는 함수(여기에 더한다)"""
    from mboss_raiden import api
    here = f'@e[type=minecraft:item_display,tag={V.FRESH},distance=..0.1]'
    aim, level = f'tp {here} ~ ~ ~ ~ ~', f'execute rotated ~ 0 run tp {here} ~ ~ ~ ~ ~'
    wide = 0.4 * V.FIT['ring']
    fn, tag = f'{api.NS}fx/e/p2/', '","'.join((api.TAGS['fx'], RING, V.CARD, 'rlk_room', 'rlk_mb_aux'))
    floor = lambda n: f'execute positioned ~ {api.CY} ~ rotated ~ 0 run function {fn}{n}'      # noqa: E731
    out = {}
    out['home'] = ('막아 낸 번개가 북으로 돌아간다: 칼에서 북까지 이어진 굵은 가닥. 부딪친 자리에서 맨 위의 북을 보고(facing) 부른다. {l} = 북까지의 거리(10분의 1칸, 정수). 칼 쪽부터 꺼진다. 4틱', [
        '$' + V.card('home', (1, 1, 1, 1), ('1f', '1f', '$(l)e-1f')), aim, K.CLOCK])
    out['zap'] = ('돌아온 번개가 북의 가죽 위로 튄다. 맨 위의 북의 가운데(자리 표의 top)에서 부른다. 방향은 쓰지 않는다. 5틱', [V.card('zap', (1, 1, 2, 1), 1.7, bb='center', at=(0, 0, 0.30), extra=()), K.CLOCK])
    out['tear'] = ('가죽이 한 줄 찢어진다: 조각 넷이 북의 앞에서 떨어져 물에 든다. 맨 위의 북의 가운데에서, 몸이 보는 쪽을 보고 부른다', [
        # 가죽(가운데에서 0.16)보다 0.3칸 앞에서 시작한다: 막힌 타의 다음 틱에 갑주는 앞으로 기울어 있고, 부르는 자리가 그만큼 뒤여도 조각이 고리에 가리지 않는다
        fly('hide', (-0.05, 0.05, 0.47), (-0.10, 0.12, 0.20), 21, 0.85, 1), fly('hide', (0.07, 0.02, 0.47), (0.12, 0.08, 0.16), -17, 1.00, 2),
        fly('hide', (-0.02, -0.07, 0.47), (-0.03, 0.16, 0.27), 26, 0.70, 3), fly('hide', (0.05, -0.09, 0.47), (0.05, 0.0, 0.12), -24, 0.80, 4), level, K.CLOCK])
    out['beat'] = ('북채가 가죽을 친 자리: 돌아온 번개(zap)와 같은 획이 가죽에서 테 밖으로 달린다. 맨 위의 북의 가운데에서 부른다. 방향은 쓰지 않는다. 크기는 여덟 칸 밖의 카메라에서 정했다: 북은 화면에서 28점이고, 그만한 번개는 밝은 하늘 앞에서 보이지 않는다. 4틱', [V.card('zap', (1, 1, 1, 1), 2.0, bb='center', at=(0, 0, 0.30), extra=()), K.CLOCK])
    out['crack'] = ('북이 터진 자리의 번개: 테에서 밖으로 크게 갈라진다. 카메라 쪽으로 당겨 놓은 표식에서 부른다. 방향은 쓰지 않는다. 6틱', [V.card('pop', (1, 2, 2, 1), 1.6, bb='center', extra=()), K.CLOCK])
    out['spear'] = (f'2페이즈의 번개 창 하나({{i}} = 0 ~ 4): 1페이즈의 lance 와 같은 그림이 {V._n(BIG)}배로 떠 있다. 나머지는 lance 와 같다', [
        '$' + V.card('lance', (1, 1, 1, 1, 76), 0.2 * V.SPEAR * BIG, tags=(api.LANCE_TAG, f'{api.LANCE_TAG}$(i)'), steps=V.growing(V.SPEAR * BIG)), aim, K.CLOCK])
    out['burst'] = ('가죽이 터진다: 가죽 조각과 끈의 끝이 앞으로 날아 물에 떨어지고, 아래의 물이 둥글게 밀린다. 맨 위의 북의 가운데에서, 몸이 보는 쪽을 보고 부른다', [
        *[fly(*p, 11 + i) for i, p in enumerate(PIECES)], level, floor('burst'), K.CLOCK])
    first = FALLS[0][0] - 1
    inner['p2/burst'] = [K.flat('ring', 3.6), K.flat('foam', 2.2, grow=(0.45, 0.85)), V.card('plips', (first,) + (1,) * (MODELS['plips'][2] - 1), 1.0), level, K.BORN]
    out['metal'] = ('갑주에 칼이 부딪친 불티 셋. 부딪친 자리에서 부른다. 세 모양이 번갈아 나온다', [
        'scoreboard players add #rdfV tmp 1', 'execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0', *[f'execute if score #rdfV tmp matches {i} run function {fn}metal_{i}' for i in range(3)], K.BORN])
    for i, fan in enumerate((((58, 30, 0.62, 0.26), (-42, 50, 0.54, 0.21), (128, 8, 0.46, 0.18)), ((-64, 24, 0.64, 0.26), (24, 58, 0.50, 0.19), (-128, 36, 0.48, 0.20)), ((88, 44, 0.58, 0.23), (-86, 12, 0.60, 0.24), (-12, 66, 0.46, 0.18)))):
        inner[f'p2/metal_{i}'] = [K.spark(*f, 160 + 3 * i + k) for k, f in enumerate(fan)]
    out['thread'] = ('벼락에 앞서 하늘에서 내려온 실 한 가닥: 한 틱에 내려와 일곱 틱 동안 떨린다. 벼락이 떨어질 자리의 바닥에서 부른다. 방향은 쓰지 않는다. 옮기는 일은 모듈이 tp 로 한다(한 틱에 한 번, 미끄러진다)', [
        V.card('thread', (1,) * 7, 1.0, tags=(api2.THREAD_TAG,), bb='vertical', glide=1, extra=()), K.CLOCK])
    out['gust'] = ('큰 날이 지나간 바람에 앞의 물이 활처럼 밀려 간다. 몸의 발밑에서, 몸이 보는 쪽을 보고 부른다', [floor('gust')])
    inner['p2/gust'] = [K.flat('push', 5.4, 2.4, 1.8, (0.55, 0.84), 1.3), *[f'execute positioned ^{x} ^ ^{z} run {K.jet(i % 2, w, h)}' for i, (x, z, w, h) in enumerate(((1.5, 2.3, 0.7, 0.36), (-1.7, 2.1, 0.8, 0.42), (0.3, 2.9, 0.6, 0.30)))],
                        K.drop(-24, 1.5, 0.5, 0.040, 91), K.drop(31, 1.8, 0.4, 0.036, 92, K.BLUE), K.BORN]
    out['clap'] = ('두 손바닥이 만나 튀는 번개와 물보라. 두 손바닥의 가운데(높이 그대로)에서, 몸이 보는 쪽을 보고 부른다', [V.card('burst_l', (1, 2, 1, 1), 1.0, bb='center', extra=()), V.card('pop', (1, 1, 1), 0.8, bb='center', extra=()), floor('clap'), K.CLOCK])
    side = lambda x, *k: f'execute positioned ^{x} ^ ^ run {K.jet(*k)}'      # noqa: E731
    inner['p2/clap'] = [K.flat('ring', 3.0), K.flat('foam', 1.8, grow=(0.4, 0.85)), side(0.35, 0, 1.0, 0.95), side(-0.35, 1, 0.95, 0.80), K.drop(80, 1.0, 0.7, 0.042, 95), K.drop(-96, 0.9, 0.8, 0.040, 96), K.drop(170, 0.7, 0.5, 0.034, 97, K.BLUE), K.BORN]
    out['ring'] = (f'퍼지는 번개 고리: 한 번 부르면 패턴의 틱마다 {V._n(R["speed"])}칸씩 {V._n(R["to"])}칸까지 스스로 넓어진다(난이도의 빠르기를 따른다). 고리의 가운데의 바닥(몸 앞 {V._n(R["at"][2])}칸)에서, 몸이 보는 쪽을 보고 부른다', [
        f'summon minecraft:item_display ~ ~ ~ {{Tags:["{tag}","{NEW}"],billboard:"fixed",item_display:"none",brightness:{{sky:15,block:15}},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,'
        f'transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:{V._v((wide, V.FIT["ring"], wide))},right_rotation:[0f,0f,0f,1f]}},item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{V.NS}ring"}}}}}}',
        f'execute rotated ~ 0 as @e[type=minecraft:item_display,tag={NEW},distance=..0.1] run function {fn}ring_new', K.CLOCK, f'schedule function {fn}ring 1t replace'])
    of = f'@e[type=minecraft:item_display,tag={RING}'
    inner['p2/ring_new'] = ['# @s = 새 고리. data.w = 떠난 패턴의 틱', 'tp @s ~ ~ ~ ~ ~', f'scoreboard players set @s {api.OBJ} 60', f'execute store result entity @s data.w int 1 run scoreboard players get #pt {api.OBJ}', f'tag @s remove {NEW}']
    inner['p2/ring'] = ['# 퍼지는 고리의 시계: 고리가 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다', f'execute unless entity {of},limit=1] run return 0', f'execute unless score #btHold cb matches 1 as {of}] at @s run function {fn}ring_go', f'schedule function {fn}ring 1t replace']
    inner['p2/ring_go'] = [
        '# @s = 고리(그 자리와 방향): 다음 틱에 있을 자리까지 한 틱에 넓어진다. 아이템의 개수 = 반지름 / 0.4 = 2 × 걸음 + 1. 패턴의 틱이 두 걸음 갔으면 두 걸음, 멈추어 있으면(시험) 한 걸음',
        'execute store result score #rdfO tmp run data get entity @s item.count', 'execute store result score #rdfA tmp run data get entity @s data.w', f'scoreboard players operation #rdfN tmp = #pt {api.OBJ}', 'scoreboard players operation #rdfN tmp -= #rdfA tmp',
        'scoreboard players operation #rdfN tmp += #rdfN tmp', 'scoreboard players add #rdfN tmp 3', 'scoreboard players operation #rdfA tmp = #rdfO tmp', 'scoreboard players add #rdfA tmp 2', 'scoreboard players operation #rdfN tmp > #rdfA tmp',
        f'execute if score #rdfN tmp matches {int(R["to"] / 0.4) + 1}.. run return run kill @s', 'execute store result entity @s item.count int 1 run scoreboard players get #rdfN tmp',
        *[f'execute store result entity @s transformation.scale[{i}] float {V._n(wide)} run scoreboard players get #rdfN tmp' for i in (0, 2)], 'data merge entity @s {start_interpolation:0,interpolation_duration:1}',
        '# 지나간 자리에서 튀는 물', *[f'execute if score #rdfO tmp matches ..{c - 1} if score #rdfN tmp matches {c}.. run function {fn}ring_{i}' for i, (c, _a) in enumerate(SPRAY)]]
    for i, (c, turns) in enumerate(SPRAY):
        inner[f'p2/ring_{i}'] = [*[f'execute positioned ^{V._n(0.4 * c * math.sin(math.radians(a)))} ^ ^{V._n(0.4 * c * math.cos(math.radians(a)))} run {K.jet((i + k) % 2, w, h)}' for k, (a, w, h) in enumerate(turns)], K.BORN]
    assert set(out) == set(api2.FX2), set(out) ^ set(api2.FX2)
    assert (R['from'], R['speed']) == (0.4, 0.8)
    return out


# =====================================================================================================================
# 4. 소리(api2.SOUNDS2). 모두 바닐라다
# 북과 찢어지는 소리는 플레이어의 자리에서 낸다(NEAR): 북은 듣는 자리(카메라)에서 8칸쯤이라 거기서 내면 반으로 줄고, 이 소리는 거리로 재는 것이 아니라 박자로 듣는 것이다. 갑주가 떠나는 소리(away)도 화면 전체가 하얘지는 때라 거기서 낸다
PITCH = (0.68, 0.72, 0.77, 0.82, 0.88)                          # 다섯 북의 높이: 터질 때마다 다음 북이 반음쯤 높다
KICK, STOMP, DOOR = 'block.note_block.basedrum', 'entity.ravager.step', 'entity.zombie.attack_wooden_door'
CRACK, CLAP, TICK, HISS = 'entity.firework_rocket.blast', 'entity.firework_rocket.large_blast', 'entity.bee.sting', 'block.redstone_torch.burnout'      # 번개의 소리는 1페이즈의 것(sounds.py)
NEAR = ('clack', 'tear', 'burst', 'hum', 'wind', 'away')
HUM2, BOOM2 = 2, 1                                              # 북이 우는 것(home)은 부른 지 2틱 뒤, 번개가 북에 닿은 때 들린다. 터지는 것(burst)은 1틱 뒤: 타격 다음 틱에 부르므로 플레이어의 패링 소리의 첫 0.1초를 덮지 않는다


def don(p):
    """북 한 번. p = 낮은 울림의 높이. 울림 하나로는 소리 블록이다: 가죽을 치는 몸통과 나무 테의 소리를 겹친다"""
    return (KICK, 1.0, p), (DOOR, 0.5, p * 1.38), (STOMP, 0.4, p * 1.38)


SOUNDS = {
    'clack': (('block.note_block.hat', 0.9, 0.8), ('block.nether_wood.hit', 0.9, 2.0), ('block.wood.hit', 0.9, 2.0)),
    'tear': (('entity.painting.break', 0.8, 0.65), ('item.axe.strip', 0.9, 0.7), ('block.cobweb.break', 0.7, 0.7)),
    'burst': ((DOOR, 0.9, 0.6), (KICK, 1.0, 0.55), (CLAP, 0.8, 0.7), ('entity.zombie.break_wooden_door', 0.6, 0.8), ('item.lead.break', 0.9, 0.8)),
    'home': ((CRACK, 0.4, 1.6), (HISS, 0.2, 1.6)),
    'home_hum': ((KICK, 0.65, 0.9), (STOMP, 0.25, 1.1), (TICK, 0.35, 1.7)),
    'metal': (('block.netherite_block.hit', 0.7, 1.5), ('block.copper.hit', 0.9, 1.0)),
    'swing_g': (('entity.ender_dragon.flap', 0.5, 0.8), ('item.spear.attack', 0.6, 0.7)),
    'swing_g_big': (('entity.ender_dragon.flap', 0.7, 0.6), ('item.spear.attack', 0.8, 0.55)),
    'swing_h': (('entity.ender_dragon.flap', 0.6, 0.55), ('entity.player.attack.sweep', 0.3, 0.5)),
    'strike_g': (('item.trident.hit_ground', 0.5, 0.6), ('block.heavy_core.place', 0.9, 0.7)),
    'strike_h': (('block.heavy_core.place', 0.9, 0.6), (STOMP, 0.35, 0.8)),
    'ring': ((CLAP, 0.6, 1.2), (HISS, 0.4, 1.2)),
    'clap': ((CLAP, 0.8, 0.9), ('block.heavy_core.place', 1.0, 0.6), (CRACK, 0.5, 1.5), (STOMP, 0.4, 0.7)),
    'notch': (('block.iron_door.close', 0.8, 0.6), ('block.heavy_core.place', 1.0, 0.7), ('block.chain.place', 0.6, 0.7)),
    'reel': (('entity.iron_golem.damage', 0.5, 0.6), ('block.chain.place', 0.7, 0.6), (STOMP, 0.6, 0.6)),
    'away': (('entity.lightning_bolt.impact', 1.0, 0.8), ('entity.lightning_bolt.thunder', 0.8, 1.1), ('item.trident.thunder', 0.7, 0.9)),
    'hum': ((KICK, 0.3, 0.6), (STOMP, 0.12, 0.7)),
    'wind': (('item.elytra.flying', 0.7, 0.7),),                # 14.6초(292틱): 290틱마다 다시 부르면 이어진다
}


def sounds(K, inner):
    """api2.SOUNDS2 의 소리들: 이름 -> 줄"""
    from mboss_raiden import api
    L, fn, near = K.L, f'{api.NS}fx/e/p2/', 'execute at @a[tag=player,limit=1] run '
    out = {n: [(near if n in NEAR else '') + L.sound(*x) for x in layers] for n, layers in SOUNDS.items()}
    out['don'] = ['# {p} = 북의 번호 1 ~ 5(#dk + 1)', '$scoreboard players set #rdfN tmp $(p)', *[f'execute if score #rdfN tmp matches {m} at @a[tag=player,limit=1] run function {fn}don_{i}' for i, m in enumerate(('..1', 2, 3, 4, '5..'), 1)]]
    for i, p in enumerate(PITCH, 1):
        inner[f'p2/don_{i}'] = [L.sound(*x) for x in don(p)]
    inner['p2/home_hum'], inner['p2/burst_snd'] = [near + x for x in out.pop('home_hum')], out['burst']
    out['home'].append(f'schedule function {fn}home_hum {HUM2}t replace')
    out['burst'] = [f'schedule function {fn}burst_snd {BOOM2}t replace']
    out['metal'] = ['scoreboard players add #rdfW tmp 1', 'execute unless score #rdfW tmp matches 0..3 run scoreboard players set #rdfW tmp 0',      # 네 높이를 돌아가며
                    *[f'execute if score #rdfW tmp matches {i} run {L.sound(e, v, q * k)}' for i, k in enumerate((1.0, 0.89, 1.06, 0.94)) for e, v, q in SOUNDS['metal']]]
    assert set(out) == set(api2.SOUNDS2), set(out) ^ set(api2.SOUNDS2)
    return out
