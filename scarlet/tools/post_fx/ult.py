"""홍련의 필살기(공간 참)가 거는 화면 효과 둘. 첫 베기에 화면이 유리처럼 갈라지고(ult_a), 둘째 베기에 그 조각들이 떨어져 나간다(ult_b).

ult_a 는 첫 베기 4틱 전, ult_b 는 둘째 베기 2틱 전에 건다(거는 틱과 빼는 길: mboss_scarlet/p1.py 의 build_ult, view/post/ult_*). 둘로 나눈 것은 둘째 베기에서
시계를 다시 맞추기 위해서다. ult_b 는 41틱에 그림을 그대로 내놓는다. ult_a 는 스스로 끝나지 않고 식은 금만 남긴 채 ult_b 를 기다린다(60틱이 넘으면 걷힌다).

금의 모양은 WEB 하나에서 나온다: 꺾인 줄들을 서로 만나는 자리에서 잘라 칸(조각)으로 나누고, 그 표를 그림 ult_net 으로, 칸의 번호와 금 둘레의 빛을 그림
ult_cell 로 셰이더에 준다. 표를 GLSL 의 상수로 적지 않는 것은, 번호로 찾아 읽는 큰 상수를 픽셀마다 통째로 베끼는 드라이버가 있기 때문이다. 자리는 모두
화면의 몫이다(왼쪽 위 0,0 · 오른쪽 아래 1,1): 화면의 비율이 달라도 금이 화면을 따라간다.
"""
import math
from pathlib import Path

ASP = 9 / 16                     # 거리를 잴 때의 화면 비율(높이 / 너비). 표는 화면의 몫이므로 셰이더는 제 화면의 비율로 다시 잰다
FRAME = 0.22                     # 화면 밖으로 이만큼(화면의 몫) 이어 그린다: 조각이 밀려나도 바깥 변이 보이지 않게
SNAP = 0.0045                    # 이보다 가까운 점은 한 점이다(화면 너비의 몫)
CENTRE = (0.53, 0.40)            # 깨지는 자리: 조각은 여기서 바깥으로 밀려난다
SIZE = (512, 288)                # 그림 ult_cell
TILES = (128, 72)                # 날아가는 조각을 찾아 두는 칸: 화면을 이만큼으로 나눠, 칸마다 거기 걸친 조각의 번호를 먼저 구한다(ult_tile.fsh)
GLOW = 0.022                     # 조각의 테 바깥으로 빛이 닿는 거리(너비의 몫)
SPAN = (-0.25, 1.5)              # 그림 ult_net 이 담는 자리의 처음과 너비. 한 자리는 12비트씩이다(너비 1920 에서 0.7 픽셀)
WIDEST, LONGEST = 0.016, 0.6     # 그림 ult_net 이 담는 가장 굵은 금, 칸의 가운데에서 가장 먼 점까지(너비의 몫)

