"""번개의 그림: 딱딱한 텍셀뿐이다(반투명도 번짐도 없다). 빛깔은 넷: 흰 심 · 연보라 · 보라 테두리 · 식은 짙은 보라.

한 그림은 가닥(Strand)의 모음이다. 가닥은 꺾인 선이고, 뿌리에서 끝으로 가며 심이 없어지고 가늘어진다. 그래도 어디에서나, 어느 기울기에서나 두 텍셀은 넘는다: 그보다 가늘면 멀리서 점으로 흩어져 보인다.
같은 가닥을 나이마다 다시 그린다(LOOK). 사라질 때는 가지가 하나씩 통째로 꺼지고 남은 가닥은 끝에서부터 짧아진다. 토막 나거나 흐려지지 않는다: 남은 것은 끝까지 한 줄의 선이다.
좌표는 텍셀이고 y 는 아래로 간다. 난수는 씨에서만 나온다: 같은 소스는 같은 그림을 준다.
"""
import math

import numpy as np

NONE, DEEP, RIM, PALE, CORE = range(5)
INK = np.array(((0, 0, 0, 0), (0x5A, 0x32, 0xBC, 255), (0x9C, 0x6A, 0xF4, 255), (0xD8, 0xBC, 0xFF, 255), (0xFF, 0xFA, 0xFF, 255)), np.uint8)
COOL = {'full': (NONE, DEEP, RIM, PALE, CORE), 'cool': (NONE, DEEP, DEEP, RIM, PALE), 'dead': (NONE, DEEP, DEEP, DEEP, RIM)}      # 식어 가는 빛깔
LOOK = {                                                        # k 굵기의 배, drift 옮겨 앉는 만큼(텍셀), reach 줄기가 남은 몫, keep 남아 있는 가지의 몫, twig 그 가지의 남은 길이, ranks 이보다 깊은 가지는 없다, up 뿌리부터 자라는 중, cool 빛깔
    'full': dict(), 'half': dict(reach=0.55, twig=0.7, up=True), 'thin': dict(k=0.68, drift=0.9, keep=0.8, twig=0.9), 'left': dict(k=0.5, drift=0.7, reach=0.66, keep=0.62, twig=0.75, ranks=2),
    'cool': dict(k=0.42, drift=0.9, reach=0.60, keep=0.5, twig=0.7, ranks=1, cool='cool'), 'last': dict(k=0.2, drift=1.2, reach=0.32, keep=0.35, twig=0.45, ranks=1, cool='cool'),
    'glow': dict(k=0.6, keep=0.85, twig=0.9, cool='cool'), 'dead': dict(k=0.3, reach=0.62, keep=0.5, twig=0.6, ranks=1, cool='dead'),
}


class Rng:
    """씨에서 나오는 수 0 ~ 1. r(a, b) = a ~ b"""

    def __init__(self, seed):
        self.s = (seed * 2654435761 + 1013904223) & 0xffffffff

    def __call__(self, a=0.0, b=1.0):
        s = self.s
        s ^= s << 13 & 0xffffffff
        s ^= s >> 17
        s ^= s << 5 & 0xffffffff
        self.s = s or 1
        return a + (b - a) * s / 4294967296

    def side(self):
        return 1 if self() < 0.5 else -1


# =====================================================================================================================
# 가닥

def jag(p, q, rough, r, seg=7.0, bow=0.0):
    """p 에서 q 까지의 꺾인 선: 곧은 마디가 날카롭게 이쪽저쪽으로 꺾인다. rough = 꺾이는 세기(0.3 이면 25도쯤), seg = 마디 하나의 길이쯤, bow = 가운데가 옆으로(가는 쪽의 왼편이 +) 휜 만큼(텍셀)"""
    (x0, y0), (x1, y1) = p, q
    n = math.hypot(x1 - x0, y1 - y0) or 1e-6
    ux, uy = (x1 - x0) / n, (y1 - y0) / n
    at, off, side, pts = 0.0, 0.0, r.side(), [(0.0, 0.0)]
    while at < n - seg * 0.6:
        ln = seg * (r(0.45, 1.0) if r() < 0.7 else r(1.0, 1.9))
        at += ln
        off += side * ln * rough * r(0.55, 1.9)
        side = -side if r() < 0.72 else side
        off *= 0.86                                             # 줄기에서 너무 멀어지지 않는다
        pts.append((min(at, n), off))
    last, span, end = pts[-1][1], pts[-1][0] / n, []
    for a, o in pts:
        t = a / n
        o += bow * 4 * t * (1 - t) - (last * max(0.0, t - 0.6) / (span - 0.6) if span > 0.6 else 0.0)
        end.append((x0 + ux * a + uy * o, y0 + uy * a - ux * o))
    if span < 1:
        end.append(None)
    end[-1] = (float(x1), float(y1))
    return end


