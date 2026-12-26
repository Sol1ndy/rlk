"""번개의 모양: 그림(PICS) → 모델(MODELS) → 아이템 정의(rlk:mboss_rd/<이름>) → 명령(card).

번개 한 장은 item_display 하나다. 아이템 정의는 두 겹의 range_dispatch 다
  바깥 minecraft:compass(target none, wobble): 값이 엔티티마다 다르고 틱마다 조금씩 흔들린다 → 같은 모습이 이어 나오지 않고, 살아 있는 동안 한두 번 다른 가닥으로 튄다. 명령이 하나도 들지 않는다
  안쪽 minecraft:count: 아이템의 개수 = 나이(1 막 친 것, 2 …)
모델의 틀 = 부른 자리의 틀: x 왼쪽, y 위, z 앞(칸). 모델 공간은 ±1.5칸이라 큰 것은 fit 으로 나누어 적고 디스플레이의 크기로 되돌린다(FIT).
빛은 스스로 난다: tint 0xFFFDFC 는 아이템 셰이더가 읽는 표지다(등불의 그늘을 받지 않는다. tools/scarlet_item.vsh).
"""
import math

NS = 'rlk:mboss_rd/'
TINT = 0xFFFDFC


def _paint():
    from raiden_fx import paint                                 # numpy 는 리소스팩을 쓸 때만 든다
    return paint


# =====================================================================================================================
# 1. 그림. 이름: (너비, 높이, 가지 수, 나이마다의 모습(paint.LOOK), 가닥을 짓는 함수(r, 몇 번째) -> [Strand])

def arc(r, v):
    """둘레를 스쳐 튀는 가는 가닥 둘. 가운데는 비어 있다"""
    P, c, a = _paint(), (36, 36), r(0, 360)
    long, short = ((128, 62), (100, 92), (150, 44), (112, 74))[v]
    s = P.grow(P.Strand(P.ring(c, r(21, 24), a, long, r, 8, 0.36, r(-0.1, 0.12)), 1.3, tip=0.5, both=True), r, ((r(0.25, 0.42), r(10, 13), 1), (r(0.6, 0.72), r(8, 11), 1)))
    return s + P.grow(P.Strand(P.ring(c, r(15, 19), a + 190 + r(-20, 20), short, r, 7, 0.40, r(0.05, 0.4)), 1.0, tip=0.6, both=True), r, ((0.5, r(8, 11), 1),))


def burst(half):
    """작은 매듭에서 갈라져 나가는 가늘고 긴 가지 셋과 짧은 것 셋넷. 길이가 저마다 다르다. half = 그림의 반 너비(텍셀): 크게 부르는 것은 그림도 커서 가닥이 굵어지지 않는다"""
    def pic(r, v):
        P, a, out, fine = _paint(), r(0, 6.283), [], half > 80
        for size, turn in (((1.0, 0.0), (0.72, 2.35), (0.90, 3.75), (0.40, 0.85), (0.30, 5.2), (0.24, 1.6)), ((1.0, 0.0), (0.92, 1.9), (0.58, 3.05), (0.78, 4.4), (0.28, 1.05), (0.32, 5.5)),
                           ((1.0, 0.0), (0.66, 1.35), (0.94, 2.9), (0.36, 4.0), (0.62, 4.9), (0.26, 0.6)), ((0.96, 0.0), (1.0, 3.3), (0.54, 1.6), (0.66, 5.1), (0.30, 2.5), (0.24, 4.2)))[v]:
            big, t, n = size > 0.5, a + turn + r(-0.16, 0.16), (half - 4) * size * r(0.94, 1.0)
            twigs = ((r(0.32, 0.45), n * r(0.28, 0.38), 0), (r(0.56, 0.7), n * r(0.2, 0.3), 0), *(((r(0.74, 0.84), n * r(0.12, 0.2), 0),) if fine else ())) if big else ()
            out += P.bolt((half + 1.5 * math.cos(t), half + 1.5 * math.sin(t)), (half + n * math.cos(t), half + n * math.sin(t)), r, (1.9 if size > 0.93 else 1.5) if big else 0.9, 0.36, twigs, (11 if fine else 8.5) if big else 6,
                          r(-0.11, 0.11) * half if big else 0, 0, 0.62, (2 if fine else 1) if big else 0, 0.35)
        return out
    return pic


def cut(r, v):
    """날이 그은 길의 끝에서 앞으로 뜯겨 나가는 가지 넷. 뿌리 = 왼쪽 가운데, 날이 가는 쪽 = 오른쪽"""
    P, out = _paint(), []
    fan = (((40, 88, 1.1), (13, 126, 1.8), (-15, 100, 1.4), (-43, 62, 0.8)), ((31, 104, 1.4), (3, 130, 1.8), (-24, 84, 1.1), (54, 50, 0.8)), ((46, 66, 0.8), (21, 112, 1.4), (-7, 128, 1.8), (-35, 84, 1.1)), ((26, 128, 1.8), (-3, 92, 1.1), (-30, 108, 1.4), (52, 60, 0.8)))[v]
    for a, n, w in fan:
        a, x, y = math.radians(a + r(-4, 4)), 6 + r(0, 16), 56 - a * 0.22
        out += P.bolt((x, y), (min(140, x + n * math.cos(a)), max(5, min(107, y - n * math.sin(a)))), r, w, 0.34, ((r(0.3, 0.45), n * r(0.24, 0.36), 0), (r(0.55, 0.7), n * r(0.18, 0.28), 0)), 10, r(-9, 9), 0, 0.6, 1, 0.25)
    return out


def sky_bolt(r, v):
    """하늘에서 바닥까지의 가는 번개: 옆가지 넷. 사라질 때는 바닥 쪽이 남는다"""
    P, h = _paint(), 447
    s, side = P.Strand(P.bent((64 + r(-32, 32), -6), (64, h), r, 58, 12, 0.34, 0.32), 2.3, 1.6, tip=0.12, stay='end'), r.side()
    return P.grow(s, r, ((r(0.10, 0.20), r(64, 90), -side), (r(0.28, 0.40), r(90, 124), side), (r(0.50, 0.62), r(64, 96), -side), (r(0.76, 0.84), r(30, 46), side)), 4, 12, (16, 38), 0.1)