# (굵기: 화면 너비의 몫, 꺾인 줄의 점들). 네 마디 (0.135,0.31) (0.405,0.435) (0.565,0.29) (0.89,0.72) 에서 뻗어 나간다. 화면 끝에 닿은 줄은 밖으로 이어진다
WEB = (
    (.010, ((.07, 0), (.075, .12), (.083, .36), (.115, .36), (.135, .31))),
    (.006, ((.075, .02), (.12, .19), (.135, .31))),
    (.012, ((.195, 0), (.172, .06), (.17, .15), (.155, .25), (.135, .31))),
    (.006, ((.13, 0), (.185, .06), (.24, .19), (.32, .3), (.405, .435))),
    (.008, ((.242, 0), (.242, .19))),
    (.003, ((.135, .31), (.19, .24), (.235, .18))),
    (.005, ((.135, .31), (.21, .33), (.315, .3))),
    (.004, ((.135, .31), (.25, .43), (.36, .53))),
    (.006, ((.135, .31), (.1, .37), (0, .43))),
    (.012, ((.135, .31), (.16, .5), (.16, .62), (.14, .85), (.13, 1))),
    (.004, ((.135, .31), (.19, .55), (.22, .73))),
    (.015, ((.135, .31), (.2, .47), (.27, .65), (.3, .8), (.33, 1))),
    (.005, ((.405, .435), (.36, .53), (.29, .66), (.22, .73), (.17, .86), (.08, .97))),
    (.004, ((0, .58), (.11, .63), (.16, .64))),
    (.003, ((.11, .64), (0, .76))),
    (.014, ((.075, .69), (.085, 1))),
    (.010, ((.275, 0), (.37, .29), (.405, .435))),
    (.005, ((.385, .31), (.47, .2), (.52, .16))),
    (.010, ((.405, .435), (.47, .42), (.545, .34), (.565, .29))),
    (.012, ((.46, .43), (.43, .62), (.37, .95), (.365, 1))),
    (.008, ((.475, .415), (.49, .45), (.5, .75), (.51, 1))),
    (.004, ((.565, .29), (.5, .15), (.45, 0))),
    (.005, ((.565, .29), (.6, .14), (.64, 0))),
    (.003, ((.6, .14), (.52, .07), (.47, .03))),
    (.006, ((.545, .34), (.545, .45), (.59, .66), (.625, 1))),
    (.004, ((.59, .66), (.66, .66), (.75, .72), (.835, .9))),
    (.010, ((.68, 0), (.72, .16), (.735, .25), (.78, .4), (.83, .53), (.88, .68), (.89, .72))),
    (.004, ((.72, .16), (.84, .15), (.89, .16))),
    (.007, ((.83, 0), (.865, .08), (.9, .17), (.935, .31), (1, .47))),
    (.007, ((.935, .31), (1, .28))),
    (.007, ((.75, .72), (.89, .72))),
    (.010, ((.89, .72), (.835, .9), (.8, 1))),
    (.010, ((.89, .72), (.93, .68), (1, .57))),
    (.006, ((.89, .72), (1, .76))),
    (.010, ((.89, .72), (.925, .86), (.925, 1))),
    (.006, ((.925, .86), (.96, .81), (1, .85))),
    # 큰 칸을 다시 나누는 가는 금
    (.003, ((.565, .29), (.65, .345), (.72, .35), (.768, .36))),
    (.003, ((.545, .45), (.63, .52), (.72, .49), (.806, .47))),
    (.0025, ((.768, .36), (.85, .37), (.935, .31))),
    (.003, ((.83, .53), (.91, .54), (.97, .46), (1, .47))),
    (.003, ((.5, .75), (.56, .80), (.605, .78))),
    (.003, ((.75, .72), (.70, .84), (.69, 1))),
    (.0025, ((.324, .15), (.40, .13), (.5, .15))),
    (.0025, ((.52, .07), (.545, 0))),
    (.003, ((.43, .62), (.36, .70), (.295, .77))),
    (.003, ((.17, .86), (.23, .91), (.315, .90))),
    (.0025, ((.63, .52), (.655, .60), (.66, .66))),
    (.0025, ((.9, .17), (.96, .13), (1, .14))),
    (.003, ((0, .16), (.04, .20), (.078, .21))),
    (.0025, ((.835, .9), (.88, .94), (.925, .93))),
)


def _outward(p, q):
    """q 에서 p 로 온 줄을 그 방향으로 FRAME 의 테까지 잇는다"""
    d = (p[0] - q[0], p[1] - q[1])
    t = min(((1 + FRAME if v > 0 else -FRAME) - a) / v for a, v in zip(p, d) if abs(v) > 1e-9)
    return p[0] + d[0] * t, p[1] + d[1] * t


def _segments():
    """[(a, b, 굵기)]: 거리를 잴 수 있는 자리(너비의 몫). 화면 끝에 닿은 끝은 밖으로 이어지고, 테의 네 변이 더해진다"""
    out = []
    for w, pts in WEB:
        pts = list(pts)
        for e, n in ((0, 1), (-1, -2)):
            if min(*pts[e], 1 - pts[e][0], 1 - pts[e][1]) < 1e-6:
                pts[e] = _outward(pts[e], pts[n])
        out += [(a, b, w) for a, b in zip(pts, pts[1:])]
    box = [(-FRAME, -FRAME), (1 + FRAME, -FRAME), (1 + FRAME, 1 + FRAME), (-FRAME, 1 + FRAME)]
    out += [(a, b, 0.0) for a, b in zip(box, box[1:] + box[:1])]
    return [((a[0], a[1] * ASP), (b[0], b[1] * ASP), w) for a, b, w in out]