def bent(p, q, r, big=46.0, seg=11.0, rough=0.30, wild=0.30):
    """긴 번개: 크게 꺾인 선의 마디마다 다시 잘게 꺾는다. big = 큰 마디의 길이쯤, wild = 크게 꺾이는 세기"""
    main = jag(p, q, wild, r, big)
    return [main[0]] + [c for a, b in zip(main, main[1:]) for c in jag(a, b, rough, r, seg)[1:]]


def ring(c, radius, a0, span, r, seg=7.0, rough=0.34, swell=0.0):
    """둥근 길을 따라 꺾인 선: 가운데 c, 반지름, 처음 각도(도, 위가 90), 도는 각도. swell = 끝으로 가며 바깥으로 벌어지는 몫"""
    n = max(3, round(abs(math.radians(span)) * radius / seg))
    out, side = [], r.side()
    for i in range(n + 1):
        t = i / n + (r(-0.3, 0.3) / n if 0 < i < n else 0)
        a, rr = math.radians(a0 + span * t), radius * (1 + swell * t) + (side * seg * rough * r(0.3, 1.5) if 0 < i < n else 0)
        side = -side if r() < 0.78 else side
        out.append((c[0] + rr * math.cos(a), c[1] - rr * math.sin(a)))
    return out


class Strand:
    """한 가닥: 꺾인 선, 뿌리와 끝의 굵기(2 = 흰 심이 두 텍셀, 0 = 테두리만 두 텍셀), 몇 번째 가지인가, 가늘어지기 시작하는 곳, 짧아질 때 남는 곳, 어미 가닥과 거기에서 뿌리의 자리(0 ~ 1). both = 두 끝이 모두 가늘고 가운데가 남는다"""

    def __init__(self, pts, w0=1.0, w1=0.0, rank=0, tip=0.35, both=False, stay='root', mother=None, root=0.0):
        self.pts, self.w0, self.w1, self.rank, self.tip, self.both, self.stay, self.mother, self.root = pts, w0, w1, rank, tip, both, 'mid' if both else stay, mother, root

    def width(self, t):
        """t = 0 뿌리 .. 1 끝"""
        if self.both:
            t = max(t, 1 - t)
        k = 1.0 if t < 1 - self.tip else (1 - t) / self.tip
        return self.w1 + (self.w0 - self.w1) * k

    def left(self, reach):
        """줄기의 남은 만큼이 reach 일 때 남아 있는 곳 (처음, 끝)"""
        return {'root': (0.0, reach), 'end': (1 - reach, 1.0), 'mid': (0.5 - reach / 2, 0.5 + reach / 2)}[self.stay]


def branch(st, r, at, long, spread=(22, 58), w=0.7, rough=0.34, side=0, seg=6.0, bow=0.0):
    """가닥 st 의 at(0 ~ 1) 자리에서 앞쪽으로 갈라져 나가는 가지. long = 길이(텍셀), side = 1 가는 쪽의 오른편 · -1 왼편 · 0 아무 쪽"""
    i = max(1, min(len(st.pts) - 2, round(at * (len(st.pts) - 1))))
    a, b = st.pts[max(0, i - 2)], st.pts[min(len(st.pts) - 1, i + 2)]
    d = math.atan2(b[1] - a[1], b[0] - a[0]) + math.radians(r(*spread)) * (side or r.side())
    p, t = st.pts[i], i / (len(st.pts) - 1)
    return Strand(jag(p, (p[0] + long * math.cos(d), p[1] + long * math.sin(d)), rough, r, seg, bow), st.width(t) * w, 0.0, st.rank + 1, 0.6, mother=st, root=t)


def grow(st, r, twigs=(), spurs=0, seg=6.0, spread=(22, 58), inner=0.12, outer=0.72):
    """가닥에 가지를 붙인다. twigs: ((자리, 길이, 쪽), …), spurs = 꺾인 데서 삐져나온 가시의 수"""
    out = [st]
    for at, long, side in twigs:
        t = branch(st, r, at, long, spread, side=side, seg=seg)
        out.append(t)
        if long > 22 and r() < 0.8:
            out.append(branch(t, r, r(0.35, 0.65), long * r(0.35, 0.55), w=0.7, seg=seg * 0.8))
    for _ in range(spurs):
        out.append(branch(st, r, r(inner, outer), r(5, 10), (35, 75), 0.55, 0.2, seg=4.5))
    return out