def pillar(r, v):
    """굵은 번개: 크게 꺾이며 내려오는 굵은 가닥 하나, 그 마디에서 갈라졌다가 아래에서 다시 만나는 가닥 셋, 바깥으로 튀는 가는 가지들"""
    P, h, side = _paint(), 447, r.side()
    main = P.Strand(P.bent((96 + r(-34, 34), -6), (96, h), r, 62, 12, 0.32, 0.36), 4.2, 2.8, tip=0.1, stay='end')
    last = len(main.pts) - 1
    out = P.grow(main, r, tuple((t + r(-0.05, 0.05), r(58, 104), side * (-1) ** i) for i, t in enumerate((0.12, 0.30, 0.47, 0.64, 0.82))), 3, 12, (18, 46), 0.1)
    for i, (t0, t1, w) in enumerate(((0.02, 0.42, 2.4), (0.24, 0.72, 1.9), (0.56, 0.97, 2.2))):
        a, b = (min(last, max(0, round((t + r(-0.04, 0.04)) * last))) for t in (t0, t1))
        loop = P.Strand(P.jag(main.pts[a], main.pts[b], 0.40, r, 15, -side * (-1) ** i * r(17, 30)), w, w * 0.8, 1, 0.1, mother=main, root=a / last)
        out += P.grow(loop, r, ((r(0.35, 0.6), r(36, 62), side * (-1) ** i),), 1, 9, (20, 46))
    return out


def up_bolt(r, v):
    """바닥에서 솟는 번개: 가지가 위로 벌어진다. 사라질 때는 위가 남는다"""
    P = _paint()
    s, side = P.Strand(P.bent((64, 447), (64 + r(-22, 22), 4), r, 58, 12, 0.34, 0.32), 2.1, 0.9, tip=0.6, stay='end'), r.side()
    return P.grow(s, r, ((r(0.14, 0.24), r(44, 64), side), (r(0.34, 0.46), r(64, 96), -side), (r(0.56, 0.66), r(52, 76), side), (r(0.76, 0.86), r(28, 44), -side)), 3, 12, (16, 36), 0.1)


def crack(r, v):
    """유리 금: 가운데에서 벋는 곧은 금 일곱여덟(마디가 길고 모난다), 이웃한 금 사이를 곧게 자르는 짧은 금"""
    P, c, a0, rays, out = _paint(), 96.0, r(0, 360), [], []
    sizes = ((1.0, 0.58, 0.9, 0.72, 1.0, 0.5, 0.84), (0.92, 1.0, 0.54, 0.8, 0.62, 1.0, 0.7, 0.48))[v]
    n = len(sizes)
    for i, size in enumerate(sizes):
        a = a0 + 360 / n * (i + r(-0.24, 0.24))
        pts, k, side = [(c + 2 * math.cos(math.radians(a)), c + 2 * math.sin(math.radians(a)))], 2.0, r.side()
        while k < 92 * size - 4:                                # 유리의 금은 번개보다 마디가 길고 덜 흔들린다
            k, side = min(92 * size, k + r(13, 27)), -side
            t = math.radians(a + side * r(3, 11))
            pts.append((c + k * math.cos(t), c + k * math.sin(t)))
        rays.append((a, P.Strand(pts, 2.4 if size > 0.85 else 1.8, 0.4, tip=0.8)))
        out += P.grow(rays[-1][1], r, ((r(0.35, 0.5), r(20, 34), r.side()), (r(0.62, 0.8), r(14, 24), r.side())) if size > 0.6 else (), 0, 13, (28, 50))

    def on(ray, k):                                             # 금 위의, 가운데에서 k 텍셀 떨어진 자리
        return min(ray.pts, key=lambda q: abs(math.hypot(q[0] - c, q[1] - c) - k))
    for i in range(n):
        for k in ((r(26, 36),), (r(24, 32), r(50, 62)))[r() < 0.55]:
            p, q = on(rays[i][1], k), on(rays[(i + 1) % n][1], k * r(0.8, 1.25))
            if 10 < math.hypot(p[0] - q[0], p[1] - q[1]) < 70 and r() < 0.8:
                out.append(P.Strand([p, ((p[0] + q[0]) / 2 + r(-5, 5), (p[1] + q[1]) / 2 + r(-5, 5)), q], 1.1, 0.5, 1, 0.5, True))
    return out


