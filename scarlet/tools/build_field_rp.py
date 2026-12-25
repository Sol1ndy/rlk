#!/usr/bin/env python3
"""build_field_rp.py: 새 전장(은빛 억새밭 · 붉은 억새밭)의 그림과 모델을 리소스팩에 쓴다.

    python3 tools/build_field_rp.py --resourcepack <리소스팩> [--datapack <팩 루트>]

numpy 와 Pillow 가 있어야 한다. 그림은 모두 여기서 그린다. 난수의 씨앗이 정해져 있어 같은 입력이면 같은 파일이 나온다.

  blockstates/pink_petals.json    억새 = 바닐라의 분홍 꽃잎 블록(칸을 차지하지 않고 부딪히지 않는 풀). facing 이 겉모습, flower_amount 가 키:
                                    north · west = 은빛(두 벌: north 는 싸움 중에 베이고 눌린 것, west 는 처음부터 짧은 것), south · east = 붉은빛
                                    1 다 자란 것 · 2 허리께(싸움터) · 3 눕힌 것 · 4 그루터기. 한 상태에 모양이 넷 있고 자리마다 골라진다
  blockstates/waxed_*_copper_grate.json  oxidized(은빛) · weathered(붉은빛) = 부딪히는 억새: 방벽 고리의 맨 아랫단. 이 맵에 구리 격자는 없다
  blockstates/cherry_leaves.json  distance=6 은 스스로 옅게 빛나는 연보라 벚꽃(은빛 밤), 7 은 진홍(붉은 밤). 1 ~ 5 는 바닐라 그대로다(이야기 길의 벚나무)
  blockstates/bamboo.json         age=0,stage=1 은 가늘고 검은 장대, 그 leaves=small · large 는 달빛을 받은 청록 잎. 나머지는 바닐라 그대로다
  blockstates/podzol.json         snowy=true 는 싸움터의 밤 흙(검은 흙에 누운 줄기), false 는 바닐라 그대로다. 진흙은 발이 2칸 빠져 바닥으로 쓰지 않는다
  models/block/reed/* · textures/block/*   위의 것들이 쓰는 모델과 그림
  font/field.json · textures/font/field/*  하늘의 카드(tools/field_cards.py 의 GLYPHS): 달 · 달무리 · 비석의 무늬 · 안개 · 구름 · 폐허 · 등불 빛
  shaders/core/terrain.vsh        바닐라의 지형 셰이더에 억새의 바람을 더한 것. 억새 모델은 정점의 높이에 표식을 지닌다: 모델 한 칸(1/16블록)의 소수부가
                                    0.2032 면 이삭 끝(바람에 흔들린다), 0.1016 이면 이삭의 뿌리, 0.1116 이면 긴 잎의 위(둘은 흔들리지 않는다). 셋 다 눈앞에서는 땅으로 가라앉아 화면을 막지 않는다
  shaders/core/particle.fsh       바닐라의 입자 셰이더에, 렌즈 바로 앞을 지나는 입자가 점점이 사라지는 것을 더한 것(꽃잎 한 장이 화면의 5분의 1을 덮는 분홍 조각으로 보였다)
  shaders/include/oit.glsl        바닐라의 파일에 모드 소듐을 위한 함수를 더한 것. 소듐이 없으면 바닐라와 같다
  pack.mcmeta 의 sodium 칸        소듐이 켤 때마다 띄우는 비호환 알림을 없앤다

모드 소듐(Sodium)은 블록을 제 셰이더로 그려서 core/terrain.vsh 를 읽지 않는다. 소듐의 셰이더를 고쳐 넣으면 소듐이 판을 올릴 때 지형이 깨지므로, 소듐의 이름을 하나도 쓰지 않고 셋으로 같은 그림을 낸다.
  바람          이삭의 그림이 스스로 휜다(textures/block/reed_wind_*, 열세 장). 바닐라에서는 terrain.vsh 가 같은 그림의 위쪽에 있는 멈춘 이삭으로 되돌리고 정점을 흔든다
  눈앞의 억새   소듐의 프래그먼트 셰이더도 읽는 바닐라의 include/oit.glsl 에서 textureGrad · textureLod 를 감싼다. 억새의 텍셀은 색에 표식(MARK)이 있어 알아보고, 1.3칸 안에서 잎과 어두운 털부터 성겨져 0.7칸에서 다 사라진다
  연못          같은 자리에서 물의 그림(회색에 알파 180)을 어둡게 한다. 셰이더가 자리를 모르므로 전장 밖의 물도 그렇다(이 맵의 물은 연못뿐이다)
소듐이 그 파일을 더 읽지 않게 되면 눈앞의 억새가 남고 연못이 밝아질 뿐이다. 26.3 용 소듐 0.9.2 ~ 0.9.4 의 열두 판에서 컴파일해 보았다.

글자 셰이더(core/text)에서 하늘의 카드를 안개와 밤의 어둠에서 빼는 부분은 tools/build_player_hud.py 에 있다.
"""
import argparse
import io
import json
import math
import re
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.dont_write_bytecode = True
import field_cards as F  # noqa: E402


def hx(h):
    return np.array([int(h[i:i + 2], 16) for i in (1, 3, 5)], float)


def ramp(stops, v):
    """색 띠: stops = [(0..1, '#rrggbb')], v 배열 → (..., 3)"""
    v = np.clip(v, 0, 1)
    ks = [s[0] for s in stops]
    cs = np.array([hx(s[1]) for s in stops])
    return np.stack([np.interp(v, ks, cs[:, k]) for k in range(3)], -1)


def picture(rgb, a):
    """(h, w, 3) 의 색과 (h, w) 의 불투명도(0..255) → RGBA 그림"""
    rgb = np.broadcast_to(np.asarray(rgb, float), a.shape + (3,))
    return Image.fromarray(np.concatenate([np.clip(rgb, 0, 255), np.clip(a, 0, 255)[..., None]], -1).round().astype(np.uint8), 'RGBA')


def fbm(h, w, seed, sx=1.0, sy=1.0, octs=(4, 8, 16, 32, 64), fall=.55):
    """0..1 의 부드러운 잡음(h × w). sx · sy = 가로 · 세로로 얼마나 잘게"""
    r = np.random.default_rng(seed)
    o = np.zeros((h, w))
    a, s = 1.0, 0.0
    for k in octs:
        kx, ky = k * sx, k * sy
        g = r.random((int(ky) + 3, int(kx) + 3))
        y, x = np.mgrid[0:h, 0:w]
        x, y = x / w * kx, y / h * ky
        i, j = x.astype(int), y.astype(int)
        u, v = x - i, y - j
        u, v = u * u * (3 - 2 * u), v * v * (3 - 2 * v)
        o += a * ((g[j, i] * (1 - u) + g[j, i + 1] * u) * (1 - v) + (g[j + 1, i] * (1 - u) + g[j + 1, i + 1] * u) * v)
        s += a
        a *= fall
    return o / s


def step(e0, e1, v):
    t = np.clip((v - e0) / (e1 - e0), 0, 1)
    return t * t * (3 - 2 * t)