def _net():
    """(점들, {(점, 점): 굵기}): 줄들을 만나는 자리마다 자른 그물"""
    segs = _segments()
    cut = [[(0.0, a), (1.0, b)] for a, b, _ in segs]
    for i, (a, b, _) in enumerate(segs):
        ux, uy = b[0] - a[0], b[1] - a[1]
        n = math.hypot(ux, uy)
        for j, (c, d, _) in enumerate(segs):
            if i == j:
                continue
            for p in (c, d):                                             # 다른 줄의 끝이 이 줄에 닿는다
                t = ((p[0] - a[0]) * ux + (p[1] - a[1]) * uy) / (n * n)
                if 0 < t < 1 and abs((p[0] - a[0]) * uy - (p[1] - a[1]) * ux) / n < 2.5 * SNAP:
                    cut[i].append((t, p))
            vx, vy = d[0] - c[0], d[1] - c[1]
            k = ux * vy - uy * vx
            if j > i and abs(k) > 1e-12:
                t, u = ((c[0] - a[0]) * vy - (c[1] - a[1]) * vx) / k, ((c[0] - a[0]) * uy - (c[1] - a[1]) * ux) / k
                if 0 <= t <= 1 and 0 <= u <= 1:
                    p = (a[0] + t * ux, a[1] + t * uy)
                    cut[i].append((t, p))
                    cut[j].append((u, p))
    pts, edges = [], {}

    def node(p):
        for i, q in enumerate(pts):
            if math.dist(p, q) < SNAP:
                return i
        pts.append(p)
        return len(pts) - 1
    for (_, _, w), c in zip(segs, cut):
        ids = [node(p) for _, p in sorted(c, key=lambda x: x[0])]
        for i, j in zip(ids, ids[1:]):
            if i != j:
                e = (min(i, j), max(i, j))
                edges[e] = max(edges.get(e, 0.0), w)
    return pts, edges


def cells():
    """[[(x, y, 이 점에서 다음 점까지의 굵기), ...], ...]: 화면에 걸친 칸들(너비의 몫, 한 방향으로 돈다), 깨지는 자리에서 가까운 것부터"""
    pts, edges = _net()
    adj = {}
    for i, j in edges:
        adj.setdefault(i, set()).add(j)
        adj.setdefault(j, set()).add(i)
    loose = [i for i in adj if len(adj[i]) == 1]
    while loose:                                                         # 어디에도 닿지 않은 끝은 칸을 나누지 않는다
        for i in loose:
            for j in adj.pop(i, ()):
                adj[j].discard(i)
        loose = [i for i in adj if len(adj[i]) == 1]
    turn = {i: sorted(a, key=lambda j: math.atan2(pts[j][1] - pts[i][1], pts[j][0] - pts[i][0])) for i, a in adj.items()}
    seen, out = set(), []
    for i in adj:
        for j in adj[i]:
            f, a, b = [], i, j
            while (a, b) not in seen:                                    # 한 변을 따라가다 마디마다 가장 가까운 변으로 꺾으면 칸 하나를 돈다
                seen.add((a, b))
                f.append((*pts[a], edges[min(a, b), max(a, b)]))
                a, b = b, turn[b][turn[b].index(a) - 1]
            area = sum(p[0] * q[1] - q[0] * p[1] for p, q in zip(f, f[1:] + f[:1])) / 2
            xs, ys = [p[0] for p in f] or [9], [p[1] for p in f] or [9]
            if area > 3e-4 and min(xs) < 1 and max(xs) > 0 and min(ys) < ASP and max(ys) > 0:
                out.append(f)
    cx, cy = CENTRE[0], CENTRE[1] * ASP
    return sorted(out, key=lambda f: min(math.hypot(p[0] - cx, p[1] - cy) for p in f) + 0.3 * math.hypot(*_middle(f, cx, cy)))


def _middle(f, cx=0.0, cy=0.0):
    n = len(f)
    return sum(p[0] for p in f) / n - cx, sum(p[1] for p in f) / n - cy


def glsl():
    """세 셰이더의 앞에 놓이는 수"""
    return '\n'.join((f'const int N = {len(cells())};  // how many cells the web has (tools/post_fx/ult.py)', f'const vec2 O = vec2({CENTRE[0]:.4f},{CENTRE[1]:.4f});  // where the glass is struck',
                      f'const ivec2 TILES = ivec2({TILES[0]},{TILES[1]});', f'const float GLOW = {GLOW:.4f};', f'const vec4 NET = vec4({SPAN[0]:.4f},{SPAN[1]:.4f},{WIDEST:.4f},{LONGEST:.4f});  // what the picture ult_net holds', ''))