def streak(n):
    """몸이 지나간 길의 가로 번개: 끝에서 끝까지 크게 꺾이며 가는 굵은 가닥 하나, 거기서 갈라졌다가 앞에서 다시 만나는 가는 가닥들, 바깥으로 튀는 가지. 왼쪽 = 떠난 자리(여기부터 사라진다)"""
    def pic(r, v):
        P, side = _paint(), r.side()
        inside = lambda pts: [(x, 24 + 21 * math.tanh((y - 24) / 21)) for x, y in pts]      # 그림 밖으로 나가지 않게 누른다      # noqa: E731
        main = P.Strand(inside(P.jag((3, 24 + r(-5, 5)), (n - 4, 24 + r(-5, 5)), 0.54, r, 18)), 2.4, 0.8, tip=0.35, stay='end')
        out, last = P.grow(main, r, tuple(((i + r(0.2, 0.8)) / (n // 60), r(12, 19), 0) for i in range(n // 60)), 1, 8, (22, 48), 0.05), len(main.pts) - 1
        loops = max(2, round(n / 105))
        for i in range(loops):                                  # 가운데 가닥의 한 마디에서 나와 앞의 다른 마디로 돌아간다
            a, b = (min(last, max(0, round(t * last))) for t in ((i + r(-0.10, 0.15)) / loops, (i + r(0.90, 1.20)) / loops))
            out.append(P.Strand(inside(P.jag(main.pts[a], main.pts[b], 0.42, r, 14, side * (-1) ** i * r(8, 13))), 1.4, 0.8, 1, 0.2, mother=main, root=a / last))
        return out
    return pic


def slash(r, v):
    """지나가며 벤 자리: 날이 간 길을 따라 달린 밝은 가닥 하나, 그것을 넘나드는 가는 가닥 둘, 바깥으로 튀는 갈래 넷다섯. 날이 가는 쪽 = 오른쪽, 바깥 = 위"""
    P, c, big = _paint(), (80, 150), 116
    main = P.Strand(P.ring(c, big, 126, -72, r, 13, 0.16), 2.0, 1.2, tip=0.25, stay='mid')
    twigs = tuple((t + r(-0.05, 0.05), n * r(0.85, 1.15), -1) for t, n in ((0.18, 18), (0.36, 30), (0.52, 40), (0.68, 34), (0.86, 24))[v % 2:])
    out = P.grow(main, r, twigs, 1, 9, (20, 46), 0.2)
    for a, span, rough, w in ((124, -50, 0.62, 1.0), (92, -36, 0.7, 0.9))[:2 - (v == 1)]:
        out.append(P.Strand(P.ring(c, big - r(1, 4), a + r(-5, 5), span, r, 11, rough), w, 0.3, 1, 0.5, True))
    return out


def run_front(r, v):
    """바닥에서 선 갈래(오는 쪽에서 본 것): 높은 것 하나, 낮은 것 둘셋. 플레이어의 곁, 카메라에서 4칸 앞까지 오므로 텍셀이 잘다(1/60칸)"""
    P, out = _paint(), []
    for dx, h, x, w in (((-10, 73, -3, 2.0), (25, 50, 4, 1.5), (-31, 36, -7, 1.0), (36, 18, 10, 0.9)), ((12, 74, 3, 2.0), (-24, 54, -4, 1.5), (34, 32, 9, 1.0), (-37, 17, -12, 0.9)), ((-19, 70, 0, 1.8), (19, 66, 3, 1.8), (-37, 26, -7, 1.0), (39, 29, 9, 1.0)))[v]:
        twigs = ((r(0.26, 0.4), h * r(0.3, 0.42), 0), (r(0.5, 0.62), h * r(0.22, 0.34), 0), (r(0.72, 0.82), h * r(0.14, 0.22), 0)) if h > 45 else ((r(0.4, 0.6), h * 0.35, 0),) if h > 25 else ()
        out += P.bolt((48 + x, 79), (48 + dx + r(-3, 3), 79 - h), r, w, 0.46, twigs, 10, r(-5, 5), 0, 0.65)
    return out


def run_side(r, v):
    """선 갈래를 옆에서 본 것. 오른쪽 = 가는 쪽: 앞으로 기운다"""
    P, out = _paint(), []
    for x, dx, h, w in (((21, 30, 66, 2.0), (45, 28, 45, 1.5), (12, 12, 28, 1.0)), ((30, 33, 67, 2.0), (14, 21, 42, 1.5), (57, 21, 27, 1.0)), ((17, 24, 54, 1.8), (41, 31, 61, 1.8), (63, 15, 21, 0.9)))[v]:
        out += P.bolt((x, 71), (x + dx, 71 - h), r, w, 0.46, ((r(0.3, 0.45), h * r(0.28, 0.4), 0), (r(0.58, 0.72), h * r(0.2, 0.3), 0)) if h > 38 else (), 10, r(-5, 5), 0, 0.65)
    return out


def run_floor(r, v):
    """바닥을 가는 줄기. 오른쪽 = 가는 쪽. 두 끝은 가운데에 닿아 앞뒤의 마디와 이어진다"""
    P = _paint()
    s = P.Strand(P.jag((1, 20), (62, 20), 0.5, r, 10), 2.4, 1.6, tip=0.2, both=True)
    return P.grow(s, r, ((r(0.2, 0.35), r(14, 20), 1), (r(0.45, 0.6), r(13, 19), -1), (r(0.7, 0.8), r(10, 16), 1)), 0, 7, (25, 55))


def shaft(r, v):
    """번개 창의 옆모습. 왼쪽 = 꼬리, 오른쪽 = 끝: 자루는 꺾이고, 끝으로 갈수록 곧고 뾰족하다"""
    P, y, out = _paint(), 20, []
    s = P.Strand(P.jag((3, y + r(-4, 4)), (68, y), 0.42, r, 9) + [(113, y + 0.5)], 2.0, 0.9, tip=0.4)
    out += P.grow(s, r, ((r(0.10, 0.22), r(17, 25), 1), (r(0.26, 0.38), r(16, 23), -1), (r(0.44, 0.54), r(10, 15), 1)), 2, 7, (142, 162), 0.1, 0.5)      # 가지는 뒤로 눕는다
    for side in (1, -1):                                        # 날: 자루의 위아래에서 벌어졌다가 끝에서 만난다
        out.append(P.Strand([(60, y), (72 + r(-3, 3), y + side * r(3.8, 5.2)), (88, y + side * 2.6), (113, y + 0.5)], 1.0, 0.8, tip=0.3))
    return out


def point(r, v):
    """번개 창을 앞에서 본 것: 밝은 매듭, 긴 가시 둘과 짧은 가시 넷. 창이 똑바로 날아올 때 보이는 것은 거의 이것뿐이다"""
    P, c, a, out = _paint(), 28.0, r(0, 6.283), []
    for t, n in ((0.0, 26), (2.75, 22), (1.2, 11), (4.1, 14), (5.1, 9), (2.0, 7)):
        t, n = a + t + r(-0.2, 0.2), n * r(0.88, 1.0)
        out += P.bolt((c, c), (c + n * math.cos(t), c + n * math.sin(t)), r, 2.4 if n > 18 else 1.6, 0.30, ((r(0.4, 0.6), n * 0.34, 0),) if n > 12 else (), 6.5, r(-3, 3), 0, 0.9)
    return out


def splinter(near, far):
    """흩어지는 조각 일곱: near ~ far(텍셀) 사이에 선 짧은 가닥. 가운데는 비었다. 사라질 때는 바깥이 남는다"""
    def pic(r, v):
        P, c, a, out = _paint(), 64.0, r(0, 6.283), []
        n = (7, 6, 8)[v]
        for i in range(n):
            t, k = a + math.tau * (i + r(-0.3, 0.3)) / n, r(0.72, 1.0)
            p, q, d = near * r(0.7, 1.2), far * k, r(-0.16, 0.16)
            s = P.Strand(P.jag((c + p * math.cos(t), c + p * math.sin(t)), (c + q * math.cos(t + d), c + q * math.sin(t + d)), 0.4, r, 9), 1.8 if i % 2 else 1.3, 0, tip=0.7, stay='end')
            out += P.grow(s, r, ((0.55, (q - p) * 0.4, 0),) if q - p > 19 and i % 3 == 0 else (), 0, 7)
        return out
    return pic


def edge(r, v):
    """창의 궤적 바깥에 뒤처진 가는 번개. 오른쪽 = 날이 가는 쪽, 위 = 바깥"""
    P = _paint()
    s = P.Strand(P.jag((4, 36), (136, 36 + r(-2, 2)), 0.40, r, 14, r(6, 11)), 1.5, 0.3, tip=0.7, both=True)
    return P.grow(s, r, ((r(0.2, 0.32), r(17, 26), -1), (r(0.42, 0.55), r(19, 28), -1), (r(0.66, 0.8), r(14, 23), -1)), 1, 9, (18, 42), 0.1)


def dart(r, v):
    """찌른 창이 나아간 길의 번개. 오른쪽 = 찌른 쪽: 줄기는 길에 붙어 있고, 가지는 위아래로 번갈아 뒤로 눕는다"""
    P, side = _paint(), r.side()
    s = P.Strand(P.jag((3, 32 + r(-3, 3)), (108, 32), 0.40, r, 10), 1.8, 0.6, tip=0.4, stay='end')
    return P.grow(s, r, tuple((t + r(-0.04, 0.04), n * r(0.85, 1.15), side * (-1) ** i) for i, (t, n) in enumerate(((0.16, 22), (0.34, 27), (0.52, 25), (0.70, 17)))), 0, 7, (118, 140))


PICS = {
    'arc': (72, 72, 4, ('full', 'left'), arc),
    'burst': (128, 128, 4, ('full', 'thin', 'left', 'last'), burst(64)),
    'cut': (144, 112, 4, ('full', 'thin', 'left', 'last'), cut),
    'bolt': (128, 448, 3, ('full', 'thin', 'left', 'last'), sky_bolt),
    'sky': (192, 448, 2, ('full', 'thin', 'left', 'last'), pillar),
    'rise': (128, 448, 2, ('half', 'full', 'left', 'last'), up_bolt),
    'crack': (192, 192, 2, ('full', 'thin', 'glow', 'dead'), crack),
    'streak4': (144, 48, 3, ('full', 'left', 'last'), streak(144)),
    'streak8': (288, 48, 3, ('full', 'left', 'last'), streak(288)),
    'streak13': (448, 48, 3, ('full', 'left', 'last'), streak(448)),
    'slash': (160, 80, 3, ('full', 'thin', 'left', 'last'), slash),
    'run_a': (96, 80, 3, ('full', 'thin'), run_front),
    'run_b': (96, 72, 3, ('full', 'thin'), run_side),
    'run_c': (64, 40, 3, ('full', 'thin', 'cool'), run_floor),
    'lance': (116, 40, 4, ('full',), shaft),
    'point': (56, 56, 4, ('full',), point),
    'hit_a': (128, 128, 3, ('full',), splinter(8, 42)),
    'hit_b': (128, 128, 3, ('left', 'last'), splinter(26, 61)),
    'edge': (144, 64, 4, ('full', 'thin', 'left', 'last'), edge),
    'dart': (112, 64, 4, ('full', 'thin', 'left', 'last'), dart),
    'burst_l': (208, 208, 4, ('full', 'thin', 'left', 'last'), burst(104)),
}
SEED = {n: 1700 + 37 * i for i, n in enumerate(PICS)}                 # 이름마다의 씨. 새 그림은 끝에 넣는다: 앞에 넣으면 뒤의 그림이 모두 다른 모양이 된다


# 그림 한 장에 칸을 가로로 몇씩 늘어놓는가(없으면 나이의 수: 한 줄이 한 가지). 게임이 아이템의 그림을 모두 한 판에 까는 차례 때문에, 이 모양이면 판이 4096×4096 에 들고 아니면 8192×4096(그래픽 메모리 두 배)이 된다
COLS = {'arc': 4, 'burst': 6, 'cut': 2, 'bolt': 7, 'sky': 3, 'rise': 2, 'streak4': 2, 'streak8': 1, 'streak13': 1, 'run_b': 1, 'lance': 4, 'point': 2, 'hit_a': 1, 'hit_b': 3, 'edge': 1, 'dart': 2, 'burst_l': 3}


def grid(name):
    """(칸 너비, 칸 높이, 칸의 수(가로), 그림의 너비, 높이). 아이템 아틀라스의 밉맵: 크기는 16의 배수"""
    w, h, kinds, looks, _make = PICS[name]
    n = COLS.get(name, len(looks))
    W, H = w * n, h * -(-kinds * len(looks) // n)
    return w, h, n, W + -W % 16, H + -H % 16


def sheet(name):
    """그림 한 장: 첫째 가지의 나이들, 둘째 가지의 나이들 … 을 차례로 늘어놓는다. -> (너비, 높이, 바이트)"""
    import numpy as np
    P = _paint()
    _w, _h, kinds, looks, make = PICS[name]
    w, h, n, W, H = grid(name)
    a = np.zeros((H, W, 4), np.uint8)
    for v in range(kinds):
        strands = isinstance(looks[0], str) and make(P.Rng(SEED[name] * 101 + v), v)      # 모습의 이름이 없는 것은 번개가 아니라 물건이다(p2): 짓는 함수가 나이마다 그림을 바로 준다
        for i, k in enumerate(looks):
            y, x = divmod(v * len(looks) + i, n)
            a[y * h:(y + 1) * h, x * w:(x + 1) * w] = P.draw(strands, w, h, SEED[name] * 7 + 13 * v + i * (looks[i] in looks[:i]), **P.LOOK[k]) if strands else make(P.Rng(SEED[name] * 101 + v), v, k)
    return W, H, a.tobytes()


# =====================================================================================================================
# 2. 모델. 이름: (fit, 가지 수, 나이 수, 면을 짓는 함수(몇 번째, 나이) -> [(가운데, 반 너비 = 그림의 오른쪽, 반 높이 = 그림의 위, 그림, 줄, 칸, 뒤집기)])
def _rad(*a): return tuple(math.radians(v) for v in a)


def _disc(pic, half, turns):
    """카메라 쪽으로 서는 둥근 것: 그림마다 여러 각도로 돌려 놓아 가지 수를 늘린다"""
    kinds = PICS[pic][2]

    def faces(v, f):
        t = math.radians(turns[v // kinds] + 31 * (v % kinds))
        return [((0, 0, 0), (half * math.cos(t), half * math.sin(t), 0), (-half * math.sin(t), half * math.cos(t), 0), pic, v % kinds, f, v // kinds % 2)]
    return faces


def _post(pic, ppb):
    """바닥에서 선 기둥 꼴: 좌우로 뒤집어 가지 수를 갑절로"""
    w, h, kinds = PICS[pic][:3]
    return lambda v, f: [((0, h / ppb / 2, 0), (w / ppb / 2, 0, 0), (0, h / ppb / 2, 0), pic, v % kinds, f, v // kinds)]


def _cut(v, f):
    """날이 가는 쪽(+x)으로 뻗는 부채 한 장(위아래로 뒤집어 가지 수를 갑절로). 카메라를 마주 본다: 몸의 틀에 놓으면 라이덴이 비켜선 만큼 납작해져 가지들이 나란한 줄로 보이고, 카메라 쪽으로 뻗은 가지는 굵은 막대가 된다"""
    return [((63 / 56, 0, 0), (72 / 56, 0, 0), (0, (1, -1)[v // 4], 0), 'cut', v % 4, f, 0)]


def _streak(pic):
    """길이 1로 적은 두 장(선 것과 누운 것). 디스플레이의 앞뒤 크기 = 길이"""
    def faces(v, f):
        s = 2 / 3 if v < 3 else -2 / 3
        return [((0, 0, 0.5), (0, 0, 0.5), (0, s, 0), pic, v % 3, f, 0), ((0, 0, 0.5), (0, 0, 0.5), (s * 0.9, 0, 0), pic, (v + 1) % 3, f, 0)]
    return faces


def _slash(v, f):
    """날이 간 길 한 장: 몸이 보는 쪽으로 조금 기운다"""
    t = math.radians(16)
    return [((0, 0, 0), (80 / 48, 0, 0), (0, 40 / 48 * math.cos(t), 40 / 48 * math.sin(t)), 'slash', v, f, 0)]


def _run(v, f):
    """앞에서 본 갈래 · 옆에서 본 갈래 · 바닥의 줄기. 나이 1 높이 선 것, 2 낮아진 것, 3 바닥에 남은 가는 줄"""
    k, turn, flip = v % 3, math.radians((-14, 9, 16, 12, -10, -17)[v]), v // 3
    floor = ((0, 0.03 + 0.004 * v, 0.55), (0, 0, 32 / 53.6), (20 / 53.6, 0, 0), 'run_c', k, f, 0)
    if f == 2:
        return [floor]
    h = (1.0, 0.62)[f]
    return [((0, 40 / 60 * h, 0.30), (0.8 * math.cos(turn), 0, 0.8 * math.sin(turn)), (0, 40 / 60 * h, 0), 'run_a', k, f, flip), ((0, 36 / 60 * h, 0.42), (0, 0, 0.8), (0, 36 / 60 * h, 0), 'run_b', (k + 1) % 3, f, 0), floor]


def _lance(v, f):
    """축을 따라 엇갈린 두 장과 앞을 보는 별 하나"""
    out = []
    for i, a in enumerate((45, 135)):
        a = math.radians(a)
        out.append(((0, 0, 0), (0, 0, 58 / 48), (20 / 48 * math.cos(a), 20 / 48 * math.sin(a), 0), 'lance', (v + i) % 4, 0, 0))
    a = math.radians(40 * v)
    return out + [((0, 0, 0.62), (0.56 * math.cos(a), 0.56 * math.sin(a), 0), (-0.56 * math.sin(a), 0.56 * math.cos(a), 0), 'point', v % 4, 0, 0)]


def _hit(v, f):
    half = 40 / 37
    t = math.radians((0, 137, 251)[v // 3] + 40 * v)
    pic, k = (('hit_a', 0), ('hit_b', 0), ('hit_b', 1))[f]
    return [((0, 0, 0), (half * math.cos(t), half * math.sin(t), 0), (-half * math.sin(t), half * math.cos(t), 0), pic, v % 3, k, 0)]


def _crack(row):
    half = 96 / 92
    return lambda v, f: [((0, 0, 0), (half, 0, 0), (0, 0, -half), 'crack', row, f, 0)]


LONG = 1.8                                                      # burst 의 가장 긴 가지 = 반지름의 몇 배. 짧은 가지들과 매듭이 반지름 안에 든다
BEHIND = 0.6                                                    # 플레이어를 지나간 길의 번개가 플레이어의 뒤로 더 가는 칸
SPEAR = 1.45                                                    # 번개 창의 크기. 날아오는 창은 거의 앞(point)만 보이고 다섯 틱이면 닿는다: 1 이면 작은 불티로 보였다
TALL = 14.0                                                     # 하늘에서 오는 번개의 높이(칸)
MODELS = {
    'arc': (1.0, 8, 2, _disc('arc', 36 / 31, (0, 160))),
    'burst': (1.3, 8, 4, _disc('burst', LONG * 64 / 60, (0, 150))),
    'burst_l': (1.3, 8, 4, _disc('burst_l', LONG * 104 / 100, (0, 150))),
    'cut': (1.75, 8, 4, _cut),
    'bolt': (9.4, 6, 4, _post('bolt', 32)),
    'sky': (9.4, 4, 4, _post('sky', 32)),
    'rise': (9.4, 4, 4, _post('rise', 32)),
    'crack_a': (1.0, 1, 4, _crack(0)),
    'crack_b': (1.0, 1, 4, _crack(1)),
    'streak4': (1.0, 6, 3, _streak('streak4')),
    'streak8': (1.0, 6, 3, _streak('streak8')),
    'streak13': (1.0, 6, 3, _streak('streak13')),
    'slash': (1.15, 3, 4, _slash),
    'run': (1.0, 6, 3, _run),
    'lance': (1.0, 8, 1, _lance),
    'lance_hit': (1.0, 9, 3, _hit),
    'edge': (1.0, 4, 4, lambda v, f: [((0, 0, 0), (72 / 60, 0, 0), (0, 32 / 60, 0), 'edge', v, f, 0)]),
    'dart': (1.0, 4, 4, lambda v, f: [((0, 0, 0), (56 / 48, 0, 0), (0, 32 / 48, 0), 'dart', v, f, 0)]),
}
FIT = {n: m[0] for n, m in MODELS.items()}
BY_MODEL = ('burst', 'burst_l')                                 # 크기가 매크로 값 그대로인 것: fit 을 명령에서 곱할 수 없어 모델의 display.fixed 가 되돌린다
BEAT = {'lance': 3}                                             # 한 바퀴에 가지들이 몇 번 도는가: 많을수록 자주 튄다(없으면 1)
AGES = {}                                                       # 나이마다 처음 개수(없으면 1, 2, 3 …)
PLAIN = set()                                                   # 스스로 빛나지 않는 물건


def model(name, v, f):
    """모델 하나의 JSON. 면 하나가 납작한 요소 하나다"""
    from op_fx.mesh import element, face
    fit, _k, _n, make = MODELS[name]
    faces, pics = make(v, f), []
    out = []
    if not faces:                                               # 아직 아무것도 없는 나이
        return {'textures': {'particle': f'{NS}{next(iter(PICS))}'}, 'elements': []}
    for o, x, y, pic, row, col, flip, *front in faces:         # front: 앞에서만 보인다
        w, h, n, W, H = grid(pic)
        row, col = divmod(row * len(PICS[pic][3]) + col, n)
        u0, u1 = col * w / W, (col + 1) * w / W
        if pic not in pics:
            pics.append(pic)
        el = element(face(o, x, y, (u1, row * h / H, u0, (row + 1) * h / H) if flip else (u0, row * h / H, u1, (row + 1) * h / H), not front), fit)
        for side in el['faces'].values():
            side['texture'] = f'#{pics.index(pic)}'
        out.append(el)
    tex = {str(i): f'{NS}{p}' for i, p in enumerate(pics)}
    big = {'display': {'fixed': {'scale': [fit] * 3}}} if name in BY_MODEL else {}
    return {'textures': {**tex, 'particle': tex['0']}, **big, 'elements': out}


def item(name):
    """아이템 정의: 바깥은 가지(엔티티마다 다르고 스스로 튄다), 안쪽은 나이(아이템의 개수. 1부터 센다)"""
    _fit, kinds, ages, _m = MODELS[name]

    def by(prop, make, n, at):
        if n == 1:
            return make(0)
        return {'type': 'minecraft:range_dispatch', **prop, 'entries': [{'threshold': t, 'model': make(i % n)} for i, t in enumerate(at)], 'fallback': make(0)}

    def leaf(v, f):
        return {'type': 'minecraft:model', 'model': f'rlk:item/mboss_rd/{name}/{v}_{f}', **({} if name in PLAIN else {'tints': [{'type': 'minecraft:constant', 'value': TINT}]})}
    many = kinds * BEAT.get(name, 1)
    return {'model': by({'property': 'minecraft:compass', 'target': 'none', 'wobble': True, 'scale': many}, lambda v: by({'property': 'minecraft:count', 'normalize': False}, lambda f: leaf(v, f), ages, AGES.get(name, range(1, ages + 1))), kinds, range(many))}


def resources():
    """(파일 이름, 내용)들: assets/rlk 아래. 그림은 (너비, 높이, 바이트)로"""
    import json
    dump = lambda d: json.dumps(d, separators=(',', ':')) + '\n'      # noqa: E731
    out = {f'textures/mboss_rd/{n}.png': sheet(n) for n in PICS}
    for n, (_fit, kinds, ages, _m) in MODELS.items():
        out[f'items/mboss_rd/{n}.json'] = dump(item(n))
        out.update({f'models/item/mboss_rd/{n}/{v}_{f}.json': dump(model(n, v, f)) for v in range(kinds) for f in range(ages)})
    return out


# =====================================================================================================================
# 3. 명령. 번개 한 장의 삶: data {w: 이 모습의 틱, n: {다음 모습, data: {w, n …}}}. 시계(e/world)가 점수로 세고 다한 것에 n 을 덮어쓴다(e/next). w 0 = 끝
CARD, FRESH, LOW = 'rlk_rd_fv', 'rlk_rd_fn', 'rlk_rd_fl'          # 번개 한 장, 이번 틱에 부른 것(시계가 틱의 끝에 뗀다), 바닥을 달리는 것(플레이어를 지나면 시계가 낮고 가늘게 줄인다)
BOX = 'rlk:rdm fx'                                              # 매크로에 넘길 값: 모듈의 저장소의 한 칸
_n = lambda v: f'{0.0 if abs(v) < 5e-6 else v:.5f}'.rstrip('0').rstrip('.')      # noqa: E731


def _v(v):
    """세 수. 문자열은 매크로 값이라 그대로"""
    return '[' + ','.join(x if isinstance(x, str) else f'{_n(x)}f' for x in v) + ']'


def turn(axis, deg):
    """축을 돌리는 사원수(x, y, z, w)"""
    a = math.radians(deg) / 2
    n = math.sqrt(sum(c * c for c in axis))
    return tuple(c / n * math.sin(a) for c in axis) + (math.cos(a),)


def after(p, q):
    """q 로 돌린 다음 p 로"""
    (ax, ay, az, aw), (bx, by, bz, bw) = p, q
    return (aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz)


FLAT = turn((1, 0, 0), -90)                                     # 그림의 앞이 하늘을 본다


def card(name, life, scale, tags=(), bb='fixed', at=(0, 0, 0), rot=(0, 0, 0, 1), steps=None, glide=0, extra=(FRESH,)):
    """번개 한 장을 부르는 줄. life = 나이마다 보이는 틱, scale = 크기(수 · 세 수 · 매크로 문자열), steps = 나이와 함께 바뀌는 다른 것(SNBT)"""
    scale = scale if isinstance(scale, tuple) else (scale,) * 3
    size = tuple(x if isinstance(x, str) or name in BY_MODEL else x * FIT[name] for x in scale)
    chain = 'data:{w:0}'
    for i in range(len(life) - 1, 0, -1):
        chain = f'{steps[i] if steps else f"item:{{count:{i + 1}}}"},data:{{w:{life[i]},n:{{{chain}}}}}'
    tag = '","'.join((_T('fx'), CARD, *extra, 'rlk_room', 'rlk_mb_aux', *tags))
    turn_ = rot if isinstance(rot, str) else _v(rot)
    return (f'summon minecraft:item_display ~ ~ ~ {{Tags:["{tag}"],billboard:"{bb}",item_display:"{'fixed' if name in BY_MODEL else 'none'}",brightness:{{sky:15,block:15}},view_range:2f,shadow_radius:0f,teleport_duration:{glide},interpolation_duration:0,'
            f'transformation:{{translation:{_v(at)},left_rotation:{turn_},scale:{_v(size)},right_rotation:[0f,0f,0f,1f]}},item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"{NS}{name}"}}}},data:{{w:{life[0]},n:{{{chain}}}}}}}')


def growing(size):
    """불씨에서 다섯 틱에 size 까지 자라는 번개 창의 걸음(card 의 steps). 두 번째 틱부터는 옮긴 자리로 미끄러진다"""
    return [f'transformation:{{scale:{_v((round(k * size, 3),) * 3)}}},start_interpolation:0{e}' for k, e in ((0.2, ''), (0.42, ',interpolation_duration:1,teleport_duration:1'), (0.66, ''), (0.86, ''), (1.0, ''))]


def _T(k):
    from mboss_raiden import api
    return api.TAGS[k]


def effects(clock, inner, water):
    """api.FX 의 번개들: 이름 -> (설명, 줄). clock = 시계를 돌리는 줄, inner = 안에서만 부르는 함수의 이름 -> 줄(여기에 더한다), water = 물의 그림(sky 가 함께 쓴다)"""
    from mboss_raiden import api
    here = f'@e[type=minecraft:item_display,tag={FRESH},distance=..0.1]'
    face, level = f'tp {here} ~ ~ ~ ~ ~', f'execute rotated ~ 0 run tp {here} ~ ~ ~ ~ ~'
    r = ('$(r)e-1f',) * 3
    roll = '{axis:[0f,0f,1f],angle:$(a)f}'
    deg = f'$execute store result storage {BOX}.a float 0.01745329 run scoreboard players set #rdfA tmp $(a)'
    fn = f'{api.NS}fx/e/'
    blade = (_T('trail'),)                                      # 날의 번개: 궤적과 함께 산다. 퍼펙트로 막힌 타의 것은 멈춘 화면에 얼어붙지 않고 거두어진다
    out = {}
    out['arc'] = ('가는 번개 한두 가닥이 둘레를 스쳐 튄다(가운데는 비어 있다). {r} = 반지름(10분의 1칸). 튀는 자리(날의 끝, 손잡이 …)에서 부른다. 방향은 쓰지 않는다. 4틱', ['$' + card('arc', (2, 2), r, bb='center', extra=()), clock])
    out['burst'] = ('한 매듭에서 사방으로 갈라져 나가는 번개. {r} = 반지름(10분의 1칸): 막은 타 6, 마지막 타 11. 가늘고 긴 가지 셋은 그 1.8배까지 뻗는다(플레이어의 몸에 가려지지 않게). 쇠가 맞닿은 자리에서 부른다. 방향은 쓰지 않는다. 5틱', [
        '$scoreboard players set #rdfR tmp $(r)', *[f'$execute if score #rdfR tmp matches {rng} run ' + card(k, (1, 2, 1, 1), r, bb='center', extra=()) for rng, k in (('..8', 'burst'), ('9..', 'burst_l'))], clock])
    out['cut'] = ('큰 타의 날에서 앞으로 뜯겨 나가는 번개. 날이 플레이어를 지나는 자리에서, @s = 몸으로 부른다. {a} = 그때 날이 가는 쪽(도, 정수): 0 = 라이덴의 왼쪽, 90 = 위, 180 = 오른쪽, -90 = 아래. 라이덴이 옆에 있으면(그녀의 앞과 카메라의 사이가 50도를 넘으면) 화면에서 플레이어를 지나 바깥으로 뻗게 좌우를 바꾼다. 4틱', [
        deg, *[f'execute at @s positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance={far}] {when} score #rdfA tmp matches -90..90 store result storage {BOX}.a float -0.01745329 run scoreboard players remove #rdfA tmp 180'
               for far, when in (('..6.84', 'if'), ('18.79..', 'unless'))], f'function {fn}cut with storage {BOX}'])
    inner['cut'] = ['$' + card('cut', (1, 1, 1, 1), 1.0, blade, bb='center', rot=roll, extra=()), clock]
    out['bolt'] = ('하늘에서 이 자리의 바닥에 꽂히는 가는 번개와 물 위의 짧은 금. 바닥에서 부른다. 방향은 쓰지 않는다. 6틱', [
        card('bolt', (2, 2, 1, 1), 1.0, bb='vertical', extra=()), card('burst', (2, 2, 1, 1), 0.95, at=(0, 0.05, 0), rot=FLAT, extra=()), clock])
    fans = [(28, 46, 1.0), (118, 58, 0.72), (196, 40, 0.9), (285, 52, 0.8)]
    out['sky'] = ('하늘에서 꽂히는 굵은 번개: 굵은 가닥 하나와 갈라졌다 다시 만나는 가닥 셋, 바닥에서 튀어 오르는 갈래 넷, 물 위의 금, 솟는 물과 물결. 꽂히는 자리의 바닥에서 부른다. 방향은 쓰지 않는다. 10틱', [
        card('sky', (3, 2, 3, 2), 1.0, bb='vertical', extra=()), card('bolt', (2, 2, 2, 1), 1.0, bb='vertical', at=(0.5, 0, 0.2), extra=()), card('burst_l', (3, 3, 2, 2), 2.0, at=(0, 0.05, 0), rot=FLAT, extra=()),
        *[card('cut', (2, 2, 1, 1), k, at=(0.12 * math.sin(math.radians(y)), 0.1, 0.12 * math.cos(math.radians(y))), rot=after(turn((0, 1, 0), y - 90), turn((0, 0, 1), up)), extra=()) for y, up, k in fans], *water, clock])
    out['rise'] = ('바닥에서 하늘로 치솟는 번개: 한 틱 만에 끝까지 자라고, 밑에서부터 꺼지며 위로 사라진다. 바닥에서 부른다. 방향은 쓰지 않는다. 6틱', [
        card('rise', (1, 2, 1, 2), 1.0, bb='vertical', extra=()), card('burst', (1, 2, 1, 1), 0.8, at=(0, 0.05, 0), rot=FLAT, extra=()), clock])
    out['crack'] = ('물 위에 유리 금처럼 갈라지는 번개: 희게 났다가 보라로, 어두운 보라로 식는다. {r} = 반지름(10분의 1칸). 바닥에서 부른다. 부른 쪽으로 돌려 놓인다. 8틱', [
        'execute store result score #rdfV tmp run random value 0..1', *[f'$execute if score #rdfV tmp matches {i} run ' + card(f'crack_{k}', (1, 2, 2, 3), ('$(r)e-1f', '1f', '$(r)e-1f'), at=(0, 0.055, 0)) for i, k in enumerate('ab')], level, clock])
    sizes = (('..55', 'streak4'), ('56..104', 'streak8'), ('105..', 'streak13'))
    out['streak'] = ('몸이 지나간 길의 가로 번개. {l} = 길이(10분의 1칸). 떠난 자리의 바닥에서, 간 쪽을 보고 부른다(높이 1.1칸은 여기서 더한다). 떠난 쪽부터 사라진다. 플레이어를 지나가는 길(api.DASH)이면 플레이어에게서 멎는다. 6틱', [
        f'$execute store result storage {BOX}.l float 0.1 run scoreboard players set #rdfR tmp $(l)', f'function {fn}streak with storage {BOX}'])
    past = api.DASH['past']
    inner['streak'] = [
        f'# 카메라는 플레이어의 등 뒤 3.5칸이다: 그 뒤로 이어진 가닥은 화면에서 굵은 막대가 되어 날과 플레이어를 가린다. 끝에서 {_n(past)}칸 앞, 곧 지나쳐 갈 자리에 플레이어가 있고 끝이 플레이어보다 카메라에 가까우면(보는 쪽으로 50칸 앞에서 잰다) 플레이어의 {_n(BEHIND)}칸 뒤에서 끝낸다',
        f'$execute rotated ~ 0 positioned ^ ^ ^$(l) positioned ^ ^ ^-{_n(past)} if entity @e[tag=rlk_body,distance=..2.5] positioned ^ ^ ^{_n(past)} rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^50 if entity @e[tag=rlk_body,distance=..49.2] store result storage {BOX}.l float 0.1 run scoreboard players remove #rdfR tmp {round(10 * (past - BEHIND))}',
        f'function {fn}streak_l with storage {BOX}']
    inner['streak_l'] = [*[f'$execute if score #rdfR tmp matches {rng} run ' + card(k, (2, 3, 1), ('1f', '1f', '$(l)f'), at=(0, 1.1, 0)) for rng, k in sizes], level, clock]
    out['slash'] = ('지나가며 벤 자리: 날이 간 길을 따라 달린 밝은 가닥과 바깥으로 튀는 갈래. 벤 곳(플레이어의 가슴 높이)에서, 라이덴이 지나간 쪽을 보고 부른다. {a} = 날이 간 쪽(도, 정수. cut 과 같다). 5틱', [deg, f'function {fn}slash with storage {BOX}'])
    inner['slash'] = ['$' + card('slash', (2, 1, 1, 1), 1.0, blade, rot=roll), face, clock]
    out['run'] = ('바닥을 달리는 번개의 한 마디(길이 1.1칸, 높이 1.2칸). 매 틱 머리의 자리(바닥)에서, 가는 쪽을 보고 부른다. 두 틱은 높이 서고, 두 틱은 낮아지고, 세 틱은 바닥에 가늘게 남는다. 플레이어를 지난 마디는 카메라의 코앞이라 높이와 굵기가 반이다. 7틱', [card('run', (2, 2, 3), 1.0, tags=(LOW,)), level, clock])
    out['lance'] = (f'번개 창 하나(길이 {2.4 * SPEAR:.1f}칸, 가운데가 부른 자리). 부른 쪽을 가리킨다. {{i}} = 몇 번째(0 ~ 2). 불씨에서 다섯 틱에 자라고, 그 뒤로는 스스로 일렁인다. 옮기고 돌리는 일은 모듈이 tp 로 한다(한 틱에 한 번, 두 번째 틱부터 미끄러진다). kill 하면 없어진다. 80틱 뒤에는 스스로 사라진다', [
        '$' + card('lance', (1, 1, 1, 1, 76), 0.2 * SPEAR, tags=(api.LANCE_TAG, f'{api.LANCE_TAG}$(i)'), steps=growing(SPEAR)), face, clock])
    out['lance_hit'] = ('번개 창이 부딪쳐 일곱 조각쯤으로 흩어진다. 부딪친 자리에서 부른다. 방향은 쓰지 않는다. 5틱', [card('lance_hit', (1, 2, 2), 1.15, bb='center', extra=()), clock])
    return out
