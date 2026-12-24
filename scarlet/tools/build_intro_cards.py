#!/usr/bin/env python3
"""등장 장면(seq/intro)의 카드 그림: 글꼴 rlk:intro 와 그 그림을 리소스팩에 쓴다 (numpy 와 PIL 이 있어야 한다).

    python3 tools/build_intro_cards.py --resourcepack <리소스팩>

쓰는 것: assets/rlk/font/intro.json + assets/rlk/textures/font/intro/<이름>.png. 어느 그림이 어느 글자인지, 크기와 놓는 기준점은
tools/mboss_scarlet/intro_set.py 의 GLYPHS 한 곳에만 있다(장면을 만드는 seq.py 도 그것을 읽는다).

카드 한 장 = text_display 하나에 글자 하나. 렌즈 가까이 놓는 억새 · 대나무 · 바위 · 벚가지는 그림에 이미 흐림이 들어 있어, 화면 효과가 없어도
초점 밖의 물건으로 보인다. 칸은 가로세로 모두 129px 이상이라 그림마다 글꼴의 한 쪽을 혼자 쓴다: 그래야 카드가 부른 차례대로(먼 것부터) 그려진다.
알파 0.1 아래는 게임이 그리지 않으므로 넓게 스러지는 그림은 그 언저리를 잘게 흩어 둔다. 마지막 줄 끝의 알파 1 점은 글자의 폭을 칸의 폭으로 맞춘다.
"""
import argparse
import io
import json
import math
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

sys.path.insert(0, str(Path(__file__).resolve().parent))
from mboss_scarlet import intro_set as IS  # noqa: E402

SS = 4                                      # 그리는 배율 (마지막에 줄인다)


def hx(s):
    return np.array([int(s[i:i + 2], 16) for i in (1, 3, 5)], float)


def lay(w, h):
    return Image.new('RGBA', (w * SS, h * SS), (0, 0, 0, 0))


def soften(a, s):
    """가우스 흐림 (s = 표준편차, 점). 가장자리 밖은 가장자리 값이 이어진다"""
    p = int(3 * s) + 1
    q = np.pad(a, p, mode='edge')
    fy, fx = np.fft.fftfreq(q.shape[0])[:, None], np.fft.rfftfreq(q.shape[1])[None]
    q = np.fft.irfft2(np.fft.rfft2(q) * np.exp(-2 * (math.pi * s) ** 2 * (fx * fx + fy * fy)), q.shape)
    return q[p:p + a.shape[0], p:p + a.shape[1]].astype('f4')


def down(im, w, h, blur=0.0):
    """흐리고 줄인다: 색은 알파를 곱해 섞는다(가장자리에 검은 테가 생기지 않게)"""
    a = np.asarray(im, 'f4') / 255
    p = np.concatenate([a[..., :3] * a[..., 3:], a[..., 3:]], -1)
    ch = [soften(p[..., k], blur * SS) if blur else p[..., k] for k in range(4)]
    p = np.stack([np.asarray(Image.fromarray(c).resize((w, h), Image.BOX)) for c in ch], -1)
    al = p[..., 3:]
    return np.concatenate([np.where(al > 1e-4, p[..., :3] / np.maximum(al, 1e-4), 0), al], -1).clip(0, 1)


def over(a, b):
    """그림 b 를 a 위에"""
    al = b[..., 3:] + a[..., 3:] * (1 - b[..., 3:])
    c = (b[..., :3] * b[..., 3:] + a[..., :3] * a[..., 3:] * (1 - b[..., 3:])) / np.maximum(al, 1e-4)
    return np.concatenate([c, al], -1)


def fbm(w, h, seed, k=4, sx=1.0, sy=1.0, oct_=4):
    r = np.random.default_rng(seed)
    o, a, s = np.zeros((h, w)), 1.0, 0.0
    for i in range(oct_):
        kx, ky = k * 2 ** i * sx, k * 2 ** i * sy
        g = r.random((int(ky) + 3, int(kx) + 3))
        y, x = np.mgrid[0:h, 0:w]
        x, y = x / w * kx, y / h * ky
        q, j = x.astype(int), y.astype(int)
        u, v = x - q, y - j
        u, v = u * u * (3 - 2 * u), v * v * (3 - 2 * v)
        o += a * ((g[j, q] * (1 - u) + g[j, q + 1] * u) * (1 - v) + (g[j + 1, q] * (1 - u) + g[j + 1, q + 1] * u) * v)
        s += a
        a *= .55
    return o / s


def fray(im, seed=3, lo=.03, hi=.22, k=.09):
    """알파 0.1 의 금이 눈에 띄지 않게 그 언저리를 흩는다"""
    n = np.random.default_rng(seed).random(im.shape[:2]) - .5
    a = im[..., 3]
    im[..., 3] = np.where((a > lo) & (a < hi), a + n * 2 * k * (1 - abs(a - .1) / .13).clip(0, 1), a).clip(0, 1)
    return im


