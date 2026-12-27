"""3페이즈의 효과(api3.FX3 · FX_OUT)와 소리(SOUNDS3 · SOUNDS_OUT). 그림과 모델은 bolts 의 표에 잇고(번개의 획은 1페이즈와 같다), 물과 불티는 build_raiden_fx 의 것을 쓴다.

- 소용돌이(vortex)가 이 페이즈의 그림이다. 일심정토로 통하는 문의 소용돌이(tools/op_surf.glsl 의 op_gate)를 같은 그림판(op/place.png)에서 같은 셈으로 그리고, 테두리를 그 팔을 따라 찢는다.
  두 장이다: 뒤의 온 그림과, 그 앞에서 조금 빨리 도는 밝은 줄기. 빛무리는 없다.
- 오프닝의 검기 · 빛기둥 · 칼에 떨어지는 번개는 오프닝의 그림 그대로다(글꼴 rlk:op, 모델 rlk:op/fx/*). 명령만 이 보스의 태그와 시계로 다시 쓴다(old): 이야기의 시계는 세계가 멈춘 틱에 쉬지 않는다.
- 글꼴로 그린 오프닝의 그림(text_display)은 fx/e/world 가 넘기지 못하므로 시계가 하나 더 있다: fx/e/p3/clock. 던진 칼과 검기가 튀기는 물, 별의 줄이 밝아지는 때도 이것이 본다. fx/clear 가 함께 멈춘다.
- 물건(천 조각 · 금 조각 · 나뭇조각 · 지푸라기)은 빛나지 않고, 날아가며 돌고, 물에 떨어진다.
"""
import copy
import functools
import math
import re

from mboss_raiden import api, api3, trail2 as T2, trail3 as T3
from raiden_fx import bolts as V, p2 as P2

FN = f'{api.NS}fx/e/p3/'
GLYPH, LIVE, NEW = 'rlk_rd_fg', T3.LIVE3, 'rlk_rd_fh'         # 글꼴로 그린 그림, 이 파일의 시계가 보는 것, 방금 부른 것
VORTEX, THROWN, WAVE, TRACE, LIT, PILLAR = (f'rlk_rd_{x}' for x in ('vx', 'tb', 'wv', 'st', 'sl', 'pl'))      # 소용돌이, 던진 칼, 검기, 별의 줄, 그 가운데 밝아진 것, 빛기둥
MARK, BODY = '@e[type=minecraft:marker,tag=rlk_rd_bk,limit=1]', '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'      # 순간이동해 갈 자리의 표식(blink.MARK), 몸(lib.BODY)
PAGE = [None]                                                   # 소용돌이의 재료: 풀어 놓은 리소스팩의 그림판(build_raiden_fx.write_resources 가 적는다)
FAR = P2.FAR
CLOCK = f'schedule function {FN}clock 1t replace'
RAD = api3.RIFT3['r']
STAR, STILL = api3.CLIPS3['p3_star'][2], api3.ev('p3_five', 'still')
LONG = api3.STAR3['len']
WIDE = 0.8                                                      # 검기의 크기(오프닝의 것에 대해): 반 너비 5.6칸. 맞는 너비(api3.WAVE3 half 5)와 어긋나지 않게 줄인다
GOLD = ((0x33, 0x20, 0x0f), (0x6e, 0x4f, 0x24), (0xb8, 0x90, 0x48), (0xd0, 0xa8, 0x5c), (0xf0, 0xc8, 0x78), (0xfb, 0xee, 0xc4))      # 원판의 금박(tools/raiden/raiden_p3_disc.mjs 의 leaf)
CLOTH = ((24, 16, 32), (32, 24, 48), (40, 32, 64), (56, 48, 88), (72, 64, 112))                                          # 검은 손의 천(raiden_p3_arms.mjs 의 urushi)
WOOD = ((0x33, 0x12, 0x20), (0x55, 0x24, 0x28), (0x7a, 0x3a, 0x30), (0xb9, 0x86, 0x55))                                  # 언월도의 자루: 옻칠한 겉, 하얀 속
STRAW = ((0x7a, 0x62, 0x3a), (0xa8, 0x8c, 0x55), (0xcf, 0xb6, 0x7c), (0xe6, 0xd3, 0x9f))


# =====================================================================================================================
# 1. 그림
RAMP = (((.080, .040, .190), 0, .20), ((.170, .108, .395), .20, .40), ((.285, .216, .600), .40, .58), ((.430, .365, .785), .58, .78), ((.640, .580, .930), .78, 1.0), ((.800, .755, .985), 1.0, 1.25))
WHEN = (2900, 12500)                                            # 그 문의 어느 틱의 모습인가


@functools.cache
def _page(path):
    import numpy as np
    from PIL import Image
    return np.asarray(Image.open(path).convert('RGB'), float)[..., 0] / 255


def _gate(x, y, t):
    """op_gate 를 앞에서 본 셈. x, y = 문의 반 너비를 1로 잰 자리, t = 틱 -> (빛깔 0 ~ 1, 결 -0.8 ~ 0.8, 밝기)"""
    import numpy as np
    page = _page(PAGE[0])
    silk, cloud = page[:512, :512], page[:256, 512:768]

    def tile(a, u, v):
        n = len(a)
        u, v = u * n - .5, v * n - .5
        i, j = np.floor(u).astype(int), np.floor(v).astype(int)
        f, g = u - i, v - j
        at = lambda p, q: a[q % n, p % n]                       # noqa: E731
        return (at(i, j) * (1 - f) + at(i + 1, j) * f) * (1 - g) + (at(i, j + 1) * (1 - f) + at(i + 1, j + 1) * f) * g

    def step(a, b, v):
        k = np.clip((v - a) / (b - a), 0, 1)
        return k * k * (3 - 2 * k)
    r = np.hypot(x, y)
    s = np.log(r + .12)
    a = np.arctan2(y, x) + .95 * s - math.tau * 13 * t / 24000
    X, Y = r * np.cos(a), r * np.sin(a)
    w = (.44 * tile(silk, a / math.tau, s / 3.1 + 9 * t / 24000) + .36 * tile(cloud, X * .62 + .5, Y * .62 + .5) + .20 * tile(cloud, X * 1.45 + .21, Y * 1.45 + .21) - .5) * 1.6
    lum = .03 + .50 * step(.18, 1.05, r + .62 * w) + .55 * w * step(.15, .60, r) + .42 * step(.80, 1.45, r + .5 * w)
    c = np.zeros((*x.shape, 3)) + (.034, .016, .088)
    for col, p, q in RAMP:
        k = step(p, q, lum)[..., None]
        c = c * (1 - k) + np.array(col) * k
    return c, w, lum


def vortex(r, v, front):
    """작은 소용돌이. 0 = 온 그림(어두운 눈, 바깥으로 갈수록 밝은 팔, 팔을 따라 찢긴 테두리), 1 = 그 앞에서 따로 도는 밝은 줄기만. 64텍셀 = 1칸"""
    import numpy as np
    n, over, rim = 128, 4, 1.5                                  # rim = 테두리의 가운데(문의 반 너비에 대해): 문의 가장 밝은 데까지 든다
    u = ((np.arange(n * over) + .5) / (n * over) * 2 - 1) * rim / (0.98 * RAD)
    x, y = np.meshgrid(u, -u)
    c, w, lum = _gate(x, y, WHEN[v] + 4200 * front)
    left = rim - np.hypot(x, y) - .60 * w
    on = (left > 0) & ((lum > .74) if front else True)
    few = lambda a: a.reshape(n, over, n, over, -1).mean((1, 3))      # noqa: E731
    part = few(on.astype(float))
    c = few((c * (.8 + .2 * np.clip(left / .24, 0, 1))[..., None]) * on[..., None]) / np.maximum(part, 1e-6)
    return np.dstack([np.clip(c * (1.1 if front else 1), 0, 1) * 255, np.where(part[..., 0] > .5, 255, 0)]).round().astype(np.uint8)


def leap(r, v):
    """칼이 번개가 되어 솟는 길: 부딪친 자리에서 크게 꺾이며 곧게 오른다. 위로 갈수록 굵고, 사라질 때는 위가 남는다. 44텍셀 = 1칸"""
    P, side = V._paint(), r.side()
    s = P.Strand(P.jag((32 + r(-7, 7), 143), (32 + r(-5, 5), 2), 0.50, r, 15), 1.7, 2.9, tip=0.3, stay='end')
    return P.grow(s, r, ((r(0.10, 0.20), r(22, 32), side), (r(0.30, 0.42), r(24, 34), -side), (r(0.55, 0.68), r(16, 26), side)), 2, 9, (20, 48), 0.1, 0.6)


def wire(r, v, lit):
    """물 위에 남은 가는 줄의 한 토막(4칸): 두 끝은 가운데에 있어 다음 토막과 이어진다. 0 = 남아 있는 동안(보라, 옅은 속), 1 = 밝아진 것. 비스듬히 눕혀 멀리서 보므로 어두운 테를 두르지 않는다: 점선이 된다"""
    P = V._paint()
    pts = P.jag((0, 12), (128, 12), 0.46, r, 12)
    k = 8 / max(8, *(abs(y - 12) for _x, y in pts))
    s = P.Strand([(x, 12 + k * (y - 12)) for x, y in pts], 1.9, 1.9)
    twigs = P.grow(s, r, ((r(0.10, 0.30), r(9, 13), 0), (r(0.42, 0.60), r(10, 15), 0), (r(0.72, 0.90), r(8, 12), 0)), 0, 6, (20, 44))
    a = P.draw(twigs, 128, 24, 90 + v, k=(0.95, 1.25)[lit], keep=(0.5, 1.0)[lit], twig=(0.7, 1.0)[lit])
    if not lit:
        a[(a == P.INK[P.CORE]).all(-1)] = P.INK[P.PALE]
    return a