# ------------------------------------------------------------------ 억새: 그림 한 장(64 px)과 모양 넷씩
SILVER = [(0, '#2e3a4e'), (.35, '#6f7888'), (.6, '#b0b5be'), (.85, '#e2e4e8'), (1, '#ffffff')]
RED = [(0, '#38100f'), (.35, '#781f1c'), (.6, '#b5362f'), (.85, '#e44f42'), (1, '#ff7460')]
LEAF = [(0, '#31322a'), (.5, '#6a6548'), (1, '#9c946c')]
LEAF_RED = [(0, '#3c1612'), (.5, '#6b352b'), (1, '#a05a45')]
D = 4                            # 모델 한 칸에 그림 몇 px
ROOT, TIP, BLADE = 0.1016, 0.2032, 0.1116       # 정점 높이의 표식(terrain.vsh): 이삭의 뿌리 · 이삭의 끝 · 긴 잎의 위
NEAR = 0.0005                    # 표식으로 읽는 폭. 억새의 귀퉁이는 0.0001 안에 있고, 바닐라 블록의 꼭짓점과 흐르는 물의 귀퉁이는 모두 이 폭 밖에 있다
# 고인 물의 윗면은 n/9 - 0.001블록이다(근원은 8). 표식에 걸리면 셰이더가 물을 이삭으로 알고 아틀라스의 다른 그림을 읽는다
assert all(abs((n / 9 - .001) * 16 % 1 - m) > 3 * NEAR for n in range(1, 9) for m in (ROOT, TIP, BLADE)), '물의 윗면이 억새의 표식에 걸린다'
POND = (0.80, 0.46, 0.30)        # 연못의 밤빛: 물의 색에 곱한다(terrain.vsh 와 oit.glsl 이 함께 쓴다)
MARK = (101, 256, 179, 271, 110)  # 억새의 텍셀이 색에 지니는 표식(oit.glsl): (101 R + 256 G + 179 B) % 271 == 110. 비치는 곳이 있는 다른 블록 그림에는 이런 색이 없다
SHAPES = 4
BENT, BENT_H, LOOP = 56, 96, 76  # 흔들리는 이삭의 그림(reed_wind_*): 휘는 줄이 멈춘 줄보다 몇 px 아래인가 · 한 장의 높이 · 한 바퀴(틱)
BENDS = 13                       # 휜 모습의 수
HEIGHTS = ('tall', 'mid', 'low', 'stub')        # flower_amount 1 .. 4


def plume(L, W, seed, g=None):
    """이삭 하나(L × W px)의 밝기(0..1)와 자리: 줄기에서 차례로 갈라져 끝으로 쏠리는 가는 털. g(-1 ~ 1) = 바람에 휜 모습: 끝이 들리고 짧아졌다가 눕고 길어진다"""
    r = np.random.default_rng(seed)
    v, a = np.zeros((W, L)), np.zeros((W, L), bool)
    c = (W - 1) * .56
    n = int(L * W / 15)

    def bent(x, y):
        if g is None:
            return x, y
        u, b, d = x / L, 3 + 7 * g, y - c
        d = d * (1.1 if d < 0 else 1 - .05 * u * max(0, b)) + b * u ** 2    # 누울수록 아래쪽 털이 모인다. 넓이는 멈춘 모습과 비슷하게 남는다(들판이 성겨 보이지 않게)
        lim = c - .4 if d < 0 else W - 1.4 - c                              # 칸의 가장자리에서 잘리지 않게
        return x * (.97 + .03 * g), c + d / (1 + (abs(d) / lim) ** 6) ** (1 / 6)
    for _k in sorted(range(n), key=lambda _k: r.random()):
        s = r.random() ** .9 * .62
        side = r.choice((-1, 1), p=(.58, .42))
        reach = (W * .5 - .5) * (.35 + .65 * r.random()) * (1 - .55 * max(0, s - .25))
        ln = L * (.30 + .26 * r.random())
        x0 = s * L * .92
        lit = .60 + .30 * (-side) * .5 * r.random() + .22 * r.random() + .12 * s
        m = int(ln * 1.5)
        for q in range(m):
            t = q / m
            x = x0 + t * ln
            y = c + side * reach * (1 - (1 - t) ** 2) - .10 * W * math.sin(math.pi * min(1, x / L)) + .16 * W * max(0, x / L - .6) / .4
            x, y = bent(x, y)
            i, j = int(round(x)), int(round(y))
            if 0 <= i < L and 0 <= j < W:
                a[j, i] = True
                v[j, i] = lit * (.72 + .30 * t) - (.10 if side > 0 else 0)
    for i in range(int(L * .80)):                       # 줄기
        i, j = (int(round(q)) for q in bent(i, c - .10 * W * math.sin(math.pi * i / L)))
        a[j, i] = True
        v[j, i] = .34
    return v, a


def marked(im, keep=()):
    """불투명한 텍셀의 색을 표식(MARK)을 지닌 가장 가까운 색으로. 한 채널이 4 넘게 바뀌지 않는다. keep = 그대로 둘 네모 (x0, y0, x1, y1)"""
    e = np.stack(np.meshgrid(*[np.arange(-4, 5)] * 3, indexing='ij'), -1).reshape(-1, 3)
    e = e[np.argsort((e ** 2) @ (.30, .50, .20), kind='stable')]
    a = np.asarray(im).astype(int)
    m = a[..., 3] > 0
    for x0, y0, x1, y1 in keep:
        m[y0:y1, x0:x1] = False
    near = {}
    for y, x in zip(*np.nonzero(m)):
        c = tuple(a[y, x, :3])
        if c not in near:
            q = e + c
            ok = ((q @ MARK[:3]) % MARK[3] == MARK[4]) & ((q >= 0) & (q <= 255)).all(1)
            near[c] = q[np.argmax(ok)]
            assert ok.any(), c
        a[y, x, :3] = near[c]
    return Image.fromarray(a.astype(np.uint8), 'RGBA')