def paint_net():
    """그림 ult_net: 한 줄이 칸 하나. 첫 점 = 칸의 가운데(RGB)와 그것을 둘러싼 원(A), 둘째 = 점의 수(R), 그다음부터 점(RGB)과 이 점에서 다음 점까지의 굵기(A).
    자리는 x 12비트 · y 12비트, A 는 255 에서 뺀 수다(0 이 되지 않는다: 투명한 점의 색을 버리는 도구가 있다)"""
    import numpy as np
    from PIL import Image
    f = cells()
    b = np.zeros((len(f), 2 + max(map(len, f)), 4), np.uint8)
    b[..., 3] = 255

    def place(x, y, a):
        x, y = (round((v - SPAN[0]) / SPAN[1] * 4095) for v in (x, y / ASP))
        assert 0 <= x < 4096 and 0 <= y < 4096 and 0 <= a <= 240
        return x >> 4, (x & 15) << 4 | y >> 8, y & 255, 255 - a
    for i, p in enumerate(f):
        mx, my = _middle(p)
        b[i, 0] = place(mx, my, math.ceil(max(math.hypot(q[0] - mx, q[1] - my) for q in p) / LONGEST * 240))
        b[i, 1, 0] = len(p)
        for j, q in enumerate(p):
            b[i, 2 + j] = place(q[0], q[1], round(q[2] / WIDEST * 240))
    return Image.fromarray(b, 'RGBA')


def paint_cell():
    """그림 ult_cell: R 칸의 번호 · G 금 바로 둘레의 빛 · B 넓게 번진 빛"""
    import numpy as np
    from PIL import Image
    w, h = SIZE
    y, x = np.mgrid[0:h, 0:w]
    x, y = (x + 0.5) / w, (y + 0.5) / h * ASP
    ident, near, wide = np.zeros((h, w), np.uint8), np.zeros((h, w)), np.zeros((h, w))
    for n, f in enumerate(cells()):
        inside = np.zeros((h, w), bool)
        for (ax, ay, _), (bx, by, _) in zip(f, f[1:] + f[:1]):
            if ay != by:
                inside ^= ((ay > y) != (by > y)) & (x < (bx - ax) * (y - ay) / (by - ay) + ax)
        ident[inside] = n
    pts, edges = _net()
    for (i, j), g in edges.items():
        if g:
            (ax, ay), (bx, by) = pts[i], pts[j]
            ux, uy = bx - ax, by - ay
            t = np.clip(((x - ax) * ux + (y - ay) * uy) / (ux * ux + uy * uy), 0, 1)
            d = np.hypot(x - ax - t * ux, y - ay - t * uy)
            near = np.maximum(near, g / 0.015 * np.exp(-d / 0.012))
            wide = 1 - (1 - wide) * (1 - 0.8 * (g / 0.015) * np.exp(-(d / 0.05) ** 2))
    b = np.stack((ident, *(np.round(255 * np.clip(v, 0, 1)).astype(np.uint8) for v in (near, wide)), np.full((h, w), 255, np.uint8)), -1)
    return Image.fromarray(b, 'RGBA')


def head():
    """세 셰이더의 앞에 놓이는 글: 수와 ult.glsl"""
    return glsl() + (Path(__file__).with_name('ult.glsl')).read_text(encoding='utf-8')


EFFECTS = {
    'ult_a': dict(clock=20, catch=20, tex={'Cell': 'ult_cell', 'Net': 'ult_net'}, head=head, note='공간 참의 첫 베기: 4틱 뒤에 하얘졌다가 화면이 유리처럼 갈라진 채 식는다'),
    'ult_b': dict(depth=True, clock=20, catch=20, tex={'Cell': 'ult_cell', 'Net': 'ult_net'}, head=head, pre=[dict(frag='ult_tile', out='tile', size=(4 * TILES[0], TILES[1]))], more={'Tile': 'tile'}, note='공간 참의 둘째 베기: 2틱 뒤에 하얘졌다가 갈라진 조각들이 떨어져 나간다. 41틱에 끝'),
}
TEXTURES = {'ult_cell': paint_cell, 'ult_net': paint_net}

if __name__ == '__main__':
    f = cells()
    print(len(f), 'cells', sum(map(len, f)), 'points, at most', max(map(len, f)))