def shoot(r, v):
    """물에서 솟는 번개 한 줄기. 32텍셀 = 1칸(5칸 높이로 놓을 때)"""
    P, side = V._paint(), r.side()
    s = P.Strand(P.bent((32, 159), (32 + r(-14, 14), 4), r, 40, 11, 0.38, 0.34), 2.4, 0.9, tip=0.5, stay='end')
    return P.grow(s, r, ((r(0.14, 0.26), r(26, 40), side), (r(0.36, 0.48), r(24, 36), -side), (r(0.60, 0.74), r(18, 28), side)), 2, 9, (18, 40), 0.1)


def slit(r, v, _look):
    """한 번의 칼이 지나간 금: 아주 조금 휜 가는 세 올. 저마다 다른 자리에서 시작하고 끝나며 보랏빛 올은 자주 끊긴다: 빛줄기가 아니라 긁힌 자국이다"""
    a = P2._blank(256, 8)
    for k, (x0, x1, tear, c) in enumerate(((8, 216, 0, (0xFF, 0xFA, 0xFF)), (44, 250, 0.03, (0xE4, 0xCE, 0xFF)), (82, 196, 0.09, (0x9C, 0x6A, 0xF4)))):
        gap = 0
        for x in range(x0, x1):
            gap = gap - 1 if gap else int(r(1, 6)) if r() < tear else 0
            if not gap:
                a[round(4.4 + 0.3 * k - 3 * (1 - ((x - 127.5) / 128) ** 2)) + k, x] = (*c, 255)
    return a


def _poly(w, h, pts, ink):
    """모난 조각: ink(x, y, 가장자리인가) 로 텍셀을 칠한다"""
    a = P2._blank(w, h)

    def inside(x, y):
        k = False
        for (x0, y0), (x1, y1) in zip(pts, pts[1:] + pts[:1]):
            if (y0 > y) != (y1 > y) and x < (x1 - x0) * (y - y0) / (y1 - y0) + x0:
                k = not k
        return k
    on = [[inside(x + .5, y + .5) for x in range(w)] for y in range(h)]
    for y in range(h):
        for x in range(w):
            if on[y][x]:
                rim = not all(0 <= y + j < h and 0 <= x + i < w and on[y + j][x + i] for i, j in ((1, 0), (-1, 0), (0, 1), (0, -1)))
                a[y, x] = (*ink(x, y, rim), 255)
    return a


def rag(r, v, side):
    """검은 천 한 조각(0 겉, 1 안): 한쪽은 곧게 잘렸고 나머지는 올이 풀렸다"""
    pts = (((3, 3), (20, 5), (22, 12), (17, 15), (19, 21), (11, 18), (6, 22), (4, 13)), ((2, 6), (13, 2), (21, 7), (18, 13), (21, 19), (12, 17), (8, 21), (5, 14)),
           ((4, 2), (18, 3), (19, 10), (23, 16), (14, 15), (10, 22), (7, 14), (2, 12)), ((2, 9), (9, 3), (22, 6), (17, 11), (19, 17), (10, 16), (5, 20)))[v]
    a = _poly(24, 24, [(x + r(-.8, .8), y + r(-.8, .8)) for x, y in pts], lambda x, y, rim: CLOTH[(1 if rim else 3 if (x + y) % 9 < 2 else 2) if side == 0 else (1 if rim else 0)])
    for i in range(5):                                          # 풀린 올
        x, y = pts[(2 + i) % len(pts)]
        for k in range(round(r(2, 4))):
            if 0 <= y + k < 24 and 0 <= x < 24:
                a[int(y + k), int(x)] = (*CLOTH[3], 255)
    return a


def gilt(r, v, _look):
    """금실 한 가닥: 느슨하게 휜 한 줄"""
    a, w = P2._blank(16, 40), r(2.4, 3.8) * r.side()
    for y in range(40):
        x = 7.5 + w * math.sin(y / 39 * (3.6, 5.2)[v]) * (1 - .3 * y / 39)
        a[y, min(15, int(x))] = (*GOLD[4 if y % 5 else 5], 255)
        a[y, min(15, int(x) + 1)] = (*GOLD[2], 255)
    return a


def chip(r, v, side):
    """원판에서 떨어진 금 조각(0 금박을 입힌 앞, 1 검은 옻칠한 뒤): 갈라진 모서리가 밝다"""
    pts = (((1, 4), (9, 1), (15, 6), (12, 13), (4, 14)), ((2, 2), (14, 4), (11, 9), (13, 14), (3, 11)), ((1, 8), (6, 2), (15, 3), (13, 12), (7, 15)), ((3, 1), (12, 2), (15, 10), (6, 15), (1, 9)))[v]
    return _poly(16, 16, [(x + r(-.6, .6), y + r(-.6, .6)) for x, y in pts], lambda x, y, rim: (GOLD[5 if rim and x + y < 15 else 1 if rim else 4 if (3 * x + y) % 11 < 4 else 3]) if side == 0 else (GOLD[1] if rim else CLOTH[2]))


def splint(r, v, _look):
    """부러진 자루의 나뭇조각: 결을 따라 길게 쪼개졌고 속은 희다"""
    pts = (((1, 5), (4, 0), (6, 9), (7, 26), (4, 39), (2, 22)), ((0, 12), (3, 2), (7, 0), (6, 21), (7, 33), (3, 38), (2, 25)), ((2, 1), (6, 6), (7, 19), (5, 39), (1, 31), (0, 14)))[v]
    return _poly(8, 40, [(x + r(-.4, .4), y) for x, y in pts], lambda x, y, rim: WOOD[3 if x > 4 or y < 5 and not rim else 1 if rim else 2])


def straw(r, v, _look):
    """지푸라기 한 가닥"""
    a, w = P2._blank(8, 32), r(-1.8, 1.8)
    for y in range(32):
        x = min(6, max(0, int(3.5 + w * (y / 31) ** 2 + (0.8 if v and y > 20 else 0))))
        a[y, x], a[y, x + 1] = (*STRAW[2 if y % 9 else 1], 255), (*STRAW[1 if y % 9 else 0], 255)
    return a


# 큰 칼이 지나온 자리(글꼴 trail3.FONT3 의 글자): 갈라진 붓자국. 벌(VARS3)들이 차례로 이어져 한 바퀴가 된다(한 벌이 12도): 결은 조각의 끝에서 끊기지 않고,
# 깊이와 길이가 저마다 달라 돌아 벤 자리가 겹겹의 고리가 되지 않는다. 깊이는 끝이 간 길에서 안쪽으로 잰 텍셀, 진하기는 (막, 테두리까지 겹친 것)
ROUND = len(T3.VARS3)


@functools.cache
def _strands():
    """띠 안쪽의 결: (깊이, 기울기, 두께, 처음, 길이(글자), 빛깔, 진하기). 안으로 갈수록 가늘고 옅고 드물다"""
    r, d, out = V._paint().Rng(4417), 7.5, []
    while d < 56:
        k, u, end = 1 - d / 80, r(0, ROUND), 0
        while end < ROUND - .6:
            long, wide = r(.9, 2.8), r(1.3, 4.2) * k
            c = 'PALE_V' if wide < 1.8 and d < 34 else 'VIOLET' if wide > 2 or d < 20 else 'LILAC' if r() < .5 else 'DUSK'
            out.append((d + r(-1.6, 1.6), r(-2.4, 2.4), max(wide, .9), u + end, min(long, ROUND - end), c, .30 + .18 * k))
            end += long + r(.15, .7) * (1 + d / 20)
        d += 2.4 + d / 9
    return out


def _brush(K, u, w):
    """붓자국의 (빛깔, 막의 진하기, 겹친 진하기): u = 한 바퀴의 어디인가(글자), w = 깊이(텍셀)"""
    import numpy as np
    r, layers, a = V._paint().Rng(4511), [], np.zeros((*w.shape, 5))
    for d, lean, wide, u0, long, c, fill in _strands():
        t = (u - u0) % ROUND / long
        layers.append(((t < 1) & (abs(w - d - lean * (t - .5)) < wide / 2 * np.clip(6 * np.minimum(t, 1 - t), 0, 1)), c, fill, fill * 1.35))
    wave = lambda *ks: sum(np.sin(2 * np.pi * (k * u / ROUND + r())) for k in ks) / len(ks)      # noqa: E731  한 바퀴를 돌아 제자리로 온다
    out, body = .6 + .6 * wave(2, 5, 11), 5.0 + 1.3 * wave(3, 7, 13)
    pale = out + 1.1 + 1.3 * wave(4, 9, 14)
    for edge, *look in ((body + 2.0 + 1.6 * wave(5, 8, 17), 'DUSK', .42, .50), (body, 'VIOLET', .48, .70), (pale, 'RIM', .48, .80)):
        layers.append(((w >= out) & (w < edge), *look))
    for at, c, fill, both in layers:
        a[at] = (*getattr(K, c), fill, both)
    return a