# ---- 억새 -------------------------------------------------------------------------------------------------------------------
def plume(d, r, x0, y0, x1, y1, bend, length, tone, w=1.0, hair=70):
    """이삭 하나: (x0, y0) 밑동 → (x1, y1) 목, 그 위로 바람에 누운 이삭. tone = (줄기, 이삭 그늘, 이삭, 밝은 끝)"""
    n = 26
    pts = []
    for i in range(n + 1):
        u = i / n
        pts.append((x0 + (x1 - x0) * u + bend * u * u * .35, y0 + (y1 - y0) * u))
    d.line([(p[0], p[1]) for p in pts], fill=tone[0], width=max(1, round(2.0 * w * SS)), joint='curve')
    ax, ay = pts[-1]
    px, py = pts[-3]
    a = math.atan2(ay - py, ax - px)
    spine = []
    m = 18
    for i in range(m + 1):
        u = i / m
        b = a + math.copysign(1.05, bend) * u * u * .9
        ax, ay = ax + math.cos(b) * length / m, ay + math.sin(b) * length / m
        spine.append((ax, ay, b, u))
    for i in range(hair):
        u = r.random() ** .85
        sx, sy, b, uu = spine[min(m, int(u * m))]
        side = 1 if r.random() < .5 else -1
        ln = length * (.30 + .16 * r.random()) * (1 - .55 * uu) * (.7 + .3 * math.sin(math.pi * min(1, uu + .22)))
        sp = (.30 + .42 * r.random()) * side
        c = tone[1] if r.random() < .28 else (tone[3] if r.random() < .33 else tone[2])
        q = [(sx, sy)]
        for j in range(1, 6):
            v = j / 5
            bb = b + sp * (1 - .55 * v) + math.copysign(.30, bend) * v
            q.append((q[-1][0] + math.cos(bb) * ln / 5, q[-1][1] + math.sin(bb) * ln / 5))
        d.line(q, fill=c, width=max(1, round((.95 + .5 * r.random()) * w * SS)), joint='curve')


def blade(d, r, x0, y0, ln, a0, curl, c, w):
    """긴 잎 하나"""
    n = 22
    x, y, L, R = x0, y0, [], []
    for i in range(n + 1):
        u = i / n
        a = a0 + curl * u * u
        t = w * SS * (1 - u) ** .7 * .5 * min(1, .4 + u * 4)
        L.append((x + math.sin(a) * t, y - math.cos(a) * t))
        R.append((x - math.sin(a) * t, y + math.cos(a) * t))
        x, y = x + math.cos(a) * ln / n, y + math.sin(a) * ln / n
    d.polygon(L + R[::-1], fill=c)


NIGHT = ('#5a6c92', '#8d9cc4', '#c9d4ee', '#f3f7ff')           # 달빛 받은 이삭
BACK = ('#1b2a4c', '#5f78a8', '#b9cdf0', '#f6fbff')            # 역광: 밝은 끝, 어두운 줄기


def reed_near():
    """렌즈 바로 앞을 스치는 이삭 셋: 많이 흐리다"""
    w, h = 192, 256
    im, r = lay(w, h), np.random.default_rng(11)
    d = ImageDraw.Draw(im)
    for x0, x1, y1, bend, ln in ((58, 34, 128, 60, 104), (84, 74, 100, 66, 112), (108, 108, 150, 58, 92)):
        for k in range(3):
            blade(d, r, (x0 + r.uniform(-14, 14)) * SS, 256 * SS, r.uniform(120, 190) * SS, -math.pi / 2 + r.uniform(-.25, .25), r.uniform(-.5, .9), '#33456d', 6)
        plume(d, r, x0 * SS, 256 * SS, x1 * SS, y1 * SS, bend * SS, ln * SS, NIGHT, 1.7, 120)
    return down(im, w, h, 2.6)


def reed_mid():
    """억새 한 포기: 조금 흐리다"""
    w, h = 256, 224
    im, r = lay(w, h), np.random.default_rng(23)
    d = ImageDraw.Draw(im)
    for k in range(26):
        blade(d, r, r.uniform(84, 172) * SS, h * SS, r.uniform(80, 176) * SS, -math.pi / 2 + r.uniform(-.55, .5), r.uniform(-.7, 1.2), ('#25345a', '#3d5180', '#54699b')[k % 3], r.uniform(3, 6))
    for k in range(9):
        u = (k + .5) / 9
        x0 = 88 + 74 * u + r.uniform(-6, 6)
        x1 = x0 - 26 + (u - .5) * 96 + r.uniform(-8, 8)
        plume(d, r, x0 * SS, h * SS, x1 * SS, r.uniform(94, 142) * SS, r.uniform(34, 56) * SS, r.uniform(68, 86) * SS, NIGHT, 1.15, 90)
    return down(im, w, h, 1.1)


def reed_back():
    """역광의 억새 한 포기: 또렷하고 끝만 하얗게 빛난다"""
    w, h = 256, 192
    im, r = lay(w, h), np.random.default_rng(37)
    d = ImageDraw.Draw(im)
    for k in range(34):
        blade(d, r, r.uniform(58, 198) * SS, h * SS, r.uniform(60, 140) * SS, -math.pi / 2 + r.uniform(-.7, .6), r.uniform(-.8, 1.2), ('#0c1838', '#14224a', '#22366a')[k % 3], r.uniform(2.5, 5))
    for k in range(12):
        u = (k + .5) / 12
        x0 = 58 + 128 * u + r.uniform(-6, 6)
        x1 = x0 - 22 + (u - .5) * 66 + r.uniform(-8, 8)
        plume(d, r, x0 * SS, h * SS, x1 * SS, r.uniform(70, 126) * SS, r.uniform(24, 44) * SS, r.uniform(50, 68) * SS, BACK, .9, 70)
    return down(im, w, h, .35)


# ---- 대나무 -----------------------------------------------------------------------------------------------------------------
def bamboo_near():
    """초점 밖의 굵은 대 하나: 넓은 올리브색 면, 왼쪽 위에서 달빛, 오른쪽 끝에 푸른 되비침"""
    w, h = 136, 256
    y, x = np.mgrid[0:h, 0:w].astype(float)
    u = (x - w / 2) / 31
    e = 1 / (1 + np.exp((abs(u) - 1) * 11))
    lit = np.exp(-((u + .22) / .62) ** 2)
    back = np.exp(-((u - .86) / .20) ** 2)
    c = hx('#434a26') + (hx('#8d9650') - hx('#434a26')) * lit[..., None] + (hx('#5f7d86') - hx('#434a26')) * (back * .55)[..., None]
    for n in (30, 116, 206):                                    # 마디
        k = np.exp(-((y - n) / 3.6) ** 2)
        c = c * (1 - .42 * k[..., None]) + (hx('#c3c88c') * (lit * np.exp(-((y - n + 8) / 3.4) ** 2))[..., None]) * .22
    c = c * (.90 + .20 * fbm(w, h, 5, 2, .6, 3))[..., None]
    return np.concatenate([c.clip(0, 255) / 255, e[..., None]], -1)