def reed_sheet(red):
    """위: 이삭 둘(42 × 18 px), 아래: 긴 잎과 그루터기, 오른쪽 위: 눌린 짚(위에서 본 것)"""
    im = np.zeros((16 * D, 16 * D, 4), np.uint8)
    rp, lf = (RED, LEAF_RED) if red else (SILVER, LEAF)

    def put(x, y, v, a, stops):
        h, w = v.shape
        o = im[y:y + h, x:x + w]
        o[a] = np.concatenate([ramp(stops, v)[a], np.full((a.sum(), 1), 255)], 1).astype(np.uint8)
    w, h = int(10.5 * D), int(4.5 * D)
    for y, seed in ((0, 1), (h, 5)):
        put(0, y, *plume(w, h, seed), rp)
    hh, ww = 7 * D, 8 * D
    for x0, n, lo, hi, gold in ((0, 8 * D // 2, .5, 1.0, .0), (ww, 7 * D // 2, .25, .7, .35)):
        r = np.random.default_rng(11 + x0)
        v, a = np.zeros((hh, ww)), np.zeros((hh, ww), bool)
        for _k in range(n):
            x, h1, b, g = r.uniform(.5, ww - 1), hh * r.uniform(lo, hi), r.uniform(-.1, .45) * D / 2, .15 * (r.random() - .5)
            for t in range(int(h1)):
                xx = int(round(x + b * (t / hh) ** 2 * hh / 2))
                if 0 <= xx < ww:
                    a[hh - 1 - t, xx] = True
                    v[hh - 1 - t, xx] = .22 + .62 * t / hh + gold + g
        put(x0, 9 * D, v, a, lf)
    m = 22
    r = np.random.default_rng(23)
    v, a = np.zeros((m, m)), np.zeros((m, m), bool)
    for _k in range(95):
        x, y, an, ln, g = r.uniform(0, m), r.uniform(0, m), r.normal(0, .75), r.uniform(4, 9), r.uniform(.12, .78)
        for t in range(int(ln)):
            i, j = int(x + t * math.cos(an)) % m, int(y + t * math.sin(an)) % m
            a[j, i] = True
            v[j, i] = g * (.75 + .4 * t / ln)
    put(42, 0, v, a, lf)
    return Image.fromarray(im, 'RGBA')


def reed_wind(red):
    """이삭이 바람에 휘는 그림: 세로로 BENDS 장, 한 장 = 위의 48줄은 reed_sheet 그대로, BENT 줄부터 휜 이삭 둘. 정점을 흔드는 terrain.vsh 를 쓰지 않는 모드(소듐)에서는 이것이
    바람이고, 바닐라에서는 셰이더가 BENT 줄 위의 멈춘 이삭으로 되돌린다"""
    still = np.asarray(reed_sheet(red))[:48]
    im = np.zeros((BENDS * BENT_H, 16 * D, 4), np.uint8)
    w, h = int(10.5 * D), int(4.5 * D)
    for i in range(BENDS):
        o = im[i * BENT_H:(i + 1) * BENT_H]
        o[:48] = still
        for y, seed in ((BENT, 1), (BENT + h, 5)):
            v, a = plume(w, h, seed, 2 * i / (BENDS - 1) - 1)
            o[y:y + h, :w][a] = np.concatenate([ramp(RED if red else SILVER, v)[a], np.full((a.sum(), 1), 255)], 1).astype(np.uint8)
    return marked(Image.fromarray(im, 'RGBA'), [(0, i * BENT_H, 16 * D, i * BENT_H + 48) for i in range(BENDS)])


def wind_order(k):
    """reed_wind 의 차례(.mcmeta): 한 바퀴 LOOP 틱 = 1.9초 물결 둘 + 1.27초 물결 셋. k = 억새의 모양: 모양마다 1.9초 물결의 4분의 1씩 늦다(함께 흔들리면 들판이 한 박자로 끄덕인다)"""
    q = np.arange(LOOP) / LOOP - .125 * k
    g = np.sin(4 * np.pi * q) + .45 * np.sin(6 * np.pi * q + .7 * k)
    at = ((g - g.min()) / (g.max() - g.min()) * (BENDS - 1)).round().astype(int).tolist()
    assert set(at) == set(range(BENDS)), k                    # 쓰지 않는 장이 있으면 게임이 기록에 경고를 남긴다
    order = []
    for i in at:
        if order and order[-1]['index'] == i:
            order[-1]['time'] += 1
        else:
            order.append({'index': i, 'time': 1})
    return {'animation': {'width': 16 * D, 'height': BENT_H, 'frames': order}}


def element(fr, to, faces, rot=None, up=True):
    e = {'from': [round(float(x), 4) for x in fr], 'to': [round(float(x), 4) for x in to], 'faces': faces}
    if rot:
        e['rotation'] = rot
    if up:
        e['shade_direction_override'] = 'up'
    return e


def reed_model(cls, k, tex, wind):
    """억새 한 칸. +x 가 바람이 가는 쪽(동), y 가 위. 이삭 하나 = 엇갈린 판 둘. tex = 잎과 짚의 그림, wind = 이삭의 그림"""
    r = np.random.default_rng(1000 * HEIGHTS.index(cls) + k)
    out = []
    #        이삭 수, 뿌리 높이, 길이, 끝이 뿌리보다 얼마나 높나
    n, ks, l0, l1, js = {'tall': (6, (7, 8, 9), 9.5, 11.0, (4, 5, 6)), 'mid': (6, (3, 4), 9.5, 11.0, (3, 4, 5)),
                         'low': (4, (1, 2), 8.0, 9.5, (1,)), 'stub': (0, (0,), 0, 0, (0,))}[cls]
    cells = [(x, z) for x in (1.5, 6.5, 11.5) for z in (2.7, 8.0, 13.3)]
    r.shuffle(cells)
    for i in range(n):
        x, z = cells[i]
        x += r.uniform(-1.4, 1.4) - 3.0
        z += r.uniform(-1.4, 1.4)
        ln, yaw = r.uniform(l0, l1), r.uniform(-16, 16)
        y = int(r.choice(ks)) + ROOT
        # 표식: 뿌리는 정수 + 0.1016, 끝은 거기서 정수 + 0.1016 더 위 = 정수 + 0.2032. 폭의 절반이 높이로 2칸이 되게 폭을 정하므로 네 귀퉁이가 모두 표식을 지닌다
        th = math.degrees(math.asin((int(r.choice(js)) + ROOT) / ln))
        w = 4 / math.cos(math.radians(th))
        v0 = BENT + (0 if r.random() < .5 else 4.5 * D)
        uv = [0, round(v0 * 16 / BENT_H, 5), 10.5, round((v0 + 4.5 * D) * 16 / BENT_H, 5)]
        # 기울기를 먼저, 그다음 좌우로 돌린다(Ry · Rz). 게임의 차례(Rz · Ry · Rx)로 옮긴 세 각
        q, p = math.radians(yaw), math.radians(th)
        ax = math.atan2(math.sin(q) * math.sin(p), math.cos(q))
        ay = math.asin(math.sin(q) * math.cos(p))
        az = math.atan2(math.sin(p), math.cos(q) * math.cos(p))
        rot = {'origin': [round(x, 4), round(y, 4), round(z, 4)], 'x': round(math.degrees(ax), 4), 'y': round(math.degrees(ay), 4), 'z': round(math.degrees(az), 4)}
        out.append(element((x, y - w / 2, z), (x + ln, y + w / 2, z), {'north': {'uv': [uv[2], uv[1], uv[0], uv[3]], 'texture': '#p'}, 'south': {'uv': uv, 'texture': '#p'}}, rot))
        out.append(element((x, y, z - w / 2), (x + ln, y, z + w / 2), {'up': {'uv': uv, 'texture': '#p'}, 'down': {'uv': [uv[0], uv[3], uv[2], uv[1]], 'texture': '#p'}}, dict(rot)))
    h = {'tall': 11, 'mid': 7, 'low': 5, 'stub': 5}[cls] + BLADE
    u = 8 if cls in ('stub', 'low') else 0

    def pair(a, b):
        return {a: {'uv': [u, 9, u + 8, 16], 'texture': '#t'}, b: {'uv': [u + 8, 9, u, 16], 'texture': '#t'}}
    out.append(element((0, 0, 5.3), (16, h, 5.3), pair('north', 'south'), {'origin': [8, 0, 8], 'axis': 'y', 'angle': float(r.uniform(-25, 25))}))
    out.append(element((5.3, 0, 0), (5.3, h, 16), pair('east', 'west'), {'origin': [8, 0, 8], 'axis': 'y', 'angle': float(r.uniform(-25, 25))}))
    q = [10.5, 0, 16, 5.5]
    q = [q[2], q[1], q[0], q[3]] if k & 1 else q
    q = [q[0], q[3], q[2], q[1]] if k & 2 else q
    out.append(element((0, .25, 0), (16, .25, 16), {'up': {'uv': q, 'texture': '#t'}}))
    return {'ambientocclusion': False, 'textures': {'t': tex, **({'p': wind} if n else {}), 'particle': tex}, 'elements': out}


# ------------------------------------------------------------------ 벚꽃 · 장대 · 댓잎
BLOSSOM = [(0, '#3a2046'), (.45, '#a07cc0'), (.8, '#efc0f8'), (1, '#ffeaff')]
BLOSSOM_RED = [(0, '#4c0a26'), (.45, '#b81850'), (.8, '#ff3264'), (1, '#ff86a4')]


def blossoms(red, n=32):
    """벚꽃 더미(이어 붙여도 끊기지 않는다): 어두운 잎 위에 다섯 잎 꽃을 뒤에서 앞으로, 앞일수록 밝게. 사이의 틈은 비어 있다"""
    r = np.random.default_rng(17)
    v, a = np.zeros((n, n)), np.zeros((n, n), bool)
    for y in range(n):
        for x in range(n):
            a[y, x] = r.random() < .30
            v[y, x] = .04 + .20 * r.random()
    count = 74
    for k in range(count):
        cx, cy, t = r.uniform(0, n), r.uniform(0, n), k / count
        rad, turn = r.uniform(1.5, 2.6), r.uniform(0, 2 * math.pi)
        for y in range(-4, 5):
            for x in range(-4, 5):
                d, an = math.hypot(x, y), math.atan2(y, x) - turn
                if d <= rad * (.80 + .34 * math.cos(5 * an)):
                    i, j = int(cx + x) % n, int(cy + y) % n
                    a[j, i] = True
                    v[j, i] = .22 + .58 * t + .16 * (d / rad) - .10 * (y / rad) + .05 * r.random() if d > .7 else .30 + .30 * t
    return picture(ramp(BLOSSOM_RED if red else BLOSSOM, v), a * 255.0)


def pole():
    r = np.random.default_rng(2)
    p = np.zeros((16, 16, 3))
    p[:] = (30, 36, 46)
    p *= r.uniform(.72, 1.30, (16, 16, 1))
    p[:, 7:9] *= 1.25                                   # 달빛을 받는 가운데 줄
    p[7] = (13, 16, 24)
    p[8] = (56, 64, 82)                                 # 마디
    return picture(p, np.full((16, 16), 255.0))


EARTHS = 4


def earth(k, n=32):
    """밤의 흙(투명하지 않은 블록 한 면, 사방으로 이어진다): 검푸른 흙에 누운 마른 줄기와 잔돌"""
    r = np.random.default_rng(410 + k)

    def soft(m):
        """둘레가 이어지는 부드러운 잡음"""
        g = r.uniform(0, 1, (m, m))
        t = np.arange(n) * m / n
        i, f = t.astype(int), (t % 1) ** 2 * (3 - 2 * (t % 1))
        a, b = g[i][:, i], g[i][:, (i + 1) % m]
        c, d = g[(i + 1) % m][:, i], g[(i + 1) % m][:, (i + 1) % m]
        fx, fy = f[None, :], f[:, None]
        return (a * (1 - fx) + b * fx) * (1 - fy) + (c * (1 - fx) + d * fx) * fy
    v = .50 * soft(4) + .30 * soft(8) + .20 * r.uniform(0, 1, (n, n))
    p = ramp([(0, '#1f2026'), (.45, '#34343b'), (.75, '#45444a'), (1, '#57545a')], v).astype(float)
    for _ in range(9):                                  # 잔돌
        x, y = r.integers(0, n, 2)
        c = r.uniform(.8, 1.25) * np.array((92, 92, 100))
        for dx, dy, q in ((0, 0, 1), (1, 0, .9), (0, 1, .62), (1, 1, .5)):
            p[(y + dy) % n, (x + dx) % n] = c * q
    for _ in range(15):                                 # 누운 줄기: 밝은 줄 아래에 그림자
        x, y, a, ln = r.uniform(0, n), r.uniform(0, n), r.uniform(0, math.pi), r.uniform(4, 11)
        c = np.array(hx(('#8a7f68', '#6f6656', '#9a9382')[int(r.integers(0, 3))])) * r.uniform(.62, 1.0)
        for t in np.arange(0, ln, .5):
            i, j = int(round(x + t * math.cos(a))) % n, int(round(y + t * math.sin(a))) % n
            p[(j + 1) % n, i] *= .72
            p[j, i] = c * (1 - .35 * abs(2 * t / ln - 1))
    return picture(p, np.full((n, n), 255.0))


def bamboo_leaves(large, red=False):
    """가는 댓잎 다발(투명한 16 × 16 의 두 배): 가운데에서 바깥 · 아래로 흐른다"""
    n = 32
    r = np.random.default_rng(31 if large else 37)
    v, a = np.zeros((n, n)), np.zeros((n, n), bool)
    for k in range(30 if large else 17):
        side = -1 if k % 2 else 1
        x, y, ln = n / 2 + side * r.uniform(0, 5), r.uniform(1, n * .62), r.uniform(8, 15 if large else 11)
        slope, lit = r.uniform(.15, .85), r.uniform(.25, 1.0)
        for t in range(int(ln * 2)):
            q = t / (ln * 2)
            i, j = int(round(x + side * q * ln)), int(round(y + q * q * ln * slope + q * ln * .25))
            for dy in range(0, 2 if .12 < q < .7 else 1):
                if 0 <= i < n and 0 <= j + dy < n:
                    a[j + dy, i] = True
                    v[j + dy, i] = lit * (1 - .35 * q)
    return picture(ramp([(0, '#2c0a10'), (.5, '#7c1c1e'), (1, '#e04a3c')] if red else [(0, '#0c3a34'), (.5, '#1f8a6c'), (1, '#7ff0c0')], v), a * 255.0)


def slab_stone(k, n=32):
    """비석의 돌 한 면: 검푸른 판석. 세로로 흐르는 결과 가는 금, 사방으로 이어진다"""
    r = np.random.default_rng(520 + k)
    col = np.convolve(np.tile(r.uniform(0, 1, n), 3), np.ones(5) / 5, 'same')[n:2 * n]
    v = .42 * col[None, :] + .20 * r.uniform(0, 1, (n, n)) + .38 * np.convolve(np.tile(r.uniform(0, 1, n), 3), np.ones(9) / 9, 'same')[n:2 * n][:, None]
    p = ramp([(0, '#1d1c2a'), (.5, '#33324a'), (1, '#4a4866')], np.clip((v - .3) * 2.2, 0, 1)).astype(float)
    x, y = r.uniform(0, n), 0.0
    for _ in range(n * 2):                              # 금 하나
        p[int(y) % n, int(x) % n] *= .58
        p[int(y) % n, (int(x) + 1) % n] *= 1.16
        x, y = x + r.uniform(-.8, .8), y + .5
    return picture(p, np.full((n, n), 255.0))


def lantern(n=32):
    """등불의 한 면: 따뜻한 종이에 어두운 살"""
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * 2 - 1
    q = np.clip(1.15 - np.hypot(x * .8, y * .9), 0, 1)
    p = ramp([(0, '#a8420e'), (.45, '#ff8a2c'), (.8, '#ffc268'), (1, '#fff0c0')], q).astype(float)
    for i in (0, 1, n - 2, n - 1, n // 2 - 1, n // 2):
        p[:, i] = np.array(hx('#2a1810')) * (1.0 if i < 2 or i > n - 3 else 1.5)
    for j in (0, 1, n - 2, n - 1, n // 3, 2 * n // 3):
        p[j] = np.array(hx('#2a1810')) * (1.0 if j < 2 or j > n - 3 else 1.5)
    return picture(p, np.full((n, n), 255.0))


def pole_leaves_model(tex, glow=5):
    """장대에 달린 댓잎: 엇갈린 판 둘, 스스로 조금 빛난다(바닐라 대나무 잎과 같은 자리)"""
    face = {'uv': [0, 0, 16, 16], 'texture': '#t'}
    back = {'uv': [16, 0, 0, 16], 'texture': '#t'}
    return {'ambientocclusion': False, 'textures': {'t': tex, 'particle': tex}, 'elements': [
        {'from': [-3, 0, 8], 'to': [19, 16, 8], 'light_emission': glow, 'shade': False, 'rotation': {'origin': [8, 8, 8], 'axis': 'y', 'angle': 22.5}, 'faces': {'north': back, 'south': face}},
        {'from': [8, 0, -3], 'to': [8, 16, 19], 'light_emission': glow, 'shade': False, 'rotation': {'origin': [8, 8, 8], 'axis': 'y', 'angle': 22.5}, 'faces': {'east': back, 'west': face}}]}


def full_cube(tex, glow):
    return {'parent': 'minecraft:block/block', 'textures': {'all': tex, 'particle': tex}, 'elements': [
        {'from': [0, 0, 0], 'to': [16, 16, 16], 'light_emission': glow,
         'faces': {d: {'uv': [0, 0, 16, 16], 'texture': '#all', 'cullface': d} for d in ('down', 'up', 'north', 'south', 'west', 'east')}}]}


# 바닐라 26.3 의 대나무 상태에 stage=0 을 더하고, 이 맵에서 stage=1 은 검은 장대다(age 0 = 달밤의 청록 잎, 1 = 붉은 밤의 검붉은 잎)
def bamboo_state():
    def one(i, age):
        return {'model': f'minecraft:block/bamboo{i}_age{age}'}
    not_pole = [{'stage': '0'}]
    rows = [{'when': {'age': '0', 'stage': '0'}, 'apply': [one(i, 0) for i in (1, 2, 3, 4)]},
            {'when': {'age': '1', 'stage': '0'}, 'apply': [one(i, 1) for i in (1, 2, 3, 4)]}]
    for lv in ('small', 'large'):
        rows.append({'when': {'leaves': lv, 'stage': '0'}, 'apply': {'model': f'minecraft:block/bamboo_{lv}_leaves'}})
        for age, c in ((0, ''), (1, '_r')):
            rows.append({'when': {'leaves': lv, 'age': str(age), 'stage': '1'}, 'apply': {'model': f'rlk:block/reed/pole_{lv}{c}'}})
    rows.append({'when': {'stage': '1'}, 'apply': {'model': 'rlk:block/reed/pole'}})
    return {'multipart': rows}


# ------------------------------------------------------------------ 하늘의 카드
def moon(red, n=256):
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * 2 - 1
    r = np.hypot(x, y)
    m, fine, c = fbm(n, n, 5), fbm(n, n, 6, 2.0, 2.0), fbm(n, n, 8, 1.0, 3.2)      # 바다(어두운 무늬), 잔무늬, 앞을 지나는 엷은 구름
    a, b, cl, edge = ('#ffa6c4', '#ff6c96', '#c4275e', '#ff2a5e') if red else ('#fbfeff', '#cfe9fb', '#7fadd6', '#a9d4ff')
    t = step(.40, .62, m + .22 * (fine - .5))[..., None]
    col = hx(b) * (1 - t) + hx(a) * t
    k = (step(.55, .64, c) * np.clip(1.25 - r, 0, 1))[..., None]
    col = col * (1 - .62 * k) + hx(cl) * .62 * k
    e = np.clip((r - .80) / .18, 0, 1)[..., None] ** 2
    col = col * (1 - .55 * e) + hx(edge) * .55 * e
    return picture(col, np.clip((.990 - r) * n / 2.2, 0, 1) * 255.0)


def halo(red, n=256):
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * 2 - 1
    r = np.hypot(x, y)
    r0 = F.GLYPHS['moon'][1] / F.GLYPHS['halo'][1]
    q = np.clip((r - r0) / (1 - r0), 0, 1)
    a = np.where(r < r0, 1.0, (1 - q) ** 2.4)
    return picture(hx('#ff2b66' if red else '#7fc0ff'), a * 180)


def marks(red, west):
    """비석의 무늬: 세로 한 줄의 마름모와 짧은 가로 막대(글자가 아니다). 둘레에 옅은 빛"""
    w, h, k = 32, 256, 4
    im = Image.new('L', (w * k, h * k), 0)
    d = ImageDraw.Draw(im)

    def loz(cy, r, hollow):
        p = [(16 * k, (cy - r * 1.25) * k), ((16 + r) * k, cy * k), (16 * k, (cy + r * 1.25) * k), ((16 - r) * k, cy * k)]
        d.polygon(p, fill=255)
        if hollow:
            q = r - 3.0
            d.polygon([(16 * k, (cy - q * 1.25) * k), ((16 + q) * k, cy * k), (16 * k, (cy + q * 1.25) * k), ((16 - q) * k, cy * k)], fill=0)

    def bar(cy, half):
        d.rectangle(((16 - half) * k, (cy - 1.7) * k, (16 + half) * k, (cy + 1.7) * k), fill=255)
    # 여덟 마디. 서 · 동이 같은 가락에서 반 마디 어긋난다
    seq = ('L', 'B', 'l', 'B', 'L', 'B', 'l', 'B') if west else ('B', 'L', 'B', 'l', 'B', 'L', 'B', 'l')
    for i, s in enumerate(seq):
        cy = 16 + i * 32
        if s == 'L':
            loz(cy, 9.4, True)
            loz(cy, 3.0, False)
        elif s == 'l':
            loz(cy, 5.4, False)
            bar(cy - 11.5, 4.0)
            bar(cy + 11.5, 4.0)
        else:
            bar(cy, 8.8)
    core = np.array(im.resize((w, h), Image.LANCZOS), float) / 255
    glow = np.array(im.filter(ImageFilter.GaussianBlur(3.4 * k)).resize((w, h), Image.LANCZOS), float) / 255
    c0, c1 = (hx('#ffa0f6'), hx('#d82ce0')) if red else (hx('#f0a8ff'), hx('#a83cf0'))
    a = np.clip(core + glow * .95, 0, 1)
    return picture(c1 + (c0 - c1) * core[..., None], a * 255)


def mist(red, w=256, h=76):
    n = fbm(h, w, 4, 3.0, 1.0)
    y, x = np.linspace(0, 1, h)[:, None], np.linspace(0, 1, w)[None]
    a = np.clip((n - .32) * 2.2, 0, 1) * np.clip(y * 1.6, 0, 1) * np.clip((1 - y) * 5, 0, 1) * np.clip(np.minimum(x, 1 - x) * 6, 0, 1)
    return picture(hx('#7a3048' if red else '#4d74a4'), a * 150)


def cut(a, low=26):
    """거의 비치는 점을 비운다: 카드의 점은 아무리 옅어도 그 뒤의 카드를 가린다(구름과 폐허)"""
    return np.where(a < low, 0, a)


def cloud(red, w=256, h=96):
    """달 둘레의 구름: 가로로 긴 뭉게구름, 위쪽 가장자리가 달빛에 밝다"""
    n = fbm(h, w, 41, 1.5, 1.3, (3, 6, 12, 24, 48))
    y, x = np.linspace(-1, 1, h)[:, None], np.linspace(-1, 1, w)[None]
    env = np.clip(1.15 - np.abs(x) ** 2.4 * 1.15, 0, 1) * np.clip(1.1 - np.abs(y * 1.05) ** 1.8, 0, 1)
    dens = np.clip((n - .60 + .30 * env) * 4.2, 0, 1) * np.clip(env * 1.6, 0, 1)
    up = np.roll(dens, 5, 0)
    lit = np.clip(.42 + 1.1 * (dens - up), 0, 1)
    lo, hi = (hx('#5c1f4a'), hx('#ff7ea6')) if red else (hx('#24507e'), hx('#a8d2f4'))
    return picture(lo + (hi - lo) * lit[..., None], cut(dens * 165))


def ruin(red, seed, n=256):
    """먼 폐허의 그림자: 무너진 높은 집들. 아래로 갈수록 안개에 묻힌다"""
    r = np.random.default_rng(seed)
    a = np.zeros((n, n))
    y = np.arange(n)[:, None] / n
    layers = ((.30, 9, (16, 34), (.25, .62)), (.48, 7, (18, 40), (.10, .55)))
    for dens, count, ws, tops in layers:
        for _k in range(count):
            w = int(r.integers(*ws))
            x0 = int(r.integers(10, n - w - 10))
            top = int(n * r.uniform(*tops))
            edge = np.full(w, top)
            for q in range(w):                          # 부서진 윗변: 계단처럼 어긋난다
                if r.random() < .30:
                    edge[q:] += int(r.integers(-9, 12))
            for q in range(w):
                col = a[:, x0 + q]
                e = max(4, int(edge[q]))
                hole = r.random() < .05
                col[e:] = np.maximum(col[e:], dens * (.55 if hole else 1.0))
            if r.random() < .6:                         # 가는 안테나 · 철골
                q = x0 + int(r.integers(2, w - 2))
                e = max(2, int(edge.min()) - int(r.integers(8, 24)))
                a[e:top + 6, q] = np.maximum(a[e:top + 6, q], dens)
            for _j in range(int(w * 1.2)):              # 무너진 창
                q, yy = x0 + int(r.integers(2, w - 3)), int(r.integers(top + 14, n))
                a[yy:yy + 3, q:q + 2] *= .72
    im = Image.fromarray((np.clip(a, 0, 1) * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(.7))
    a = np.array(im, float) / 255
    x = np.arange(n)[None] / n
    a = a * np.clip((1.02 - y) * 2.6, 0, 1) * np.clip(np.minimum(x, 1 - x) * 12, 0, 1)
    return picture(hx('#1a0a1c' if red else '#0c2140'), cut(a * 255 * 1.15))


def mote(red, n=64):
    """붉은 밤의 숲 앞에 떠 있는 작은 빛. 달밤에는 아무것도 없다"""
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * 2 - 1
    r = np.hypot(x, y)
    if not red:
        return picture(hx('#ffffff'), np.zeros((n, n)))
    core = np.clip((.26 - r) * 9, 0, 1)
    flare = np.exp(-(y / .035) ** 2) * np.clip(1 - np.abs(x), 0, 1) ** 1.4          # 짧은 가로 번짐
    return picture(hx('#ff3f78') + (hx('#ffd0dc') - hx('#ff3f78')) * np.maximum(core, flare * .5)[..., None],
                   np.clip(core + .50 * np.clip(1 - r, 0, 1) ** 2.4 + .75 * flare, 0, 1) * 235)


def glow(red, n=128):
    y, x = (np.mgrid[0:n, 0:n] + .5) / n * 2 - 1
    r = np.hypot(x, y)
    a = np.clip(1 - r, 0, 1) ** 2.4
    return picture(hx('#ff8a3c' if red else '#ffb25a'), a * 150)


PICTURES = {'moon': moon, 'halo': halo, 'sign_w': lambda q: marks(q, True), 'sign_e': lambda q: marks(q, False), 'mist': mist, 'cloud': cloud,
            'ruin_a': lambda q: ruin(q, 5), 'ruin_b': lambda q: ruin(q, 12), 'glow': glow, 'mote': mote}

# ------------------------------------------------------------------ 셰이더: 바닐라 26.3 의 core/particle.fsh + 렌즈 앞의 입자
PARTICLE_FSH = '''#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
layout(location = 2) in vec2 texCoord0;
layout(location = 3) in vec4 vertexColor;

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

vec4 calculateFinalColor(vec4 color) {
    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    vec4 fogColor = vec4(FogColor.rgb * color.a, FogColor.a);
    #else
    vec4 fogColor = FogColor;
    #endif
    return apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, fogColor);
}

void main() {
    // rlk: particles closer than 1.8 blocks to the lens thin out into dots, closer than 0.8 they are gone
    if (sphericalVertexDistance < 1.8 && fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715)))) >= smoothstep(0.8, 1.8, sphericalVertexDistance)) {
        discard;
    }
    vec4 color = texture(Sampler0, texCoord0) * vertexColor * ColorModulator;
    if (color.a < 0.1) {
        discard;
    }
    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}
'''

# ------------------------------------------------------------------ 셰이더: 바닐라 26.3 의 core/terrain.vsh + 억새의 바람
NUMBERS = {'ROOT': ROOT, 'TIP': TIP, 'BLADE': BLADE, 'NEAR': NEAR, 'BENT': BENT, 'POND': 'vec3(%.2f, %.2f, %.2f)' % POND, **dict(zip('ABCMK', MARK))}


def fill(text):
    """셰이더의 글에서 @이름@ 을 위의 수로"""
    return re.sub(r'@(\w+)@', lambda m: str(NUMBERS[m[1]]), text)


TERRAIN_VSH = fill('''#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:fog.glsl>
#include <minecraft:globals.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>
#include <minecraft:terrainglobals.glsl>
#ifndef MULTIDRAW_TERRAIN
    #include <minecraft:chunksection.glsl>
#endif

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
layout(location = 3) in ivec2 UV2;
#ifdef MULTIDRAW_TERRAIN
layout(location = 4) in ivec3 ChunkPosition;
layout(location = 5) in float ChunkVisibility;
#endif

#ifndef OIT_ALPHA_ONLY
uniform sampler2D Sampler2;
#endif

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;
layout(location = 4) out float chunkVisibility;

void main() {
    vec3 pos = Position + (ChunkPosition - CameraBlockPos) + CameraOffset;
    // rlk: the pond of the arena is dark water at night (only water carries this blue in its vertex colour; the box of the arena)
    vec3 rlkAt = Position + vec3(ChunkPosition);
    vec3 rlkTint = vec3(1.0);
    if (Color.b > Color.r * 3.0 && Color.b > Color.g * 1.6 && rlkAt.x > 831.0 && rlkAt.x < 930.0 && rlkAt.z > -42.0 && rlkAt.z < 58.0) {
        rlkTint = @POND@;
    }
    // rlk: the reeds (minecraft:pink_petals, models rlk:block/reed/*, tools/build_field_rp.py). Their vertices carry a mark in the height: fraction of a
    // model pixel @TIP@ = the free end of a plume (it sways), @ROOT@ = its root, @BLADE@ = the top of the leaves; all three sink into the
    // ground near the lens. No other block comes closer to a mark than 0.001 (the top of still water: 0.003).
    // 632 and 923 whole waves in the 24000 ticks of GameTime: 1.90 s and 1.30 s, no jump at the wrap.
    float rlkMark = fract(Position.y * 16.0);
    float rlkLit = 1.0;
    float rlkRow = 0.0;
    bool rlkTip = abs(rlkMark - @TIP@) < @NEAR@;
    bool rlkPlume = rlkTip || abs(rlkMark - @ROOT@) < @NEAR@;
    if (rlkPlume || abs(rlkMark - @BLADE@) < @NEAR@) {
        pos.y -= 0.62 * (1.0 - smoothstep(0.8, 2.2, length(pos)));
        if (rlkTip) {
            vec3 at = rlkAt;
            float uneven = 0.10 * sin(mod(at.x, 512.0) * 2.1 + mod(at.z, 512.0) * 1.7);
            float g = (sin(6.2831853 * (GameTime * 632.0 - (at.x + 0.35 * at.z) / 16.0))
                + 0.45 * sin(6.2831853 * (GameTime * 923.0 - (0.6 * at.x - at.z) / 9.0 + uneven))) / 1.45;
            pos.x += 0.10 + 0.17 * g;
            pos.y -= 0.05 + 0.07 * g;
            rlkLit += 0.18 * g;
        }
        // the model shows the plumes that bend in the picture itself (the wind of a mod that leaves this file aside): back to the still ones, @BENT@ px above
        if (rlkPlume) {
            rlkRow = @BENT@.0 / float(TextureSize.y);
        }
    }
    gl_Position = ProjMat * ModelViewMat * vec4(pos, 1.0);

    sphericalVertexDistance = fog_spherical_distance(pos);
    cylindricalVertexDistance = fog_cylindrical_distance(pos);
    #ifndef OIT_ALPHA_ONLY
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
    #else
    vertexColor = Color;
    #endif
    vertexColor.rgb *= rlkLit * rlkTint;
    texCoord0 = UV0 - vec2(0.0, rlkRow);

    const float chunkFullyVisibleRange = 16.0;
    float dist = length(pos);
    chunkVisibility = mix(1.0, ChunkVisibility, clamp((dist - chunkFullyVisibleRange) / chunkFullyVisibleRange, 0.0, 1.0));
}
''')

# ------------------------------------------------------------------ 셰이더: 바닐라 26.3 의 include/oit.glsl + 소듐의 지형 셰이더에 거는 갈고리
OIT_GLSL = fill('''#ifndef MINECRAFT_OIT_GLSL
#define MINECRAFT_OIT_GLSL

#ifdef OIT
    #include <minecraft:oit_common.glsl>

    #if defined(OIT_TRANSMITTANCE) || defined(OIT_ACCUMULATE)
        #include <minecraft:oit_depth_sample.glsl>
    #endif

    #if defined(OIT_DEPTH_BOUNDS)
        #include <minecraft:oit_depth_bounds.glsl>
    #elif defined(OIT_TRANSMITTANCE)
        #include <minecraft:oit_add_transmittance.glsl>
    #else
        #include <minecraft:oit_sample.glsl>
    #endif
#endif

void executeAlphaOnlyPhase(float deviceDepth, float alpha) {
    #ifdef OIT_DEPTH_BOUNDS
    if (alpha < 0.01) {
        discard;
    }
    calculateDepthBounds(deviceDepth, alpha);
    #elif defined(OIT_ADDITIVE)
    // Additive surfaces do not occlude, so they contribute nothing to the transmittance function. Discard to avoid writing to those targets.
    discard;
    #elif defined(OIT_TRANSMITTANCE)
    addTransmittance(1.0 - alpha);
    #endif
}

// rlk: the mod Sodium draws the blocks with its own shaders and leaves core/terrain.vsh aside, but its fragment shader includes this file and then samples
// the block atlas with textureGrad and textureLod. There the two calls go through the functions below. No shader of the game samples like that behind this
// file (terrain.fsh does it in texture_sampling.glsl, which it includes earlier), so in the game itself nothing changes. No name of Sodium is used here.
#ifdef ALPHA_CUTOUT
// the pond: water is the only block texture that is grey with an alpha of 180. The same tint as in core/terrain.vsh
vec4 rlkWater(vec4 c) {
    if (ALPHA_CUTOUT < 0.1 && abs(c.a - 0.70588) < 0.002 && max(abs(c.r - c.g), abs(c.g - c.b)) < 0.002) {
        c.rgb *= @POND@;
    }
    return c;
}
// the reeds right before the lens (their texels carry a mark in the colour: MARK in tools/build_field_rp.py) thin out hair by hair, the leaves and the dark
// hairs first: whole at 1.3 blocks, gone at 0.7
vec4 rlkGrad(sampler2D s, vec2 uv, vec2 dx, vec2 dy) {
    float depth = 1.0 / gl_FragCoord.w;
    if (ALPHA_CUTOUT > 0.1 && depth < 1.4) {
        ivec3 t = ivec3(texelFetch(s, ivec2(uv * vec2(textureSize(s, 0))), 0).rgb * 255.0 + 0.5);
        float dots = fract(52.9829189 * fract(dot(gl_FragCoord.xy, vec2(0.06711056, 0.00583715))));
        if ((@A@ * t.r + @B@ * t.g + @C@ * t.b) % @M@ == @K@ && 0.86 - 0.75 * float(max(t.r, max(t.g, t.b))) / 255.0 + 0.05 * dots >= smoothstep(0.6, 1.4, depth)) {
            discard;
        }
    }
    return rlkWater(textureGrad(s, uv, dx, dy));
}
vec4 rlkLod(sampler2D s, vec2 uv, float lod) {
    return rlkWater(textureLod(s, uv, lod));
}
vec4 rlkGrad(sampler2DArray s, vec3 uv, vec2 dx, vec2 dy) {
    return textureGrad(s, uv, dx, dy);
}
vec4 rlkLod(sampler2DArray s, vec3 uv, float lod) {
    return textureLod(s, uv, lod);
}
#define textureGrad rlkGrad
#define textureLod rlkLod
#endif

#endif
''')


def files():
    """{assets/ 아래의 경로: 그림이나 글}"""
    rlk, mc = 'rlk/', 'minecraft/'
    out = {}

    def js(path, d):
        out[path] = json.dumps(d, indent=1) + '\n'
    states = {}
    for red, facings in ((False, ('north', 'west')), (True, ('south', 'east'))):
        c = 'r' if red else 's'
        out[f'{rlk}textures/block/reed_{c}.png'] = marked(reed_sheet(red), [(42, 0, 64, 22)])
        wind = reed_wind(red)
        for k in range(SHAPES):
            out[f'{rlk}textures/block/reed_wind_{k}_{c}.png'] = wind
            js(f'{rlk}textures/block/reed_wind_{k}_{c}.png.mcmeta', wind_order(k))
        for a, cls in enumerate(HEIGHTS, 1):
            for k in range(SHAPES):
                js(f'{rlk}models/block/reed/{cls}_{k}_{c}.json', reed_model(cls, k, f'rlk:block/reed_{c}', f'rlk:block/reed_wind_{k}_{c}'))
            for f in facings:
                states[f'facing={f},flower_amount={a}'] = [{'model': f'rlk:block/reed/{cls}_{k}_{c}'} for k in range(SHAPES)]
        name = 'cherry_red' if red else 'cherry_moon'
        out[f'{rlk}textures/block/{name}.png'] = blossoms(red)
        js(f'{rlk}textures/block/{name}.png.mcmeta', {'texture': {'mipmap_strategy': 'dark_cutout'}})
        js(f'{rlk}models/block/reed/{name}.json', full_cube(f'rlk:block/{name}', 13))
        js(f'{mc}blockstates/waxed_{"weathered" if red else "oxidized"}_copper_grate.json', {'variants': {'': states[f'facing={facings[0]},flower_amount=1']}})
    js(f'{mc}blockstates/pink_petals.json', {'variants': dict(sorted(states.items()))})
    js(f'{mc}blockstates/cherry_leaves.json', {'variants': {**{f'distance={i}': {'model': 'minecraft:block/cherry_leaves'} for i in range(1, 6)},
                                                            'distance=6': {'model': 'rlk:block/reed/cherry_moon'}, 'distance=7': {'model': 'rlk:block/reed/cherry_red'}}})
    out[f'{rlk}textures/block/pole.png'] = pole()
    js(f'{rlk}models/block/reed/pole.json', {'textures': {'t': 'rlk:block/pole', 'particle': 'rlk:block/pole'}, 'elements': [
        {'from': [6.6, 0, 6.6], 'to': [9.4, 16, 9.4], 'faces': {d: {'uv': [6.6, 0, 9.4, 16], 'texture': '#t'} for d in ('north', 'south', 'east', 'west')}}]})
    for lv in ('small', 'large'):
        for c in ('', '_r'):
            out[f'{rlk}textures/block/pole_{lv}{c}.png'] = bamboo_leaves(lv == 'large', c == '_r')
            js(f'{rlk}models/block/reed/pole_{lv}{c}.json', pole_leaves_model(f'rlk:block/pole_{lv}{c}'))
    js(f'{mc}blockstates/bamboo.json', bamboo_state())
    # 비석의 돌 = 퍼퍼 기둥, 등불 = 초록 개구리불: 둘 다 이 맵의 다른 곳에 없다
    for k in range(3):
        out[f'{rlk}textures/block/slab_{k}.png'] = slab_stone(k)
        js(f'{rlk}models/block/reed/slab_{k}.json', {'parent': 'minecraft:block/cube_all', 'textures': {'all': f'rlk:block/slab_{k}'}})
    js(f'{mc}blockstates/purpur_pillar.json', {'variants': {f'axis={a}': {'model': f'rlk:block/reed/slab_{k}'} for k, a in enumerate('xyz')}})
    out[f'{rlk}textures/block/field_lantern.png'] = lantern()
    js(f'{rlk}models/block/reed/lantern.json', full_cube('rlk:block/field_lantern', 15))
    js(f'{mc}blockstates/verdant_froglight.json', {'variants': {'': {'model': 'rlk:block/reed/lantern'}}})
    for k in range(EARTHS):
        out[f'{rlk}textures/block/earth_{k}.png'] = earth(k)
        js(f'{rlk}models/block/reed/earth_{k}.json', {'parent': 'minecraft:block/cube_all', 'textures': {'all': f'rlk:block/earth_{k}'}})
    js(f'{mc}blockstates/podzol.json', {'variants': {
        'snowy=false': [{'model': 'minecraft:block/podzol', **({'y': y} if y else {})} for y in (0, 90, 180, 270)],
        'snowy=true': [{'model': f'rlk:block/reed/earth_{k}', **({'y': y} if y else {})} for k in range(EARTHS) for y in (0, 90, 180, 270)]}})
    out[f'{mc}shaders/core/terrain.vsh'] = TERRAIN_VSH
    out[f'{mc}shaders/core/particle.fsh'] = PARTICLE_FSH
    out[f'{mc}shaders/include/oit.glsl'] = OIT_GLSL
    providers = []
    for red in (False, True):
        for name, (_code, _blocks, size) in F.GLYPHS.items():
            path = f'font/field/{name}_{"p2" if red else "p1"}.png'
            im = PICTURES[name](red)
            assert im.size == size and max(size) <= 256, (name, im.size)
            im.putpixel((size[0] - 1, 0), im.getpixel((size[0] - 1, 0))[:3] + (max(1, im.getpixel((size[0] - 1, 0))[3]),))      # 글자의 폭 = 그림의 폭: 가운데가 맞는다
            out[f'{rlk}textures/{path}'] = im
            h = F.height_px(name)                       # ascent = 높이의 절반 - 2: 그림의 한가운데가 엔티티의 자리
            providers.append({'type': 'bitmap', 'file': f'rlk:{path}', 'ascent': h // 2 - 2, 'height': h, 'chars': [F.glyph(name, red)]})
    out[f'{rlk}font/field.json'] = json.dumps({'providers': providers}, indent=1, ensure_ascii=True) + '\n'
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--datapack', type=Path, default=HERE.parent)
    ap.add_argument('--resourcepack', type=Path, required=True)
    a = ap.parse_args()
    root = a.resourcepack / 'assets'
    assert root.is_dir(), f'리소스팩이 아니다: {a.resourcepack}'
    new = files()
    # 이 생성기만 쓰는 폴더의 옛 파일
    for d in ('rlk/models/block/reed', 'rlk/textures/font/field'):
        for p in sorted((root / d).glob('*')):
            if p.is_file() and p.relative_to(root).as_posix() not in new:
                p.unlink()
    changed = 0
    for path, d in new.items():
        if isinstance(d, Image.Image):
            buf = io.BytesIO()
            d.save(buf, 'PNG', optimize=True)
            b = buf.getvalue()
        else:
            b = d.encode('utf-8')
        p = root / path
        if not p.is_file() or p.read_bytes() != b:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(b)
            changed += 1
    # 표식은 억새에만 있어야 한다: 비치는 곳이 있는 다른 블록 그림이 같은 색을 지니면 소듐에서 그 점이 눈앞에서 사라진다
    for p in sorted(root.glob('*/textures/block/**/*.png')):
        t = np.asarray(Image.open(p).convert('RGBA')).reshape(-1, 4).astype(int)
        assert p.name.startswith('reed_') or (t[:, 3] == 255).all() or not ((t[t[:, 3] > 0][:, :3] @ MARK[:3]) % MARK[3] == MARK[4]).any(), f'억새의 표식과 같은 색: {p}'
    # 소듐은 자기가 쓰지 않는 셰이더(terrain.vsh)가 든 리소스팩을 켤 때마다 붉은 알림을 띄운다. pack.mcmeta 의 이 칸에 적은 파일은 알림에서 빠진다
    p = a.resourcepack / 'pack.mcmeta'
    old = json.loads(p.read_text(encoding='utf-8'))
    d = {**old, 'sodium': {'ignored_shaders': ['terrain.vsh']}}
    if d != old:
        p.write_text(json.dumps(d, indent=2, ensure_ascii=False) + '\n', encoding='utf-8')
        changed += 1
    print(f'build_field_rp: {len(new)} files ({changed} changed)')


if __name__ == '__main__':
    main()