@functools.cache
def _cell(K, name):
    """한 모양의 한 벌: (빛깔 3, 막, 겹친 것). 깊이의 방향으로 네 번 재어 고른다: 톱니가 서지 않는다"""
    import numpy as np
    n, share, half = K.CELL, int(name[3:5]) / 100 if name.startswith('fan') else 0, math.radians(T2.ARC2 / 2)
    x, w = np.meshgrid((np.arange(n) + .5) / n, (np.arange(4 * n) + .5) / 4 / n)
    if share:                                                   # 도는 점에서 본 자리: 바깥 가장자리는 활처럼 굽었고 양옆은 도는 점으로 모인다
        X, Y = (2 * x - 1) * math.sin(half), 1 - w * share
        x, w = .5 + np.arctan2(X, Y) / half / 2, (1 - np.hypot(X, Y)) / share
    u, w = T3.VARS3.index(name[-1]) + x, w * n
    if name.startswith('wall'):                                 # 지나온 면을 옆에서 본 것: 물결치는 한 획. 두 쪽의 결은 서로 다르다
        mid = n / 2 + 3 * np.sin(4 * np.pi * u / ROUND) + 2 * np.sin(10 * np.pi * u / ROUND + 1)
        u, w = u + 2.5 * (w < mid), abs(w - mid) * .75 + 1.2
    a = _brush(K, u, w) * ((x >= 0) & (x <= 1))[..., None]
    a[..., :3] *= a[..., 4:]
    a = a.reshape(n, 4, n, 5).mean(1)
    a[..., :3] /= np.maximum(a[..., 4:], 1e-6)
    return a


def letter(K, name):
    """trail3 의 한 글자: K.CELL 줄의 RGBA. 셈은 p2.letter 와 같다"""
    a = _cell(K, name.removeprefix('rim_'))
    lo, hi = a[..., 3], a[..., 4]
    lo = 1 - (1 - hi) / (1 - lo) if name.startswith('rim_') else lo
    rows = [[(*(round(v) for v in c), round(255 * min(k * 255 / T2.T.FULL, 1))) if k > .02 else (0, 0, 0, 0) for c, k in zip(*q)] for q in zip(a[..., :3], lo)]
    if not any(row[-1][3] for row in rows):
        rows[0][-1] = (*K.DUSK, 1)                               # 글자의 너비는 마지막으로 그려진 칸까지다
    return rows


PICS = {
    'vortex': (128, 128, 2, (0, 1), vortex),
    'leap': (64, 144, 3, ('half', 'full', 'left', 'last'), leap),
    'wire': (128, 24, 6, (0, 1), wire),
    'shoot': (64, 160, 3, ('full', 'thin', 'left', 'last'), shoot),
    'slit': (256, 8, 1, (0,), slit),
    'rag': (24, 24, 4, (0, 1), rag),
    'gilt': (16, 40, 2, (0,), gilt),
    'chip': (16, 16, 4, (0, 1), chip),
    'splint': (8, 40, 3, (0,), splint),
    'straw': (8, 32, 2, (0,), straw),
}
COLS = {'vortex': 2, 'leap': 4, 'wire': 2, 'shoot': 4, 'slit': 1, 'rag': 8, 'gilt': 2, 'chip': 8, 'splint': 3, 'straw': 2}
V.SEED.update({n: 1700 + 37 * i for i, n in enumerate(PICS, len(V.PICS))})
V.PICS.update(PICS)                                             # 앞의 두 페이즈의 표에 잇는다: 그림 · 모델 · 아이템 정의를 쓰는 일은 bolts 가 한다
V.COLS.update(COLS)