def leaf_shape(d, x, y, ln, a, w, c, rib=None):
    n = 12
    L, R = [], []
    for i in range(n + 1):
        u = i / n
        t = w * math.sin(math.pi * u ** .75) * .5
        px, py = x + math.cos(a) * ln * u, y + math.sin(a) * ln * u + .10 * ln * u * u
        L.append((px + math.sin(a) * t, py - math.cos(a) * t))
        R.append((px - math.sin(a) * t, py + math.cos(a) * t))
    d.polygon(L + R[::-1], fill=c)
    if rib:
        d.line([((p[0] + q[0]) / 2, (p[1] + q[1]) / 2) for p, q in zip(L, R)], fill=rib, width=max(1, SS // 2))


def spray(d, r, x, y, side, ln, size, cols, lim):
    """대의 마디에서 옆으로 나온 가지 하나와 거기 드리운 잎들 (side: 1 = 오른쪽으로, -1 = 왼쪽으로; lim: 잎이 닿아도 되는 가로 · 세로 끝)"""
    a, n = r.uniform(-.42, .22), max(3, round(ln / 6))
    for i in range(n):
        a += r.uniform(.02, .13)
        xn, yn = x + side * math.cos(a) * ln / n, y + math.sin(a) * ln / n
        d.line([(x * SS, y * SS), (xn * SS, yn * SS)], fill='#14263a', width=max(1, round(1.1 * SS)))
        x, y = xn, yn
        for k in range(4 if i == n - 1 else 2 if i else 0):
            b = r.uniform(.25, 1.35) if k % 2 else a + r.uniform(-.35, .5)
            q = size * r.uniform(.65, 1.15)
            q = min(q, (lim[1] - x if side > 0 else x - lim[0]) / max(.15, math.cos(b)), (y - lim[2] if math.sin(b) < 0 else lim[3] - y) / max(.15, abs(math.sin(b)) + .1))
            if q > 5:
                leaf_shape(d, x * SS, y * SS, q * SS, b if side > 0 else math.pi - b, size * .235 * SS, cols[r.integers(0, len(cols))])


def bamboo_dark():
    """달 앞에 선 가는 대 셋과 잎: 어두운 올리브, 왼쪽 모서리와 잎에 달빛. 우듬지는 가늘어지며 휘고 잎에 덮인다(어느 높이로 놓아도 잘린 끝이 없다)"""
    w, h = 176, 256
    im, r = lay(w, h), np.random.default_rng(51)
    d = ImageDraw.Draw(im)
    for x0, x1, top, t, bend in ((40, 46, 30, 6.4, -13), (88, 85, 14, 8.0, 11), (134, 137, 44, 5.4, 12)):
        def at(k):
            return x0 + (x1 - x0) * k + bend * max(0.0, k - .55) ** 2 * 5, 256 - (256 - top) * k
        for i in range(12):
            (xa, ya), (xb, yb) = at(i / 12), at((i + 1) / 12)
            q = t * (1 - .82 * ((i + .5) / 12) ** 2.4)
            d.line([(xa * SS, ya * SS), (xb * SS, yb * SS)], fill='#172a2c', width=max(2, round(q * SS)))
            d.line([((xa - q * .33) * SS, ya * SS), ((xb - q * .33) * SS, yb * SS)], fill='#6c9a86', width=max(1, round(q * .2 * SS)))
            if i % 3 == 2:
                d.ellipse([(xb - q * .66) * SS, (yb - 1.9) * SS, (xb + q * .66) * SS, (yb + 1.9) * SS], fill='#0d1a20')
        for i in range(15):
            k = 1 - .62 * ((i + r.uniform(0, .8)) / 15) ** 1.15
            x, y = at(k)
            spray(d, r, x, max(y, 10), 1 if i % 2 else -1, r.uniform(13, 34) * (1.0 if k < .92 else .6), 16, ('#1a3a3a', '#2a5f47', '#458a50', '#86c265', '#cfee9e'), (3, w - 3, 5, h))
    return down(im, w, h, .55)


def leaves(flip=False):
    """옆의 대에서 뻗어 드리운 댓잎: 달빛에 비친 풀빛. 왼쪽(flip: 오른쪽)에서 들어오고 다른 변에는 닿지 않는다"""
    w, h = 256, 160
    im, r = lay(w, h), np.random.default_rng(68 if flip else 67)
    d = ImageDraw.Draw(im)
    cols = ('#1c3a4c', '#2a5f4a', '#458a52', '#7fbb66', '#c6e89a')
    for by, ba, bl in ((40, -.06, 226), (18, .12, 196), (58, .24, 186), (70, .52, 120)):
        x, y = 0.0, by
        for i in range(12):
            ba += r.uniform(-.02, .05)
            xn, yn = x + math.cos(ba) * bl / 12, y + math.sin(ba) * bl / 12
            d.line([(x * SS, y * SS), (xn * SS, yn * SS)], fill='#17294c', width=max(1, round((2.2 - .12 * i) * SS)))
            x, y = xn, yn
            spray(d, r, x, y, 1, r.uniform(10, 26), 19, cols, (4, w - 6, 5, h - 5))
    a = down(im, w, h, 1.1)
    return a[:, ::-1] if flip else a


# ---- 바위와 돌턱 --------------------------------------------------------------------------------------------------------------
def rock(seed, w, h, pts, blur, body=('#070c26', '#121d45'), rim='#6f86ad', moss=None, cut=0.0):
    """검은 바위: pts = 윤곽(0..1). 위 모서리에 가는 달빛. cut = 세로로 갈라진 틈과 결의 세기"""
    r = np.random.default_rng(seed)
    P = []
    for (x0, y0), (x1, y1) in zip(pts, pts[1:] + pts[:1]):
        n = max(2, int(math.hypot(x1 - x0, y1 - y0) * 26))
        for i in range(n):
            u = i / n
            k = .012 if 0 < i else 0
            P.append(((x0 + (x1 - x0) * u + r.uniform(-k, k)) * w * SS, (y0 + (y1 - y0) * u + r.uniform(-k, k)) * h * SS))
    m = Image.new('L', (w * SS, h * SS), 0)
    ImageDraw.Draw(m).polygon(P, fill=255)
    a = np.asarray(m, 'f4') / 255
    H, W = a.shape
    n1, n2 = fbm(W, H, seed + 1, 3, 1.4, 1.0), fbm(W, H, seed + 2, 9, 1.0, 1.4)
    y = np.mgrid[0:H, 0:W][0] / H
    t = (.62 * n1 + .38 * n2)
    facet = (np.floor(t * 9) / 9 - .25) * 1.5
    c = hx(body[0]) + (hx(body[1]) - hx(body[0])) * facet.clip(0, 1)[..., None]
    if cut:                                                     # 켜켜이 갈라진 결: 달빛을 받는 턱과 그 밑의 어두운 틈
        s3 = fbm(W, H, seed + 3, 5, 1.6, .55)
        lay3 = (y * 9 + s3 * 5.5) % 1
        lip = np.exp(-((lay3 - .17) / .07) ** 2) * (n2 * 1.9 - .55).clip(0, 1)
        c = c * (1 - cut * .75 * np.exp(-(lay3 / .10) ** 2))[..., None] + hx(rim) * .55 * cut * lip[..., None]
    if moss:
        g = ((n2 - .44) * 6).clip(0, 1) * (1.15 - y * .9).clip(0, 1)
        c = c * (1 - g[..., None]) + (hx(moss[0]) + (hx(moss[1]) - hx(moss[0])) * (n1 * 1.6 - .4).clip(0, 1)[..., None]) * g[..., None]
    k = 5 * SS                                                  # 윗모서리: 자기 위가 비어 있는 곳
    up = np.repeat(a[:1], H, 0)                                 # (그림의 윗변에 닿은 바위는 그 위로 이어지는 바위다)
    up[k:] = a[:-k]
    e = (a * (1 - up))
    e = soften(e, 1.1 * SS)
    c = c + (hx(rim) - c) * (e * (.45 + .7 * n2)).clip(0, 1)[..., None]
    im = Image.fromarray(np.concatenate([c.clip(0, 255), a[..., None] * 255], -1).astype('uint8'), 'RGBA')
    return down(im, w, h, blur)


def rock_l():
    return rock(71, 224, 256, [(-.05, 1.1), (-.05, -.05), (.60, -.05), (.58, .08), (.66, .16), (.63, .29), (.72, .38), (.70, .50), (.64, .58), (.76, .66), (.80, .78), (.92, .85), (1.0, 1.1)], .6,
                body=('#0a1028', '#26365e'), rim='#a9c0e2', cut=.8)


def rock_r():
    return rock(83, 224, 256, [(1.05, 1.1), (1.05, -.05), (.36, -.05), (.40, .06), (.31, .15), (.35, .27), (.27, .35), (.31, .47), (.24, .55), (.13, .60), (.16, .71), (.05, .82), (.0, 1.1)], .6,
                body=('#0a1028', '#26365e'), rim='#a9c0e2', cut=.8)


def rock_moss():
    """꽃잎을 따라가는 컷에서 렌즈 앞을 지나는 이끼 낀 바위"""
    return rock(97, 256, 256, [(.02, 1.1), (.05, .78), (.02, .62), (.13, .50), (.12, .37), (.25, .25), (.31, .11), (.46, .13), (.57, .05), (.70, .12), (.74, .27), (.88, .34),
                               (.93, .50), (.90, .66), (.98, .80), (.97, 1.1)], 1.8, body=('#0b131d', '#33454f'), rim='#c3d6e2', moss=('#25342c', '#66794e'))


def ledge():
    """발치의 돌턱: 위 모서리만 달빛"""
    im = rock(103, 256, 136, [(-.05, 1.2), (-.05, .24), (.10, .20), (.22, .13), (.40, .15), (.52, .10), (.70, .13), (.83, .19), (.94, .17), (1.05, .25), (1.05, 1.2)], .8,
              body=('#060b1c', '#101a38'), rim='#8fa0bb')
    return im


def slab():
    """길 양쪽의 큰 비석: 검은 돌, 옆모서리에 달빛, 앞면에 분홍으로 빛나는 짧은 금과 마름모 (글자가 아니다)"""
    w, h = 136, 256
    im = rock(331, w, h, [(.03, 1.05), (.07, .72), (.12, .38), (.17, .07), (.30, .02), (.52, .0), (.73, .03), (.82, .09), (.88, .42), (.93, .75), (.97, 1.05)], .7,
              body=('#080d1e', '#1a2442'), rim='#6f8abb')
    m = lay(w, h)
    d = ImageDraw.Draw(m)

    def bar(x, y, dx, dy, t=2.6):
        d.line([((x - dx) * SS, (y - dy) * SS), ((x + dx) * SS, (y + dy) * SS)], fill='#ff86c8', width=round(t * SS))

    def gem(x, y, s):
        d.polygon([(x * SS, (y - s * 1.5) * SS), ((x + s) * SS, y * SS), (x * SS, (y + s * 1.5) * SS), ((x - s) * SS, y * SS)], fill='#ffb2dc')
    r = np.random.default_rng(337)
    for i in range(8):
        y, x = 34 + i * 25, 67 + r.uniform(-3, 3)
        gem(x, y, 3.4 + r.uniform(0, 1.6))
        bar(x - 11 - r.uniform(0, 4), y + r.uniform(-4, 4), 2.0, 5.0)
        if i % 3 != 1:
            bar(x + 12 + r.uniform(0, 4), y + r.uniform(-5, 5), 2.4, -5.5)
    a = down(m, w, h, .6)
    g = down(m, w, h, 4.0)
    g[..., :3], g[..., 3] = hx('#ff4fa6') / 255, (g[..., 3] * 1.5).clip(0, .75) * im[..., 3]
    a[..., 3] *= im[..., 3]
    return over(over(im, g), a)


def lantern():
    """돌등: 처마가 들린 지붕, 불이 켜진 화창, 기둥. 화창 둘레로 주황빛이 번진다"""
    w, h = 144, 208
    im = lay(w, h)
    d = ImageDraw.Draw(im)
    P = lambda q: [(x * SS, y * SS) for x, y in q]      # noqa: E731
    stone, lit, edge = '#2b2128', '#5c3a30', '#b87a4c'
    d.polygon(P([(48, 208), (96, 208), (90, 192), (54, 192)]), fill=stone)                                          # 받침
    d.polygon(P([(61, 194), (83, 194), (81, 128), (63, 128)]), fill=lit)                                            # 기둥
    d.polygon(P([(61, 194), (68, 194), (69, 128), (63, 128)]), fill=stone)
    d.polygon(P([(42, 129), (102, 129), (95, 116), (49, 116)]), fill=lit)                                           # 받침돌
    d.rectangle([49 * SS, 78 * SS, 95 * SS, 117 * SS], fill='#1d1418')                                              # 화창
    for x0, x1 in ((53, 63), (66, 78), (81, 91)):
        d.rectangle([x0 * SS, 82 * SS, x1 * SS, 113 * SS], fill='#ffb256')
        d.rectangle([(x0 + 2) * SS, 90 * SS, (x1 - 2) * SS, 110 * SS], fill='#ffe6ae')
    d.polygon(P([(24, 80), (34, 70), (52, 58), (62, 44), (82, 44), (92, 58), (110, 70), (120, 80), (104, 78), (40, 78)]), fill=stone)      # 지붕
    d.line(P([(24, 80), (34, 70), (52, 58), (62, 44), (82, 44), (92, 58), (110, 70), (120, 80)]), fill='#8c96b8', width=round(1.8 * SS))
    d.line(P([(28, 79), (40, 77), (104, 77), (116, 79)]), fill=edge, width=round(2.2 * SS))
    d.polygon(P([(66, 45), (78, 45), (76, 32), (72, 26), (68, 32)]), fill=stone)
    a = down(im, w, h, .8)
    y, x = np.mgrid[0:h, 0:w].astype(float)
    q = np.hypot((x - 72) / 70, (y - 98) / 84)
    halo = np.concatenate([np.broadcast_to(hx('#ff9a48') / 255, (h, w, 3)), (np.clip(1 - q, 0, 1) ** 1.8 * .62)[..., None]], -1)
    near = np.concatenate([np.broadcast_to(hx('#ffc27a') / 255, (h, w, 3)), (np.clip(1 - q / .62, 0, 1) ** 1.5 * .42)[..., None]], -1)
    return fray(over(over(halo, a), near), 13)


def brim():
    """렌즈 바로 앞의 모자챙 앞쪽 띠: 어두운 짚 결, 아래 모서리의 검은 테와 그 위의 가는 달빛 줄"""
    w, h = 256, 136
    im, r = lay(w, h), np.random.default_rng(307)
    d = ImageDraw.Draw(im)
    low = lambda x: h * (.80 + .07 * ((x / w - .5) * 2) ** 2)      # noqa: E731  아래 모서리: 가운데가 조금 높다
    xs = np.linspace(-6, w + 6, 60)
    d.polygon([(-6 * SS, -6 * SS), ((w + 6) * SS, -6 * SS), *[(x * SS, low(x) * SS) for x in xs[::-1]]], fill='#1c2a3a')
    for i in range(34):
        x = i / 33 * (w + 30) - 15
        d.line([((x - w / 2) * .82 * SS + w / 2 * SS, -4 * SS), (x * SS, (low(x) - 9) * SS)], fill=str(r.choice(['#26384b', '#15202d', '#2f445a'])), width=round(r.uniform(1.5, 4) * SS))
    d.line([(x * SS, (low(x) - 12) * SS) for x in xs], fill='#6d8aa6', width=round(1.6 * SS))
    d.line([(x * SS, (low(x) - 5) * SS) for x in xs], fill='#04060c', width=12 * SS)
    return down(im, w, h, 1.6)


# ---- 벚가지, 빛망울, 꽃잎, 잎 --------------------------------------------------------------------------------------------------
PINK = ('#8d5c93', '#c276aa', '#e79ccf', '#f5b1e1', '#ffd3f2')


def cherry():
    """벚가지 하나: 오른쪽에서 뻗는다. 잔꽃이 잔가지마다 송이로 달리고 그 사이로 하늘과 가지가 보인다"""
    w, h = 256, 224
    im, r = lay(w, h), np.random.default_rng(77)
    d = ImageDraw.Draw(im)
    tips = []

    def grow(x, y, a, ln, t, g):
        n = 10
        for i in range(n):
            a += r.uniform(-.17, .17)
            xn, yn = x + math.cos(a) * ln / n, y + math.sin(a) * ln / n
            d.line([(x * SS, y * SS), (xn * SS, yn * SS)], fill='#17142c', width=max(2, round(t * (1 - .07 * i) * SS)))
            x, y = xn, yn
            if g and i in (1, 3, 5, 7, 8):
                grow(x, y, a + r.choice((-1, 1)) * r.uniform(.5, 1.05), ln * r.uniform(.28, .46), t * .5, g - 1)
            if g < 2 and i % 3 == 2:
                tips.append((x, y))
    grow(262, 70, 3.02, 214, 7, 2)
    grow(262, 150, 2.86, 128, 5, 2)
    spots = []
    for x, y in tips:
        k = r.integers(3, 9)
        spots += [(x + r.normal(0, 5.5), y + r.normal(0, 4.5)) for _ in range(k)]
    bloom(d, r, [(x, y) for x, y in spots if 9 < x < w - 9 and 8 < y < h - 8], .60,       # (그림의 가장자리에서 잘린 꽃이 없게)
          (('#4d3a78', '#5f4789', '#73549b'), ('#a583c6', '#bb97d4', '#cda9df'), ('#e4d3f7', '#f3e8ff', '#ffffff')))
    return down(im, w, h, .45)


def bloom(d, r, spots, z=1.0, tones=(('#7d4f97', '#9a5fae', '#a869b4'), ('#c987c6', '#d79acb', '#e3a9d6'), ('#f0c4e6', '#f8dcf1', '#fdeffa'))):
    """꽃송이: 어두운 속 → 꽃잎 다섯 장 → 달빛을 받는 왼쪽 위의 밝은 꽃, 뒤로 갈수록 나중에 그린다. z = 꽃의 크기"""
    mx, my = np.mean(spots, 0)
    for x, y in spots:
        s = r.uniform(4, 8) * z
        d.ellipse([(x - s) * SS, (y - s * .8 + 2) * SS, (x + s) * SS, (y + s * .8 + 2) * SS], fill=(62, 38, 92, 235))
    for layer, (n, cols) in enumerate(zip((1, 1, .62), tones)):
        for x, y in spots:
            if r.random() > n:
                continue
            lit = (mx - x) * .004 + (my - y) * .004 + .3 * math.sin(x * .13 + y * .07)
            if layer == 2 and r.random() > .5 + lit:
                continue
            x, y, s = x + (r.normal(0, 4.5) - 1.4 * layer) * z, y + (r.normal(0, 4) - 1.6 * layer) * z, r.uniform(2.6, 4.6) * z
            c, a0 = cols[r.integers(len(cols))], r.uniform(0, 1.25)
            for j in range(5):
                a = a0 + j * 1.2566
                px, py, q = x + math.cos(a) * s * .62, y + math.sin(a) * s * .52, s * .52
                d.ellipse([(px - q) * SS, (py - q * .9) * SS, (px + q) * SS, (py + q * .9) * SS], fill=c)
            d.ellipse([(x - s * .2) * SS, (y - s * .2) * SS, (x + s * .2) * SS, (y + s * .2) * SS], fill='#b0528f' if layer else '#5d2f70')
def cherry_tree():
    """길가에 선 벚나무 한 그루: 달빛을 받는 꽃구름 여러 덩이, 그 사이로 비치는 가지"""
    w, h = 256, 256
    im, r = lay(w, h), np.random.default_rng(137)
    d = ImageDraw.Draw(im)
    knots = [(44, 104), (74, 66), (112, 42), (152, 36), (192, 58), (216, 96), (186, 120), (136, 92), (92, 118), (158, 76), (62, 136), (206, 138)]
    for x, y in ((132, 176), (118, 150)):
        d.line([(122 * SS, 256 * SS), (126 * SS, 214 * SS), (x * SS, y * SS)], fill='#17142a', width=round(11 * SS))
    for x, y in knots:
        q = [(126, 206), (128 + (x - 128) * .22, 168), (128 + (x - 128) * .62, y + (168 - y) * .42), (x, y)]
        for i in range(3):
            d.line([(q[i][0] * SS, q[i][1] * SS), (q[i + 1][0] * SS, q[i + 1][1] * SS)], fill='#1a1830', width=max(2, round((8 - 2.4 * i) * SS)))
    spots = [(x + r.normal(0, 15), y + r.normal(0, 10.5)) for x, y in knots for _ in range(44)]
    bloom(d, r, [(x, y) for x, y in spots if 14 < x < w - 14 and 14 < y < 176])
    return down(im, w, h, .7)


def bokeh(seed, cols, n, w=256, h=176):
    """둥근 빛망울들"""
    r = np.random.default_rng(seed)
    y, x = np.mgrid[0:h, 0:w].astype(float)
    o = np.zeros((h, w, 4))
    for i in range(n):
        s = r.uniform(7, 19)
        cx, cy = r.uniform(s + 12, w - s - 12), r.uniform(s + 12, h - s - 12)
        q = np.hypot(x - cx, y - cy)
        a = (1 / (1 + np.exp((q - s) * .40))) * (.50 + .10 * (q / s).clip(0, 1) ** 3) * r.uniform(.55, 1.2)
        c = hx(cols[r.integers(0, len(cols))]) / 255
        o = over(o, np.concatenate([np.ones((h, w, 3)) * c, a[..., None]], -1))
    return o


def petal(back=False):
    """분홍 꽃잎 하나: 활처럼 휜 면이고 한쪽 가장자리가 말려 짙은 뒷면이 보인다 (밑동이 아래, 끝이 살짝 갈라짐)"""
    n = 144
    N = n * 3
    y, x = np.mgrid[0:N, 0:N].astype(float) / N
    v = (1 - y - .06) / .88                                     # 0 밑동 .. 1 끝
    sg = -1 if back else 1
    q = np.clip(v, 0, 1)
    cx = .5 + sg * (.085 * np.sin(q * math.pi) - .045)           # 활처럼 휜 줄기
    half = .285 * q ** .60 * np.sqrt(np.clip(1.02 - q ** 4.2, 0, 1)) * (1 + .10 * np.sin(q * 8.2 + 1)) + .010
    u = (x - cx) / half * sg
    top = .985 - .045 * np.exp(-abs(x - cx - .02 * sg) / .022)  # 끝의 갈라진 자리
    a = 1 / (1 + np.exp((abs(u) - 1) * half * N * .30))
    a = a * (1 / (1 + np.exp(-(v - .004) * N * .25))) * (1 / (1 + np.exp((v - top) * N * .25)))
    fold = .46 + .20 * np.sin(q * 5.2 + .6)                      # 말린 자리: 여기부터 뒷면
    under = 1 / (1 + np.exp((-(u - fold) * 16).clip(-60, 60)))
    lit = np.clip(.70 - .34 * u - .30 * np.exp(-((u - fold + .16) / .16) ** 2) + .22 * q, 0, 1)[..., None]
    c0, c1, c2 = hx('#f0709c'), hx('#ff9dbb'), hx('#ffdfe9')
    c = np.where(lit < .55, c0 + (c1 - c0) * (lit / .55), c1 + (c2 - c1) * ((lit - .55) / .45))
    rear = hx('#e25488') + (hx('#ff93b4') - hx('#e25488')) * np.clip((u - fold) / (1.02 - fold), 0, 1)[..., None]
    c = c * (1 - under[..., None]) + rear * under[..., None]
    vein = .06 * np.cos(u * 15 + np.sin(q * 6) * .6) * np.clip(1.1 - q, 0, 1)
    c = c * (1 + vein[..., None])
    base = np.clip(1 - q / .26, 0, 1)[..., None]
    c = c * (1 - .55 * base) + hx('#d63c78') * .55 * base
    im = Image.fromarray(np.concatenate([c.clip(0, 255), a[..., None] * 255], -1).astype('uint8'), 'RGBA')
    p = np.asarray(im, 'f4') / 255
    q = np.concatenate([p[..., :3] * p[..., 3:], p[..., 3:]], -1)
    q = np.stack([np.asarray(Image.fromarray(q[..., k]).resize((n, n), Image.BOX)) for k in range(4)], -1)
    return np.concatenate([q[..., :3] / np.maximum(q[..., 3:], 1e-4), q[..., 3:]], -1).clip(0, 1)


def bit_leaf():
    """렌즈 앞을 스치는 검은 댓잎 두 장"""
    w, h = 136, 136
    im = lay(w, h)
    d = ImageDraw.Draw(im)
    leaf_shape(d, 14 * SS, 92 * SS, 98 * SS, -.42, 25 * SS, '#0b1533', '#31517f')
    leaf_shape(d, 44 * SS, 112 * SS, 60 * SS, -.05, 15 * SS, '#0f1d42', '#31517f')
    return down(im, w, h, 1.6)


def bit_dirt():
    """착지에 튀는 흙덩이와 부스러기"""
    w, h = 136, 136
    im, r = lay(w, h), np.random.default_rng(151)
    d = ImageDraw.Draw(im)
    for k in range(15):
        x, y, s = r.uniform(18, 118), r.uniform(18, 118), r.uniform(2.5, 10) * (1.5 if k < 3 else 1)
        P = [((x + math.cos(a) * s * r.uniform(.6, 1.1)) * SS, (y + math.sin(a) * s * r.uniform(.6, 1.1)) * SS) for a in np.linspace(0, 6.28, 9)[:-1]]
        d.polygon(P, fill=('#0a1228', '#121d38', '#243250', '#3b4a63')[r.integers(0, 4)])
    return down(im, w, h, 1.0)


# ---- 빛과 안개 --------------------------------------------------------------------------------------------------------------
def fog():
    """옅은 빛 안개 한 덩이 (가운데가 짙다)"""
    w, h = 256, 176
    y, x = np.mgrid[0:h, 0:w].astype(float)
    u, v = (x + .5) / w * 2 - 1, (y + .5) / h * 2 - 1
    n = fbm(w, h, 173, 3, 1.3, 1.0)
    q = np.hypot(u, v)
    a = np.clip(1 - q, 0, 1) ** 1.15 * (.55 + .9 * n)
    t = np.clip(1.15 - q * 1.15 + (n - .5) * .7, 0, 1)[..., None]
    c = hx('#2c4f8c') + (hx('#8dbbe8') - hx('#2c4f8c')) * t
    return fray(np.concatenate([c / 255, (a * .95).clip(0, .92)[..., None]], -1), 5)


def rays():
    """한가운데 위에서 갈라져 내리는 빛살과 그 사이의 그늘"""
    n = 256
    y, x = np.mgrid[0:n, 0:n].astype(float)
    u, v = (x + .5) / n * 2 - 1, (y + .5) / n * 2 - 1
    q, a = np.hypot(u, v), np.arctan2(v, u)
    r = np.random.default_rng(191)
    L, D = np.zeros((n, n)), np.zeros((n, n))
    for i in range(8):
        a0, wd = -math.pi + (i + r.uniform(.15, .85)) * math.pi / 4, r.uniform(.085, .20)
        d = abs((a - a0 + math.pi) % (2 * math.pi) - math.pi)
        L += np.exp(-(d / wd) ** 2) * r.uniform(.65, 1.0)
        d2 = abs((a - a0 - .39 + math.pi) % (2 * math.pi) - math.pi)
        D += np.exp(-(d2 / .13) ** 2) * .8
    f = np.clip((q - .05) / .16, 0, 1) * np.clip((1 - q) / .62, 0, 1)
    al, ad = L.clip(0, 1) * .56 * f, D.clip(0, 1) * .46 * f * (1 - L.clip(0, 1))
    core = np.exp(-(q / .17) ** 2) * .60
    al = np.maximum(al, core)
    tot = (al + ad).clip(1e-4, 1)
    c = (hx('#b9d8ff') * al[..., None] + hx('#16305f') * ad[..., None]) / tot[..., None]
    return fray(np.concatenate([c / 255, tot[..., None]], -1), 7)


def glow():
    """둥근 빛: 속은 희고 가장자리는 푸르다"""
    n = 160
    y, x = np.mgrid[0:n, 0:n].astype(float)
    q = np.hypot((x + .5) / n * 2 - 1, (y + .5) / n * 2 - 1)
    a = np.clip(1 - q, 0, 1) ** 2.1
    t = np.clip(1 - q / .55, 0, 1)[..., None] ** 1.3
    c = hx('#6f9fe0') + (hx('#f4faff') - hx('#6f9fe0')) * t
    return fray(np.concatenate([c / 255, a[..., None]], -1), 9)


def flare():
    """칼을 타고 흐르는 빛: 가로로 긴 별"""
    w, h = 256, 136
    y, x = np.mgrid[0:h, 0:w].astype(float)
    u, v = (x + .5) / w * 2 - 1, ((y + .5) / h * 2 - 1) * h / w
    a = np.exp(-abs(u) * 3.4) * np.exp(-(v / (.012 + .05 * np.exp(-abs(u) * 7))) ** 2)
    a = np.maximum(a, np.exp(-abs(v) * 8) * np.exp(-(u / .016) ** 2) * .9)
    a = np.maximum(a, np.exp(-((u / .15) ** 2 + (v / .15) ** 2)) * 1.0) * np.clip((1 - abs(u)) * 6, 0, 1) * np.clip((1 - abs(v) * w / h) * 5, 0, 1)
    c = hx('#a9ceff') + (hx('#ffffff') - hx('#a9ceff')) * np.clip(a * 1.5, 0, 1)[..., None]
    return fray(np.concatenate([c / 255, a.clip(0, 1)[..., None]], -1), 11)


PAINT = {'reed_near': reed_near, 'reed_mid': reed_mid, 'reed_back': reed_back, 'bamboo_near': bamboo_near, 'bamboo_dark': bamboo_dark, 'leaves': leaves,
         'rock_l': rock_l, 'rock_r': rock_r, 'rock_moss': rock_moss, 'ledge': ledge, 'cherry': cherry,
         'bokeh_pink': lambda: bokeh(211, ('#ff74d2', '#ff9de0', '#d455b4', '#9a90f4'), 13), 'bokeh_green': lambda: bokeh(223, ('#5fd6a0', '#8cf0cc', '#48b2a4', '#78a6f2'), 12),
         'petal': petal, 'petal_back': lambda: petal(True), 'leaf': bit_leaf, 'dirt': bit_dirt, 'fog': fog, 'rays': rays, 'glow': glow, 'flare': flare, 'brim': brim, 'slab': slab, 'lantern': lantern,
         'leaves_r': lambda: leaves(True), 'cherry_tree': cherry_tree}


def png(a):
    """RGBA 그림의 PNG. 보이지 않는 점은 검게(파일이 작고 늘 같다), 마지막 칸은 알파 1"""
    q = (a * 255 + .5).astype('uint8')
    q[q[..., 3] == 0] = 0
    if q[:, -1, 3].max() == 0:
        q[-1, -1] = (0, 0, 0, 1)
    b = io.BytesIO()
    Image.fromarray(q, 'RGBA').save(b, 'PNG', optimize=True)
    return b.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--datapack', type=Path)
    ap.add_argument('--resourcepack', type=Path, required=True)
    a = ap.parse_args()
    out = a.resourcepack / 'assets/rlk/textures/font/intro'
    out.mkdir(parents=True, exist_ok=True)
    assert set(PAINT) == set(IS.GLYPHS), set(PAINT) ^ set(IS.GLYPHS)
    prov, px = [], 0
    for name, g in IS.GLYPHS.items():
        im = PAINT[name]()
        h, w = im.shape[:2]
        assert (w, h) == g.px and 128 < w <= 256 and 128 < h <= 256, (name, w, h, g.px)
        p, data = out / f'{name}.png', png(im)
        if not p.is_file() or p.read_bytes() != data:
            p.write_bytes(data)
        prov.append({'type': 'bitmap', 'file': f'rlk:font/intro/{name}.png', 'ascent': IS.ASCENT[g.anchor], 'height': IS.UNIT, 'chars': [chr(g.cp)]})
        px += w * h
    for p in out.glob('*.png'):
        if p.stem not in IS.GLYPHS:
            p.unlink()
    f = a.resourcepack / 'assets/rlk/font/intro.json'
    f.parent.mkdir(parents=True, exist_ok=True)
    f.write_text(json.dumps({'providers': prov}, indent=1) + '\n', encoding='utf-8')
    # 하늘 꼭대기의 바닐라 그믐달(네모난 자국)을 지운다: 전장의 하늘은 늘 그믐이고, 보이는 달은 전장의 글리프 카드다. 도약 장면의 렌즈가 하늘을 올려다본다
    m = a.resourcepack / 'assets/minecraft/textures/environment/celestial/moon/new_moon.png'
    m.parent.mkdir(parents=True, exist_ok=True)
    Image.new('RGBA', (32, 32)).save(m, 'PNG', optimize=True)
    print(f'등장 장면의 카드: 그림 {len(prov)}장 ({px / 1e6:.2f} M px) → {out}')


if __name__ == '__main__':
    sys.dont_write_bytecode = True
    main()