def bolt(p, q, r, w=1.0, rough=0.34, twigs=(), seg=7.0, bow=0.0, w1=0.0, tip=0.35, spurs=0, inner=0.12, spread=(22, 58)):
    """굵은 줄기와 그 가지들"""
    return grow(Strand(jag(p, q, rough, r, seg, bow), w, w1, 0, tip), r, twigs, spurs, max(4.5, seg * 0.85), spread, inner)


# =====================================================================================================================
# 그리기

def _halves(w):
    """굵기 -> (흰 심, 연보라, 테두리)의 반 너비(텍셀). 심과 연보라는 있으면 한 텍셀은 넘고, 테두리까지는 늘 두 텍셀은 넘는다"""
    core = max(0.5, 0.5 * w) if w >= 0.8 else 0.0
    return core, core + 0.35 if w > 1.4 else 0.5 if w > 0.25 else 0.0, 1.0 + 0.5 * w


def draw(strands, w, h, seed, k=1.0, drift=0.0, reach=1.0, keep=1.0, twig=1.0, ranks=9, up=False, cool='full'):
    """가닥들을 한 장에 그린다 -> 높이 x 너비 x 4 바이트. 텍셀의 가운데가 가닥에서 반 너비 안에 들면 칠한다"""
    r, deep = Rng(seed), np.full((3, h, w), -9.0)               # 겹마다: 반 너비 − 거리(가장 큰 것)
    left = {}                                                   # 가닥마다 남아 있는 곳: 어미의 그 자리가 꺼졌으면 가지도 꺼진다
    for st in strands:
        alive = r() <= keep
        if not st.rank:
            a, b = (0.0, reach) if up else st.left(reach)
        else:
            lo, hi = left.get(id(st.mother), (1, 0)) if st.mother else (0, 1)
            if st.rank > ranks or not alive or not lo <= st.root <= hi:
                continue
            a, b = st.left(twig) if st.both else (0.0, twig)
        left[id(st)] = a, b
        pts = [(x + r(-drift, drift), y + r(-drift, drift)) for x, y in st.pts] if drift else st.pts
        long = [math.dist(p, q) for p, q in zip(pts, pts[1:])]
        whole, gone = sum(long) or 1e-6, 0.0
        for p, q, ln in zip(pts, pts[1:], long):
            u0, u1, gone = max(gone / whole, a), min((gone + ln) / whole, b), gone + ln
            if u1 <= u0 or ln < 1e-6:
                continue
            n, start = max(1, math.ceil((u1 - u0) * whole / 3)), (gone - ln) / whole
            for i in range(n):                                  # 세 텍셀쯤마다 굵기가 바뀐다
                ua, ub = u0 + (u1 - u0) * i / n, u0 + (u1 - u0) * (i + 1) / n
                fa, fb = ((u - start) * whole / ln for u in (ua, ub))
                xa, ya, xb, yb = p[0] + (q[0] - p[0]) * fa, p[1] + (q[1] - p[1]) * fa, p[0] + (q[0] - p[0]) * fb, p[1] + (q[1] - p[1]) * fb
                mid = (ua + ub) / 2
                fat = st.width(mid) * k
                if b < 1 or a > 0:                              # 짧아진 끝도 가늘다
                    fat *= min(1.0, 0.35 + 2.5 * min(b - mid if b < 1 else 9, mid - a if a > 0 else 9))
                half = _halves(fat)
                x0, x1, y0, y1 = max(0, int(min(xa, xb) - half[2] - 1)), min(w, int(max(xa, xb) + half[2] + 2)), max(0, int(min(ya, yb) - half[2] - 1)), min(h, int(max(ya, yb) + half[2] + 2))
                if x0 >= x1 or y0 >= y1:
                    continue
                gx, gy = np.arange(x0, x1)[None, :] + 0.5 - xa, np.arange(y0, y1)[:, None] + 0.5 - ya
                dx, dy = xb - xa, yb - ya
                t = np.clip((gx * dx + gy * dy) / (dx * dx + dy * dy or 1e-9), 0, 1)
                d = np.hypot(gx - t * dx, gy - t * dy)
                for j, v in enumerate(half):
                    if v:
                        np.maximum(deep[j, y0:y1, x0:x1], v - d, out=deep[j, y0:y1, x0:x1])
    px, ramp = np.zeros((h, w), np.uint8), COOL[cool]
    for j, ink in ((2, RIM), (1, PALE), (0, CORE)):
        px[deep[j] >= 0] = ramp[ink]
    return INK[px]