# =====================================================================================================================
# 2. 모델
def _vortex(_v, f):
    """나이 = 그림(0 1 뒤의 온 그림 둘, 2 3 앞의 밝은 줄기 둘)"""
    return [((0, 0, 0), (1, 0, 0), (0, 1, 0), 'vortex', f % 2, f // 2, 0)]


KINDS3 = 6                                                      # 별의 줄의 가지 수. 나이 = 가지 + 6 × (0 가는 줄, 1 밝아진 줄): 가지가 스스로 바뀌면 깜박인다


def _wire(_v, f):
    """물 위에 누운 네 토막(16칸)"""
    k, lit = f % KINDS3, f // KINDS3
    return [((0, 0, z), (0, 0, LONG / 8), (12 / 32 * (1, -1)[(k + i) % 2], 0, 0), 'wire', (k + 2 * i) % KINDS3, lit, 0) for i, z in enumerate((-6, -2, 2, 6))]


POSTS = ((-0.9, 0.8), (1.5, 4.4), (3.0, 3.5), (4.5, 2.5), (6.0, 1.8), (7.5, 1.2))      # 별의 줄에서 솟는 번개들: 가운데에서의 자리(+ = 카메라에서 먼 쪽), 높이. 카메라는 가운데에서 3칸 남짓 뒤에 있다: 그쪽에는 하나만, 낮게


def _geyser(v, f):
    """줄 하나를 따라 솟는 갈래 열: 자리마다 엇갈린 두 장"""
    r, out = V._paint().Rng(5200 + 17 * v), []
    for z, h in POSTS:
        z, h, a, x = z + r(-.35, .35), h * r(.85, 1.12), r(0, 3.14), r(-.12, .12)
        for t in (a, a + math.pi / 2):
            out.append(((x, h / 2, z), (.29 * h ** .75 * math.cos(t), 0, .29 * h ** .75 * math.sin(t)), (0, h / 2, 0), 'shoot', int(r(0, 2.999)), f, int(r() < .5)))
    return out


G3 = {'rag': (0.050, 0.17), 'gilt': (0.040, 0.16), 'chip': (0.090, 0.03), 'splint': (0.080, 0.05), 'straw': (0.030, 0.17)}      # 떨어지는 빠르기, 공기에 걸리는 몫
CUT_UP, DISC_UP = 1.3, 2.6                                      # 끊어지는 팔 · 원판의 가운데의 높이(칸): 조각이 물에 닿는 때를 여기서 센다


def way(kind, start, v, t):
    """던져진 뒤 t 틱에 있는 자리(p2.way 와 같은 셈, 물건마다의 무게로)"""
    g, drag = G3[kind]
    e = (1 - math.exp(-drag * t)) / drag
    return start[0] + v[0] * e, start[1] + (v[1] + g / drag) * e - g / drag * t, start[2] + v[2] * e


def lands(kind, start, v, up):
    return next(t for t in range(99) if way(kind, start, v, t)[1] < -up)


# 날아가는 것들: (그림, 처음 자리, 처음 빠르기(칸/틱), 한 틱에 도는 각도, 크기). 자리는 부른 자리에서 왼쪽 · 위 · 앞
CUTS = (('rag', (0.02, 0.05, 0.04), (0.10, 0.16, 0.10), 19, 1.90), ('rag', (-0.05, 0.0, 0.05), (-0.14, 0.12, 0.13), -23, 1.55), ('rag', (0.04, -0.05, 0.0), (0.05, 0.06, 0.17), 15, 2.10), ('rag', (0.0, 0.08, 0.0), (-0.06, 0.22, 0.05), -17, 1.30),
        ('gilt', (0.03, 0.02, 0.06), (0.17, 0.20, 0.09), 13, 1.35), ('gilt', (-0.03, 0.0, 0.06), (-0.12, 0.24, 0.12), -16, 1.15), ('gilt', (0.0, 0.05, 0.03), (0.03, 0.15, 0.20), 11, 1.30))
SPLITS = (('chip', (0.30, 0.42, 0.12), (0.16, 0.15, 0.10), 29, 1.30), ('chip', (-0.36, 0.10, 0.12), (-0.15, 0.20, 0.13), -33, 1.05), ('chip', (0.55, 0.60, 0.10), (0.21, 0.10, 0.06), 25, 0.80), ('chip', (-0.60, -0.20, 0.10), (-0.10, 0.09, 0.16), -27, 1.40),
          ('chip', (0.05, 0.16, 0.14), (0.04, 0.24, 0.17), 37, 0.90), ('chip', (-0.12, -0.04, 0.14), (-0.05, 0.06, 0.20), -21, 1.10), ('chip', (0.85, 0.75, 0.08), (0.12, 0.18, 0.12), 31, 0.70))


def _falls(pieces, up):
    return sorted((lands(k, p, v, up), way(k, p, v, lands(k, p, v, up))) for k, p, v, _s, _z in pieces)


def _plips(falls):
    """조각이 떨어진 자리마다 튀는 작은 물(p2 의 _plips 와 같다). 첫 나이는 비었다(아직 날고 있다)"""
    def faces(_v, f):
        out = []
        for i, (t, (x, _y, z)) in enumerate(falls):
            age = f - 1 - (t - falls[0][0])
            if f and 0 <= age < 6:
                for a in (0.5, 0.5 + math.pi / 2):
                    out.append(((x, 0.21, z), (0.24 * math.cos(a), 0, 0.24 * math.sin(a)), (0, 0.24, 0), 'plip', i % 3, age // 2, 0))
        return out
    return faces


FALLS = {'plips_cut': _falls(CUTS, CUT_UP), 'plips_split': _falls(SPLITS, DISC_UP)}
MODELS = {
    'vortex': (1.0, 1, 4, _vortex),
    'leap': (2.3, 6, 4, V._post('leap', 44)),
    'wire': (6.0, 1, 2 * KINDS3, _wire),
    'geyser': (5.6, 3, 4, _geyser),
    'slit': (2.4, 1, 1, lambda v, f: [((0, 0, 0), (2.4, 0, 0), (0, 0.1, 0), 'slit', 0, 0, 0)]),
    'rag': (1.0, 4, 1, P2._scrap('rag', 12 / 64, 12 / 64, 1)),
    'gilt': (1.0, 2, 1, P2._scrap('gilt', 8 / 64, 20 / 64)),
    'chip': (1.0, 4, 1, P2._scrap('chip', 8 / 64, 8 / 64, 1)),
    'splint': (1.0, 3, 1, P2._scrap('splint', 4 / 64, 20 / 64)),
    'straw': (1.0, 2, 1, P2._scrap('straw', 4 / 64, 16 / 64)),
    **{n: (4.0, 1, f[-1][0] - f[0][0] + 7, _plips(f)) for n, f in FALLS.items()},
}
V.MODELS.update(MODELS)
V.FIT.update({n: m[0] for n, m in MODELS.items()}, thrown=1)
V.PLAIN.update(('rag', 'gilt', 'chip', 'splint', 'straw', *FALLS))

# 던진 칼: 리그의 칼 그대로다. 도는 가운데만 손잡이에서 무게 가운데로 옮긴다(손잡이에서 도는 칼은 던진 것으로 보이지 않는다)
BLADE, SWORD, HEFT = 'raiden/p3/blade', 3.36, 1.3               # 아이템, 디스플레이의 크기(리그와 같다: 1.12 × 3), 손잡이의 가운데에서 도는 점까지(칸)


def resources():
    """bolts 의 표에 없는 것: 던진 칼의 아이템 정의와 모델"""
    import json
    dump = lambda d: json.dumps(d, separators=(',', ':')) + '\n'      # noqa: E731
    return {'items/mboss_rd/thrown.json': dump({'model': {'type': 'minecraft:model', 'model': 'rlk:item/mboss_rd/thrown', 'tints': [{'type': 'minecraft:constant', 'value': 0xF8FDFE}]}}),
            'models/item/mboss_rd/thrown.json': dump({'parent': f'rlk:item/{BLADE}', 'display': {'fixed': {'translation': [0, round(-16 * HEFT / SWORD, 4), 0]}}})}


# =====================================================================================================================
# 3. 명령
def unseen(line):
    """처음 모습 동안 보이지 않는다"""
    return line.replace('view_range:2f', 'view_range:0f').replace(',n:{', ',n:{view_range:2f,', 1)


def fly(kind, start, v, spin, size, seed, up, late=0):
    """물건 하나가 날아가 물에 든다. up = 부르는 자리의 높이(칸), late = 떨어지기 시작할 때까지의 틱(그동안은 아직 붙어 있다: 보이지 않는다)"""
    r = V._paint().Rng(7600 + seed)
    first, axis = V.after(V.turn((0, 1, 0), r(-60, 60)), V.turn((0, 0, 1), r(0, 360))), (r(-1, 1), r(-0.5, 0.5), r(-1, 1))
    ts = range(0, lands(kind, start, v, up) + 3, 2)
    steps = [f'transformation:{{translation:{V._v(way(kind, start, v, t))},left_rotation:{V._v(V.after(V.turn(axis, spin * t), first))}}},start_interpolation:0,interpolation_duration:2,PortalCooldown:{FAR}' for t in ts]
    line = V.card(kind, (1 + late,) + (2,) * (len(ts) - 1), size, at=start, rot=first, steps=steps)
    return unseen(line) if late else line


def small(c, k, life=None):
    """오프닝의 그림 한 장(op_fx.card.Card)을 k 배로. life = 다른 수명(걸음의 때를 거기에 맞추어 줄인다)"""
    from op_fx.card import size3
    c = copy.deepcopy(c)
    q = (life or c.life) / c.life
    c.pos, c.life = tuple(k * x for x in c.pos), life or c.life
    c.states = [(round(t * q), {**s, 's': tuple(k * x for x in size3(s['s'])), 'at': tuple(k * x if i != 1 or abs(x) > .1 else x for i, x in enumerate(s['at']))}) for t, s in c.states]      # 물 위에 누운 것의 높이는 그대로
    return c


def old(*cards, tags=()):
    """오프닝의 그림들을 부르는 줄: 태그와 시계만 이 보스의 것이다. 모델(item)은 fx/e/world 가, 글꼴의 그림(glyph)은 e/p3/clock 이 넘긴다. 부른 쪽으로 돌리는 줄은 stand 가 붙인다"""
    out = []
    for c in cards:
        line = c.summon()
        a = line.index('Tags:[')
        mine = (api.TAGS['fx'], V.CARD) if c.kind == 'item' else (GLYPH, LIVE)
        line = line[:a] + 'Tags:["' + '","'.join((*mine, *tags, 'rlk_room', 'rlk_mb_aux', *(() if c.free else (NEW,)))) + '"' + line[line.index(']', a):]
        out.append(re.sub(r'interpolation_duration:(\d+),transformation', lambda m: m[0] if int(m[1]) < 2 else f'interpolation_duration:{m[1]},PortalCooldown:{FAR},transformation', line))
    return out


def stand(*cards, tags=()):
    """old 와, 카메라를 보지 않는 것을 부른 쪽으로 돌리는 줄. rotated ~ 0 으로 부르는 안의 함수에서 쓴다"""
    here = f'@e[tag={NEW},distance=..0.1]'
    return [*old(*cards, tags=tags), f'tp {here} ~ ~ ~ ~ ~', f'tag {here} remove {NEW}']


def _opening():
    """오프닝의 그림에서 온 것들: 이름 -> 카드들"""
    from op_fx import card as C, effects as E, mesh as M
    assert C.FLOOR == api.CY
    g, it, up, foot = C.glyph, C.item, 14.0, 0.05
    s, h = WIDE * M.SCALE['wave'], 1.4 * WIDE                   # 오프닝에서 검기는 물 위 1.4칸에서 간다: 여기서는 바닥에서 부르고 그림이 올라앉는다
    out = {'wave': [it([(0, dict(p='wave', s=(s * .3, s * .2, s * .3), at=(0, h * .3, 0))), (4, dict(s=s, at=(0, h, 0)))], 90, view=8, tpd=1)],
           'wake': [small(c, WIDE, 12) for c in E.EFFECTS['wake'].looks[0]]}
    # 두 반쪽은 플레이어의 앞에서 벌어져 카메라(플레이어의 뒤 3.5칸)의 양옆을 지난다. 오프닝에서는 카메라가 멀리 있어 똑바로 갔다
    turn = lambda k, y, z: C.qmul(C.turn('y', y * k), C.turn('z', z * k))      # noqa: E731
    out['halves'] = [it([(0, dict(p=n, s=WIDE * M.SCALE[n], at=(0, h, 0))), (2, dict(at=(1.0 * k, h + .1, 1.6), q=turn(k, 10, 5), s=WIDE * M.SCALE[n])), (6, dict(at=(3.2 * k, h - .1, 6.4), q=turn(k, 26, 10), s=WIDE * M.SCALE[n] * .95)),
                         (12, dict(at=(6.4 * k, -1.2, 13.0), q=turn(k, 44, 16), s=WIDE * M.SCALE[n] * .84)), (17, dict(at=(8.6 * k, -5.2, 18.0), q=turn(k, 58, 18), s=WIDE * M.SCALE[n] * .72))], 17, view=8) for n, k in (('half_l', 1), ('half_r', -1))]
    # 반쪽이 가른 물: 가는 길의 바깥쪽에 벽이 차례로 선다. 처음에는 어둡고(아직 오지 않았다) 반쪽이 지나는 틱에 솟는다
    wall = []
    for k, pic in ((1, 'wallr'), (-1, 'walll')):
        for late, x, z, big in ((2, 1.5, 1.4, .62), (4, 2.6, 4.0, .80), (7, 4.2, 7.6, .95)):
            q = C.qmul(C.turn('y', 66 * k), C.turn('x', 20))
            at = lambda length, high, w: dict(s=(length * big, high * big), at=M.add((x * k + w * k, -.06, z), C.qrot(q, (0, high * big / 2, 0))), q=q)      # noqa: B023, E731
            wall.append(g([(0, dict(p=None, **at(3.6, .9, 0))), (late, dict(p=f'{pic}_0', **at(3.8, 1.5, .1))), (late + 3, dict(p=f'{pic}_1', **at(4.2, 2.4, .3))), (late + 6, dict(p=f'{pic}_2', **at(4.5, 2.6, .5))), (late + 9, dict(p=f'{pic}_3', a=.9, **at(4.7, 2.2, .7))), (late + 13, dict(a=.3, **at(4.9, 1.7, .9)))], late + 13, view=3))
    out['walls'] = wall
    # 칼에 떨어지는 번개: 오프닝의 bolt_sky 에서 처음 여덟 틱만. 가지의 모양이 부를 때마다 다르게 셋
    for i, shapes in enumerate(((0, 2, 3), (1, 3, 0), (3, 0, 2))):
        a, b, c = shapes
        out[f'charge_{i}'] = [g([(0, dict(p=f'bolt_{a}', s=(3.5, up), a=.99)), (2, dict(p=f'bolt_{b}')), (4, dict(p=None)), (5, dict(p=f'bolt_{c}', a=.9)), (7, dict(p=None))], 8, pos=(0, up / 2 - .05, 0), bb='vertical', view=4),
                              g([(0, dict(p=f'arc_{i}', s=1.5, a=.95, at=(0, 0, .2))), (2, dict(p=f'arc_{i + 3}')), (4, dict(p=None)), (5, dict(p=f'arc_{(i + 2) % 6}', s=1.1)), (7, dict(p=None))], 8, bb='center', view=4),
                              g([(0, dict(p='pool_0', s=6.4, a=.62)), (2, dict(p='pool_1')), (4, dict(p=None)), (5, dict(p='pool_0', a=.45)), (7, dict(p=None))], 8, floor=foot, view=4)]
    # 빛기둥: 오프닝의 것은 60틱이다. 여기서는 18틱: 세 틱에 서고, 숨 쉬고, 네 틱에 가늘어진다. 거두는 것은 시계다(패턴의 틱이 still 이면)
    pillar = [g([(0, dict(p='pillar', s=(w * .35, 24), a=.1, at=(0, 0, -.35 - .1 * w))), (3, dict(s=(w, 24), a=a)), (8, dict(s=(w * 1.05, 24), a=a * .92)), (14, dict(s=(w * .96, 24), a=a * 1.04)), (18, dict(s=(w * .25, 24), a=.1))], 24, pos=(0, 11.95, 0), bb='vertical', view=4)
              for w, a in ((2.6, .42), (1.1, .70))]
    out['pillar'] = [*pillar, g([(0, dict(p='pool_1', s=1.2, a=.1)), (4, dict(s=4.4, a=.55)), (14, dict(s=4.8, a=.5)), (18, dict(s=3.6, a=.1))], 24, floor=foot, view=4)]
    out['burst'] = [small(c, .62) for c in E.burst(1.0, 'r')]
    out['plunge'] = [small(c, .5) for c in E.burst(1.0, 'l')]
    return out


def effects(K, inner):
    """api3.FX3 의 효과들: 이름 -> (설명, 줄). K = build_raiden_fx 의 물 · 불티와 시계를 돌리는 줄, inner = 안에서만 부르는 함수(여기에 더한다)"""
    here = f'@e[type=minecraft:item_display,tag={V.FRESH},distance=..0.1]'
    aim, level = f'tp {here} ~ ~ ~ ~ ~', f'execute rotated ~ 0 run tp {here} ~ ~ ~ ~ ~'
    on_floor = lambda n: f'execute positioned ~ {api.CY} ~ rotated ~ 0 run function {FN}{n}'      # noqa: E731
    flat = lambda n: f'execute rotated ~ 0 run function {FN}{n}'      # noqa: E731
    side = lambda x, z, *k: f'execute positioned ^{V._n(x)} ^ ^{V._n(z)} run {K.jet(*k)}'      # noqa: E731
    op, out, O = _opening(), {}, api.OBJ
    beam = f'@e[type=minecraft:text_display,tag={PILLAR}'
    glide = ',teleport_duration:1'

    # ---- 소용돌이. 한 틱 만에 점이 되어 나타나고, 세 틱에 열리고(130도 감기며), 남은 틱을 둘로 나누어 돈다. 닫힐 때는 다시 감기며 네 틱에 점이 된다
    def swirl(n, z, spin, first):
        """소용돌이의 한 장. n = 나이(그림), z = 앞으로 나온 만큼, spin = 뒤의 것에 대한 빠르기"""
        q = lambda deg: V._v(V.turn((0, 0, 1), first + spin * deg))      # noqa: E731
        go = lambda ticks, deg, size='': f'start_interpolation:0,interpolation_duration:{ticks},PortalCooldown:{FAR},transformation:{{left_rotation:{q(deg)}{size}}}'      # noqa: E731
        whole, none = (f',scale:{V._v((k, k, 1))}' for k in (1.0, 0.03))
        line = V.card('vortex', ('1', '3', '$(a)', '$(b)', '4'), (.12, .12, 1), tags=(VORTEX,), at=(0, 0, z), rot=V.turn((0, 0, 1), first), steps=[None, go(3, 90, whole) + glide, go('$(a)', 170), go('$(b)', 250), go(4, 360, none)])
        return '$' + line.replace('count:1,', f'count:{n},')
    out['vortex'] = ('작은 소용돌이: 문의 소용돌이와 같은 그림, 반지름 0.8칸. 부른 자리에서 보는 쪽을 향해 선다(팔이 나올 쪽을 보고 부른다). 4틱에 열리고, {t} 틱(6보다 크게) 뒤에 4틱에 걸쳐 닫힌다. 태그 rlk_rd_vx: 두 장 모두 가운데에 서 있어서, 있던 자리에서 distance=..0.2 로 찾아 tp 하면 함께 미끄러진다', [
        '$scoreboard players set #rdfN tmp $(t)', 'scoreboard players remove #rdfN tmp 5', f'execute store result storage {V.BOX}.a int 0.5 run scoreboard players get #rdfN tmp', f'execute store result score #rdfA tmp run data get storage {V.BOX}.a',
        'scoreboard players operation #rdfN tmp -= #rdfA tmp', f'execute store result storage {V.BOX}.b int 1 run scoreboard players get #rdfN tmp',
        'scoreboard players add #rdfV tmp 1', 'execute unless score #rdfV tmp matches 0..1 run scoreboard players set #rdfV tmp 0', *[f'execute if score #rdfV tmp matches {i} run function {FN}vortex_{i} with storage {V.BOX}' for i in range(2)]])
    for i in range(2):
        inner[f'p3/vortex_{i}'] = [swirl(1 + i, 0, 1, 140 * i), swirl(4 - i, .05, 1.45, 60 + 140 * i), aim, K.CLOCK]

    # ---- 던진 칼. 손잡이의 끝이 아니라 무게 가운데에서 돈다. 도는 바닥은 플레이어 쪽과 그녀의 왼쪽으로 기울었다: 화면에서 납작한 줄이 되지 않고, 낮은 쪽에서 칼끝이 물을 친다
    lay, tilt, spin = (.5, .5, .5, .5), V.after(V.turn((1, 0, 0), 17), V.turn((0, 0, 1), -13)), 90
    turn = lambda i: V.after(V.after(tilt, V.turn((0, 1, 0), spin * i)), lay)      # noqa: E731
    steps = [f'item:{{count:{i + 1}}},start_interpolation:0,interpolation_duration:1,transformation:{{left_rotation:{V._v(turn(i))}}}' + (glide if i == 1 else '') for i in range(16)]
    out['thrown'] = ('옆으로 돌며 나는 큰 칼: 리그의 칼 그대로 한 틱에 90도씩 돈다. 손을 떠난 틱에 그 자리(자루)에서, 나는 쪽을 보고 부른다. 보이는 것은 다음 틱부터다(그때 리그가 칼을 감춘다). 태그 rlk_rd_tb. 옮기는 일은 모듈이 tp 로 한다(한 틱에 한 번, 둘째 틱부터 미끄러진다). kill 하면 없어진다. 16틱 뒤에는 스스로 사라진다', [
        unseen(V.card('thrown', (1,) * 16, SWORD, tags=(THROWN, LIVE), rot=turn(0), steps=steps).replace('item_display:"none"', 'item_display:"fixed"')), aim, K.CLOCK, CLOCK])
    inner['p3/spray'] = ['# @s = 던진 칼(그 자리와 방향). 낮은 쪽을 칼끝이 지나는 틱과 자루 끝이 지나는 틱에 물이 튄다. 아이템의 개수 = 나이', 'execute store result score #rdfO tmp run data get entity @s item.count',
                         *[f'execute if score #rdfO tmp matches {n} positioned ^{x} ^ ^{z} positioned ~ {api.CY} ~ rotated ~ 0 run function {FN}spray_{i}' for n, x, z, i in ((2, 1.7, 1.9, 0), (4, 1.5, 1.6, 1), (6, 1.7, 1.9, 0), (8, 1.5, 1.6, 1), (10, 1.7, 1.9, 0))]]
    # 이 시계가 e/world 보다 먼저 도는 틱에 K.BORN 을 부르면 그 틱의 e/world 가 다시 예약되어(replace) 돌지 않는다: 번개와 던진 칼의 모습이 멈춘다
    born = f'function {FN}born'
    inner['p3/born'] = ['# e/born 에서 시계를 돌리는 줄을 뺀 것: e/p3/clock 안에서 부른 조각에 쓴다(그때 e/world 는 이미 돌고 있다)', *K.engine()['born'][1:-1]]
    inner['p3/spray_0'] = [K.flat('cut', .9, 2.0, .3, (.5, .85), -.6), K.jet(0, 1.3, 1.0), K.drop(-40, .9, .6, .046, 301), K.drop(62, .8, .5, .040, 302, K.BLUE), K.drop(12, 1.1, .7, .042, 303), born]
    inner['p3/spray_1'] = [K.flat('ring', 1.1), K.jet(1, .8, .55), K.drop(-70, .6, .36, .034, 304), born]
    up = api3.FLY3['throw']['up']
    out['bounce'] = (f'칼이 번개가 되어 위로 튀어 오른다: 부딪친 자리에서 {up:g}칸 위까지 한 가닥이 서고, 두 틱 뒤 그 끝에서 라이덴이 나타나는 쪽으로 건너간다(순간이동의 표식이나 몸이 있는 쪽). 칼이 부딪친 자리에서 부른다. 방향은 쓰지 않는다. 5틱', [
        V.card('leap', (1, 1, 2, 1), 1.0, bb='vertical', extra=()), V.card('burst', (1, 1, 1, 1), .8, bb='center', extra=()), K.spark(70, 50, .9, .34, 310), K.spark(-75, 42, .85, .30, 311), K.spark(10, 74, 1.0, .32, 312), K.BORN,
        f'execute unless entity {MARK} positioned ~ ~{V._n(up)} ~ facing entity {BODY} feet rotated ~ -2 run function {FN}bounce', f'execute if entity {MARK} positioned ~ ~{V._n(up)} ~ facing entity {MARK} feet rotated ~ -2 run function {FN}bounce', K.CLOCK])
    inner['p3/bounce'] = [unseen(V.card('home', (2, 1, 1, 1), (1, 1, 2.5), steps=[None, 'item:{count:1}', 'item:{count:2}', 'item:{count:3}'])), aim]

    # ---- 오프닝의 검기
    out['charge'] = ('칼에 떨어지는 번개(오프닝의 그림): 하늘에서 칼끝까지. 손이 하나 쥘 때마다 칼끝에서 부른다. 방향은 쓰지 않는다. 8틱', [
        'scoreboard players add #rdfV tmp 1', 'execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0', *[f'execute if score #rdfV tmp matches {i} run function {FN}charge_{i}' for i in range(3)], CLOCK])
    for i in range(3):
        inner[f'p3/charge_{i}'] = old(*op[f'charge_{i}'])
    out['pillar'] = (f'하늘까지 선 보라색 빛기둥(오프닝의 그림). 칼 아래의 바닥에서 부른다. 방향은 쓰지 않는다. 패턴의 틱이 still({STILL})에 이르면 빛기둥도 그 소리도 스스로 끊긴다. 18틱', [on_floor('pillar'), CLOCK])
    inner['p3/pillar'] = old(*op['pillar'], tags=(PILLAR,))
    inner['p3/still'] = ['# 검기의 앞: 아무것도 없다. 아무 소리도 없다', f'kill {beam}]', *[f'stopsound @a[tag=player] hostile minecraft:{e}' for e, _v, _p in SOUNDS['pillar']]]
    out['wave'] = (f'오프닝의 거대한 검기(반 너비 {7 * WIDE:.1f}칸). 칼 앞의 바닥에서, 가는 쪽을 보고 부른다(높이는 그림이 갖고 있다). 태그 rlk_rd_wv. 옮기는 일은 모듈이 tp 로 한다(한 틱에 한 번, 미끄러진다). 가르는 물은 스스로 튀긴다. kill 하면 없어진다. 90틱 뒤에는 스스로 사라진다', [
        flat('wave'), K.CLOCK, CLOCK])
    inner['p3/wave'] = [x.replace('teleport_duration:1', 'teleport_duration:0').replace(',n:{', ',n:{teleport_duration:1,', 1) for x in stand(*op['wave'], tags=(WAVE, LIVE))]      # 돌려 놓는 틱에는 미끄러지지 않는다
    inner['p3/wake'] = ['# @s = 검기(그 자리와 방향): 두 틱에 한 번 양옆으로 물벽이 선다', 'scoreboard players add #rdfK tmp 1', 'execute unless score #rdfK tmp matches 0..1 run scoreboard players set #rdfK tmp 0',
                        f'execute if score #rdfK tmp matches 0 positioned ~ {api.CY} ~ rotated ~ 0 run function {FN}wake_go']
    inner['p3/wake_go'] = stand(*op['wake'])
    out['wave_split'] = ('검기가 플레이어 앞에서 둘로 갈라져 양옆으로 지나간다. 검기가 있던 자리(바닥)에서, 검기가 가던 쪽을 보고 부른다. 날아오던 검기(rlk_rd_wv)는 여기서 거둔다. 양옆의 길을 따라 물이 선다. 20틱', [
        f'scoreboard players set @e[type=minecraft:item_display,tag={WAVE}] {O} 2', f'tag @e[type=minecraft:item_display,tag={WAVE}] remove {WAVE}', on_floor('halves'), K.CLOCK, CLOCK])
    inner['p3/halves'] = [*old(*op['halves'], *op['walls']), *stand()]

    # ---- 별
    # 옆으로 흔들리는 폭 · 길이 · 앞으로 옮긴 칸: 온 쪽의 끝에서 간 쪽의 끝까지 세 틱에 그어지고, 그다음에는 아홉 틱마다 폭이 좁아졌다 넓어지고 앞뒤로 조금씩 미끄러진다. 한 줄이 기어 다닌다
    crawl = ((1.3, .5, -4), (1, 1, .1), (.72, 1, .45), (1.12, 1, .2), (.66, 1, -.2), (1.05, 1, -.5), (.7, 1, -.1), (1.15, 1, .35), (.8, 1, .6), (1.1, 1, .1))
    fit = V.FIT['wire']
    steps = [f'transformation:{{translation:{V._v((0, .045, z))},scale:{V._v((fit * x, fit, fit * k))}}},start_interpolation:0,interpolation_duration:{3 if i == 1 else 9},PortalCooldown:{FAR}' for i, (x, k, z) in enumerate(crawl)]
    out['trace'] = (f'별의 한 줄: 부른 자리(플레이어의 자리)를 가운데로, 보는 쪽(라이덴이 간 쪽)으로 {LONG:g}칸. 물 위에 가늘게 남아 천천히 기어 다닌다(깜박이지 않는다). {{i}} = 몇 번째 줄(0 ~ 5). 태그 rlk_rd_st. 패턴의 틱이 v6({STAR["v6"]})에 이르면 스스로 밝아진다. '
                    'star 가 거두고, 패턴이 바뀌어도(#pt 가 첫 줄보다 이르다) 거둔다', ['$scoreboard players set #rdfN tmp $(i)', 'scoreboard players add #rdfN tmp 1', on_floor('trace'), K.CLOCK, CLOCK])
    inner['p3/trace'] = [V.card('wire', (1, 3, *(9,) * (len(crawl) - 2)), (crawl[0][0], 1, crawl[0][1]), tags=(TRACE, LIVE), at=(0, .045, crawl[0][2]), steps=steps), f'execute as {here} store result entity @s item.count int 1 run scoreboard players get #rdfN tmp', aim]
    inner['p3/lit'] = ['# @s = 별의 한 줄: 밝은 그림으로(나이 = 가지 + 6)', 'execute store result score #rdfO tmp run data get entity @s item.count', f'scoreboard players add #rdfO tmp {KINDS3}', 'execute store result entity @s item.count int 1 run scoreboard players get #rdfO tmp', f'tag @s add {LIT}']
    out['star'] = ('다섯 줄이 한꺼번에 터진다: 남아 있는 줄마다 번개가 솟고(가운데가 가장 높다) 물이 따라 솟았다 떨어진다. 줄은 여기서 거둔다. 줄이 만나는 자리(별이 터지는 자리의 바닥)에서 부른다. 방향은 쓰지 않는다. 번개 5틱', [
        f'execute as @e[type=minecraft:item_display,tag={TRACE}] at @s run function {FN}star_line', f'kill @e[type=minecraft:item_display,tag={TRACE}]', on_floor('star'), K.CLOCK, CLOCK])
    turned = 'execute store result score {} tmp run data get entity {} Rotation[0]'
    inner['p3/star_line'] = ['# @s = 별의 한 줄: 카메라에서 먼 쪽이 앞이 되게 돌려서 부른다', turned.format('#rdfA', '@s'), turned.format('#rdfC', '@a[tag=player,limit=1]'), 'scoreboard players operation #rdfA tmp -= #rdfC tmp', 'scoreboard players add #rdfA tmp 450',
                             'scoreboard players set #rdfC tmp 360', 'scoreboard players operation #rdfA tmp %= #rdfC tmp', f'execute if score #rdfA tmp matches ..180 run function {FN}star_go', f'execute if score #rdfA tmp matches 181.. rotated ~180 0 run function {FN}star_go']
    inner['p3/star_go'] = [V.card('geyser', (1, 2, 1, 1), 1.0), aim, f'tag {here} remove {V.FRESH}', *[side(x, z, i % 2, w, h) for i, (x, z, w, h) in enumerate(((.3, 1.4, 1.5, 1.7), (-.35, 3.6, 1.3, 1.3), (.4, 6.2, 1.1, .8)))], K.BORN]      # 다섯이 한 자리에서 난다: 돌려 놓은 것은 새것이 아니다
    inner['p3/star'] = [V.card('rise', (1, 2, 1, 1), 1.0, bb='vertical', extra=()), V.card('burst_l', (2, 2, 1, 1), 2.2, at=(0, .05, 0), rot=V.FLAT, extra=()), K.flat('ring', 7.0), K.flat('foam', 3.6, grow=(.4, .85)), *old(*op['burst']),
                        *[K.drop(a, o, h, .050, 320 + i, K.BLUE if i % 2 else K.BRIGHT) for i, (a, o, h) in enumerate(((30, 2.4, 1.9), (-52, 2.0, 2.3), (118, 1.8, 1.7), (-140, 2.2, 1.5)))], K.BORN]

    # ---- 손과 원판
    out['pass'] = ('칼이 손을 옮긴다: 자루에서 불티 셋과 가는 번개 한 가닥. 두 손이 만난 자리(자루)에서 부른다. 방향은 쓰지 않는다. 세 모양이 번갈아 나온다. 6틱', [
        'scoreboard players add #rdfV tmp 1', 'execute unless score #rdfV tmp matches 0..2 run scoreboard players set #rdfV tmp 0', *[f'execute if score #rdfV tmp matches {i} run function {FN}pass_{i}' for i in range(3)], V.card('arc', (1, 2), .85, bb='center', extra=()), K.BORN, K.CLOCK])
    for i, fan in enumerate((((40, 48, .95, .34), (-66, 26, .85, .30), (170, 62, .75, .26)), ((-34, 54, .95, .34), (78, 20, .85, .30), (-160, 44, .75, .26)), ((12, 66, .90, .34), (-96, 34, .90, .30), (110, 40, .75, .26)))):
        inner[f'p3/pass_{i}'] = [K.spark(*f, 330 + 3 * i + k) for k, f in enumerate(fan)]
    out['cut'] = (f'늘어진 팔이 끊어진다: 검은 천 조각 넷과 금실 셋이 앞으로 흩어져 물에 든다. 피도 번개도 없다. 끊어진 자리(물 위 {CUT_UP:g}칸쯤)에서, 몸이 보는 쪽을 보고 부른다', [
        *[fly(k, p, v, s, z, 40 + i, CUT_UP) for i, (k, p, v, s, z) in enumerate(CUTS)], level, on_floor('cut'), K.CLOCK])
    plips = lambda n: [V.card(n, (FALLS[n][0][0] - 1, *(1,) * (MODELS[n][2] - 1)), 1.0), level]      # noqa: E731
    inner['p3/cut'] = plips('plips_cut')
    out['stick'] = ('날아온 칼이 원판의 틈에 꽂힌다: 금 조각 셋과 불티 넷. 꽂힌 자리(원판의 가운데)에서, 몸이 보는 쪽을 보고 부른다', [
        *[fly('chip', p, v, s, z, 60 + i, DISC_UP) for i, (p, v, s, z) in enumerate((((.05, .05, .12), (.09, .14, .12), 34, .8), ((-.08, 0, .12), (-.12, .08, .15), -28, .65), ((0, -.08, .12), (.02, .19, .09), 25, .7)))],
        *[K.spark(*f, 350 + i) for i, f in enumerate(((52, 40, .80, .28), (-58, 28, .74, .26), (14, 70, .66, .22), (-20, -14, .60, .20)))], level, K.BORN, K.CLOCK])
    out['split'] = ('원판이 갈라진다: 틈을 따라 금 조각 일곱이 떨어져 물에 든다. 그뿐이다. 원판의 가운데(물 위 2.6칸)에서, 몸이 보는 쪽을 보고 부른다', [
        *[fly(k, p, v, s, z, 70 + i, DISC_UP, late=i % 3) for i, (k, p, v, s, z) in enumerate(SPLITS)], level, on_floor('split'), K.CLOCK])
    inner['p3/split'] = plips('plips_split')

    text, young = f'@e[type=minecraft:text_display,tag={GLYPH}', f'@e[type=minecraft:text_display,tag={T3.TR3},tag=rlk_rd_new]'
    inner['p3/trail'] = [
        '# 큰 칼이 지나온 자리(tools/mboss_raiden/trail3.py)의 새 조각: 두 틱 뒤에 펴진다. 그 사이에 패턴이 끝나 펴지 못하면 5틱 뒤에 사라진다', f'scoreboard players set {young} {O} 5', f'tag {young} remove rlk_rd_new', K.CLOCK, CLOCK]
    inner['p3/clock'] = [
        '# 3페이즈의 효과의 시계: 하나라도 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다', f'execute unless entity @e[tag={LIVE},limit=1] run return 0',
        '# 퍼펙트로 막혀 세계가 멈추는 타의 궤적은 그 틱에 거둔다(e/world 와 같은 까닭). 이어 치는 동안의 퍼펙트 패링(#btSm 1)은 세계를 멈추지 않고 화면 효과도 없다: 그대로 둔다',
        f'execute if score #btK cb matches 1 if score #btA cb matches ..5 unless score #btSm cb matches 1 run kill @e[tag={T3.TR3}]', f'execute if score #btHold cb matches 1 run return run {CLOCK}',
        '# 글꼴로 그린 그림: 이 모습의 틱이 다한 것을 다음 모습으로(e/world 가 번개에 하는 일과 같다)', f'scoreboard players remove {text}] {O} 1', f'execute as {text},scores={{{O}=..0}}] run function {api.NS}fx/e/next', f'kill {text},scores={{{O}=..0}}]',
        '# 던진 칼과 검기가 튀기는 물', *[f'execute as @e[type=minecraft:item_display,tag={t},limit=1] at @s run function {FN}{n}' for t, n in ((THROWN, 'spray'), (WAVE, 'wake'))],
        '# 빛기둥은 still 에서 꺼진다', f'execute if entity {beam},limit=1] if score #pt {O} matches {STILL}.. run function {FN}still',
        '# 별의 줄: v6 부터 밝다. 패턴이 바뀌었으면(#pt 가 첫 줄보다 이르다) 거둔다', f'execute if score #pt {O} matches {STAR["v6"]}.. as @e[type=minecraft:item_display,tag={TRACE},tag=!{LIT}] run function {FN}lit',
        f'execute if score #pt {O} matches ..{STAR["h1"] - 7} run kill @e[type=minecraft:item_display,tag={TRACE}]', CLOCK]
    assert set(out) == set(api3.FX3), set(out) ^ set(api3.FX3)
    return out


def out_effects(K, inner):
    """api3.FX_OUT 의 효과들(2페이즈의 갑주가 벗겨지는 장면): 이름 -> (설명, 줄). 거의 아무것도 없다: 떨어지는 것과 물뿐이다"""
    here = f'@e[type=minecraft:item_display,tag={V.FRESH},distance=..0.1]'
    level = f'execute rotated ~ 0 run tp {here} ~ ~ ~ ~ ~'
    e, out = f'{api.NS}fx/e/out/', {}
    side = lambda x, *k: f'execute positioned ^{V._n(x)} ^ ^ run {K.jet(*k)}'      # noqa: E731
    out['snap'] = ('언월도의 자루가 부러진다: 나뭇조각 넷, 금 조각 둘, 끊어진 자루에서 번개 한 줄기. 부러진 자리(물 위 1.6칸쯤)에서, 몸이 보는 쪽을 보고 부른다', [
        *[fly('splint', p, v, s, z, 80 + i, 1.6) for i, (p, v, s, z) in enumerate((((.05, .04, 0), (.16, .20, .10), 27, 1.0), ((-.04, 0, .03), (-.13, .15, .16), -31, .8), ((0, .06, .03), (.04, .27, .06), 22, .9), ((.03, -.05, 0), (.08, .07, .19), -24, .7)))],
        *[fly('chip', p, v, s, z, 86 + i, 1.6) for i, (p, v, s, z) in enumerate((((.06, 0, .04), (.13, .10, .14), 35, .8), ((-.05, .03, .04), (-.17, .18, .05), -29, .7)))], level, V.card('burst', (1, 2, 1, 1), .7, bb='center', extra=()), K.CLOCK])
    from op_fx import effects as E
    a, more = K.sized('out/splash', (
        ('..8', [K.flat('ring', 1.5), K.jet(0, .7, .55), K.drop(60, .4, .3, .034, 361), K.drop(-100, .36, .26, .030, 362, K.BLUE), K.BORN]),
        ('9..', [K.flat('ring', 3.4), *old(*[small(c, .55) for c in E.burst(1.0, 'r')]), *stand(), side(.7, 1, 1.1, .7), side(-.6, 0, 1.0, .6), K.drop(48, 1.0, .8, .046, 363), K.drop(-66, .9, .9, .042, 364), K.drop(150, .8, .6, .036, 365, K.BLUE), K.BORN, CLOCK])))
    out['splash'] = ('큰 것이 물에 떨어진다. {r} = 넓이(10분의 1칸): 8 까지는 매듭 하나, 넘으면 날이나 갑주의 조각. 떨어진 자리의 바닥에서 부른다', a)
    inner.update(more)
    out['rope'] = ('밧줄이 끊어진다: 지푸라기 다섯 가닥이 흩어져 천천히 떨어진다. 끊어진 자리에서, 몸이 보는 쪽을 보고 부른다', [
        *[fly('straw', p, v, s, z, 90 + i, 1.7) for i, (p, v, s, z) in enumerate((((.04, 0, .02), (.10, .08, .05), 17, 1.1), ((-.03, .03, 0), (-.09, .11, .04), -21, .9), ((0, -.03, .03), (.02, .05, .11), 14, 1.2), ((.02, .05, 0), (-.04, .14, -.03), -16, .8), ((-.05, 0, .02), (.06, .03, .08), 19, 1.0)))], level, K.CLOCK])
    out['feet'] = ('맨발이 물에 닿는다: 물결 하나가 퍼진다. 발의 자리의 바닥에서 부른다', [K.flat('ring', 3.6, grow=(.35, .7)), K.BORN])
    out['shut'] = ('두 손이 닫힌 바람에 물이 바깥으로 밀린다. 닫힌 손의 아래 바닥에서, 몸이 보는 쪽을 보고 부른다', [f'execute rotated ~{a} 0 run function {e}shut' for a in (84, -92)] + [f'function {e}shut_ring'])
    inner['out/shut'] = [K.flat('push', 4.0, 1.9, 1.7, (.5, .82), .9), *[f'execute positioned ^{x} ^ ^{z} run {K.jet(i % 2, w, h)}' for i, (x, z, w, h) in enumerate(((.9, 1.5, .8, .42), (-1.0, 1.7, .7, .36)))], K.drop(18, 1.6, .4, .038, 371), K.BORN]
    inner['out/shut_ring'] = [K.flat('ring', 4.6, grow=(.45, .75)), K.BORN]
    a = math.radians(api3.OUT_CUT)
    slant = V.turn((0, 0, 1), api3.OUT_CUT)
    out['line'] = (f'비스듬한 금 하나가 갑주를 지난다: 가는 흰 금이 두 틱, 그 자리에 보랏빛 번개 한 가닥이 세 틱 남는다. 앞에서 보아 {api3.OUT_CUT:g}도. 갑주의 앞면의 가운데에서, 몸이 보는 쪽을 보고 부른다', [
        V.card('slit', (2,), 1.0, rot=slant), unseen(V.card('streak8', (2, 1, 2, 1), (1, 1, 6.0), at=(3.0 * math.cos(a), 3.0 * math.sin(a), -.03), rot=V.after(slant, V.turn((0, 1, 0), -90)), steps=[None, 'item:{count:1}', 'item:{count:2}', 'item:{count:3}'])), level, K.CLOCK])
    out['slide'] = ('잘린 면을 따라 떨어지는 부스러기: 옻칠과 금박의 조각 여섯. 잘린 면의 가운데(물 위 2.4칸쯤, 몸에서 앞으로 .6칸)에서, 몸이 보는 쪽을 보고 부른다. 조각은 앞면에 난 금(부른 자리보다 .5칸 아래)에서, 앞으로 미끄러져 오는 윗부분보다 앞에서 떨어진다', [
        *[fly('chip', (x * math.cos(a), x * math.sin(a) - .5, .75 + .24 * i), v, s, z, 100 + i, 1.9, late=2 * i) for i, (x, v, s, z) in enumerate(((.35, (.03, .05, .15), 21, .85), (-.5, (-.04, .06, .14), -26, .7), (.8, (.05, .03, .13), 18, .95), (-.1, (.01, .07, .16), -19, .65), (-.8, (-.05, .04, .14), 24, .8), (.55, (.02, .08, .15), -22, .7)))], level, K.CLOCK])
    out['sink'] = ('조각이 가라앉은 자리의 거품과 물결. 그 자리의 바닥에서 부른다', [K.flat('foam', 2.0, grow=(.5, .85)), K.flat('ring', 2.6), side(.25, 0, .42, .24), side(-.35, 1, .36, .20), K.BORN])
    assert set(out) == set(api3.FX_OUT), set(out) ^ set(api3.FX_OUT)
    return out


# =====================================================================================================================
# 4. 소리(api3.SOUNDS3 · SOUNDS_OUT). 모두 바닐라다. 북과 나무였던 2페이즈와 달리 쇠와 쇠, 그리고 물이다: 높고 빠르다
# 박자를 세는 소리와 멀리서 나는 소리는 플레이어의 자리에서 낸다(NEAR): 크기 1의 소리는 16칸에서 없어지고 거리만큼 준다. 1보다 큰 크기는 소리를 키우지 않고 닿는 거리를 16칸의 그 배로 늘린다: 먼 데서 덜 준다
# 퍼펙트 패링의 소리보다 큰 것은 하나도 없다
BLAST, LARGE, TICK, HISS, BOLT = 'entity.firework_rocket.blast', 'entity.firework_rocket.large_blast', 'entity.bee.sting', 'block.redstone_torch.burnout', 'entity.lightning_bolt.impact'      # 번개(sounds.py)
IRON, COPPER, HIT, GROUND, LAND = 'block.chain.hit', 'block.copper.hit', 'item.trident.hit', 'item.trident.hit_ground', 'block.anvil.land'
AIR, FLAP, SWEEP, SPLASH, HIGH = 'item.spear.attack', 'entity.ender_dragon.flap', 'entity.player.attack.sweep', 'entity.generic.splash', 'entity.player.splash.high_speed'
NEAR = ('pass', 'throw', 'grip', 'pillar', 'wave', 'wave_run', 'wave_split', 'star', 'away', 'stick', 'split', 'last', 'vortex_open')
SOUNDS = {
    'pass': ((IRON, .9, 1.7), (HIT, .3, 1.9)),
    'swing': ((AIR, .75, .88), (SWEEP, .28, .72)),
    'swing_big': ((AIR, .9, .72), (FLAP, .5, .95), (SWEEP, .3, .6)),
    'palm': ((SWEEP, .5, 1.25), (TICK, .7, 1.6), (HISS, .3, 1.6)),
    'strike': ((LAND, .40, .86), (GROUND, .55, .95), ('block.netherite_block.hit', .7, 1.3)),      # 1페이즈의 창(LAND .3/1.5)보다 낮고 크고, 울림이 길다
    'strike_palm': ((BLAST, .7, 1.5), ('entity.player.attack.strong', 1, .8), (HISS, .45, 1.5)),
    'grab': (('item.armor.equip_netherite', 1.8, .8), ('block.chain.place', 1.8, .7), (LAND, .55, 1.2)),
    'bend': (('block.chain.break', 1.8, .7), ('entity.turtle.egg_crack', 1.6, .6), (BLAST, 1, 1.2)),
    'throw': (('item.trident.throw', .8, .8), (FLAP, .4, 1.2)),
    'fly': (('item.trident.return', 2, 1.5),),
    'bounce': ((HIT, .6, 1.3), (BLAST, .8, 1.3), (HISS, .4, 1.7)),
    'vortex_open': (('entity.breeze.inhale', 1, 1.3), ('block.respawn_anchor.charge', .5, 1.6)),
    'vortex_shut': (('block.vault.close_shutter', .6, 1.7), ('entity.breeze.jump', .2, 1.8)),
    'pillar': ((BOLT, .3, 1.4), ('entity.warden.sonic_charge', .45, 2.0)),      # 오프닝에서 칼을 내리기 전의 소리: 커지다가 still 에서 뚝 끊긴다(e/p3/still)
    'wave': (('entity.breeze.wind_burst', 1.6, .8), (FLAP, 1.6, .7), ('item.trident.riptide_3', 1.2, .9)),
    'wave_run': ((HIGH, .95, .9),),
    'wave_split': (('item.trident.return', .7, .8), (SPLASH, 1, .8), (HIGH, .85, .8)),
    'trace': ((HISS, .3, 1.8), (TICK, .25, 1.4)),
    'star': ((BOLT, .9, 1.1), (LARGE, .8, .9), (SPLASH, .6, .7)),
    'cut': (('block.wool.break', 1.6, .7), ('item.axe.strip', 1.6, .8), ('block.chain.break', 1.6, .8), (HIT, 1, .9), (SWEEP, .8, .9)),
    'away': ((LAND, .45, 1.35), ('item.trident.throw', 1.2, .7)),
    'stick': ((GROUND, 1.6, 1), (COPPER, 1.6, .8), (LAND, .5, 1)),
    'split': (('block.copper.break', 2, .6), ('block.heavy_core.break', 2, .8), ('item.shield.break', 1, .8), (COPPER, 1.6, 1.6)),
    'last': ((HIT, 1.1, .9), (SWEEP, 1.1, .7), ('entity.player.attack.crit', 1, .7), ('item.trident.throw', .7, .6)),
}
GRIP = ((1.25, .55), (1.05, .65), (.88, .75), (.74, .87), (.60, 1.0))      # 다섯 번의 쥠: (높이, 무게). 점점 낮고 무겁고, 칼에 떨어지는 번개도 점점 크다. 그 울림은 빛기둥의 소리와 함께 멎는다(still)


def grip(p, w):
    return (('item.armor.equip_netherite', .9 * w, p), ('block.note_block.basedrum', w, .8 * p), (LARGE, .9 * w, .75 + .4 * p), ('block.heavy_core.place', 1.2 * w, p), (BOLT, .7 * w * w, 1.1 + .3 * p))


SOUNDS_OUT = {
    'snap': (('entity.zombie.break_wooden_door', .6, 1.0), ('block.wood.break', 1.6, .6), ('item.shield.break', .5, 1.2)),
    'blade': ((GROUND, 1.6, .6), (SPLASH, 1.4, .7), ('block.heavy_core.place', 1.4, .6)),
    'rope': (('block.cobweb.break', 1.6, .8), ('block.wool.break', 1.6, 1.2), ('item.lead.break', 1.4, .8)),
    'feet': (('block.pointed_dripstone.drip_water', 2, .7), ('entity.generic.swim', .3, 1.2)),
    'shut': (('block.heavy_core.place', 2, .5), ('block.wool.place', 2, .5), ('entity.ravager.step', .8, .5)),
    'slash': ((HIT, 1, 1.7), (SWEEP, 1, 1.6)),
    'slide': (('block.deepslate.step', 2, .6), ('block.grindstone.use', 1.4, .6)),
    'crash': ((SPLASH, 1.8, .5), (HIGH, 1.6, .6), ('block.heavy_core.place', 1.2, .5)),
}


def sounds(K, inner):
    """api3.SOUNDS3 의 소리들: 이름 -> 줄"""
    L, near = K.L, 'execute at @a[tag=player,limit=1] run '
    out = {n: [(near if n in NEAR else '') + L.sound(*x) for x in layers] for n, layers in SOUNDS.items()}
    out['pass'] = ['scoreboard players add #rdfW tmp 1', 'execute unless score #rdfW tmp matches 0..2 run scoreboard players set #rdfW tmp 0',      # 세 높이를 돌아가며
                   *[f'execute if score #rdfW tmp matches {i} at @a[tag=player,limit=1] run {L.sound(e, v, q * k)}' for i, k in enumerate((1.0, .94, 1.05)) for e, v, q in SOUNDS['pass']]]
    at = [api3.ev('p3_five', f'g{i}') for i in range(1, 6)]
    edge = [f'..{at[1] - 3}', *[f'{a - 2}..{b - 3}' for a, b in zip(at[1:], at[2:])], f'{at[4] - 2}..']
    out['grip'] = ['# 다섯 번 가운데 몇 번째인가는 패턴의 틱에서 안다', *[f'execute if score #pt {api.OBJ} matches {m} at @a[tag=player,limit=1] run function {FN}grip_{i}' for i, m in enumerate(edge, 1)]]
    for i, (p, w) in enumerate(GRIP, 1):
        inner[f'p3/grip_{i}'] = [L.sound(*x) for x in grip(p, w)]
    assert set(out) == set(api3.SOUNDS3), set(out) ^ set(api3.SOUNDS3)
    return out


def out_sounds(K):
    """api3.SOUNDS_OUT 의 소리들. 이 장면에는 이 소리들밖에 없다"""
    assert set(SOUNDS_OUT) == set(api3.SOUNDS_OUT)
    return {n: [K.L.sound(*x) for x in layers] for n, layers in SOUNDS_OUT.items()}
