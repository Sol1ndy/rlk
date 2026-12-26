"""라이덴의 창이 지나온 자리(궤적). 모듈의 생성기가 읽어 패턴의 틱마다 명령을 얻는다. 읽어 들여도 아무 파일도 쓰지 않는다. 다른 파일은 api.py 하나만 쓴다.

    trail.swing(clip, event)            한 타의 궤적 {틱: [명령]}: 날이 빨라질 때부터 흘러 나간 끝까지. 얇은 막(글자)과 그 바깥 테두리를 뒤따르는 번개(아이템)
    trail.lines(clip, t0, t1)           t0 틱에서 t1 틱까지 날이 지나간 길의 막만 {틱: [명령]}
      end='blade' | 'butt' 어느 끝의 것인가, air=True 찌르기(날 둘레의 짧은 바람 줄), last = 이 틱까지는 모두 사라진다
    trail.roll(clip, event)             타격 때 치는 끝이 가는 쪽(도, 정수): 효과 cut · slash 의 {a}
    틱은 클립의 틱이다. 명령은 몸의 발밑에서 몸이 보는 쪽으로, 그 틱의 걸음 뒤에 부른다(`at @s`). 창의 자리 표(api.track())가 없으면 {} 를 준다.

규칙 (사용자: 「이미 지나온 경로를 표시하라는 거야」)
- s 틱에 펴는 조각은 s−1 틱에서 s 틱까지 날이 쓸고 지나간 자리다: s 틱에 화면의 날은 s 의 자세이고 그 틱 동안 s+1 의 자세로 간다(리그: a 틱에 보낸 n 틱짜리 키는 a+n 에 닿는다).
  그래서 조각의 머리는 날에 닿아 있거나 날의 뒤에 있다. 앞서는 일은 없다. 나온 조각은 세상에 멈춰 서 있고 몸은 가던 길을 간다.
- 조각은 펴기 LEAD 틱 앞에 글자 없이 불러 둔다(처음 본 디스플레이는 클라이언트의 첫 틱이 지나야 그려진다). 펴기 LATE 틱 앞에 몸의 그때 자리로 옮긴다(부품은 몸을 한 틱 늦게 따라간다).
- 틱과 틱 사이의 길은 세 번 굽는 곡선으로 잇는다: 곧은 선으로 이으면 틱마다 모가 난다.
- 자루 전체가 아니라 끝에서 DEPTH 칸까지만 그린다. 바깥 테두리의 밝은 줄과, 안으로 갈수록 드물고 옅어지는 보랏빛 결. 자루 끝의 것은 더 어둡고 좁다. 찌르기는 날의 양옆에 남는 짧은 줄 몇 가닥이다.
- 진하기는 조각마다 다르다: 휘두름이 시작하는 곳은 실처럼 가늘고, 날이 빠를수록 진하다. 0.1 보다 옅은 텍셀은 그려지지 않으므로 옅은 조각은 저절로 좁다.
  그래서 한 번의 휘두름이 날에서 가장 넓고 꼬리에서 가늘어지는 한 줄기로 보인다.
- 펴는 일은 명령 하나다: 글자가 나타나면서 그 진하기에서 DUR 틱에 걸쳐 스러지기 시작한다. 둘로 나누면(펴고, 다음 틱에 옅어지기) 화면이 느린 컴퓨터에서 두 명령이 한 번에 와서 어긋난다.
- 불투명도는 0 ~ 127 만 쓴다: 128 이 넘는 값은 음수라 사이를 잇지 못한다. 모자라는 진하기는 같은 자리에 겹친 두 글자(막과 테두리)가 채운다.
- 번개는 끝이 간 길을 길이가 같은 마디로 나누어, 날이 마디를 다 지난 다음 틱에 하나씩 핀다. 언제나 카메라를 마주 보고 가지는 바깥으로 튄다. 타격 뒤 GONE 틱 안에 가지부터 꺼진다.
- 타와 타 사이가 api.GROUP 보다 짧으면 두 휘두름은 날이 가장 느린 틱에서 나뉘고, 앞 타의 것은 타격 뒤 GONE_IN 틱이면 아무것도 없다: 다음 날이 올 때 화면이 비어 있다.
- 몸이 달려 지나가는 타(api.DASH)는 몸이 간 만큼을 길에 더한다. 몸이 보이지 않는 동안(b ~ a)의 자세는 길이 아니다.
- 라이덴은 카메라의 줄에서 비켜서 있다(앞에 설 때 25 ~ 40도, 옆으로 순간이동한 뒤 80도). 화면의 왼쪽인지 오른쪽인지를 휘두름의 첫 틱에 재어(LOOK) 그쪽의 카메라를 보게 놓은 조각만 부른다. 두 쪽이 같은 것은 한 줄이다.
- 나온 뒤의 나이는 패턴의 틱이 아니라 효과의 시계(fx/e/world)가 센다: 패턴이 어디에서 끊겨도 저절로 사라진다.
- 퍼펙트로 막혀 세계가 멈춘 타의 궤적은 그 시계가 그 틱에 거둔다: 창은 튕겨 났고, 접점의 빛은 옅은 막을 단단한 것처럼 비춘다.

막의 그림은 글꼴 rlk:mboss_rd 의 글자다(tools/build_raiden_fx.py 가 그린다). 글자는 한쪽에서만 보이므로 카메라 쪽을 보게 놓는다. 가로 베기처럼 지나간 면이 카메라를 옆으로 스치면
면은 선으로만 보인다: 그런 조각에는 끝이 간 길을 따라 면에 수직으로 선 좁은 띠(wall)를 하나 더 놓는다. 번개의 그림은 아이템 rlk:mboss_rd/edge · dart 다(tools/raiden_fx/bolts.py).
"""
import math
import re

try:
    from . import api
except ImportError:                      # 혼자 돌릴 때
    import api

# --- 생김새와 시간 -------------------------------------------------------------------------------------------------------------
LATE = 1                                 # 펴기 이만큼 앞에 몸의 자리로 옮긴다
LEAD = 2                                 # 펴기 이만큼 앞에 글자 없이 불러 둔다
BACK, ON = 5, 4                          # 타격 앞뒤로 볼 틱의 한도
V_ON, V_OFF, V_FULL = 0.34, 0.30, 1.50   # 끝의 빠르기(칸/틱): 휘두름이 시작하는, 끝나는, 가장 진해지는 값(그보다 느린 휘두름과 찌르기는 제 가장 빠른 틱의 BEST 에서)
BEST = 0.85
RAMP, RAMP_MAX = 0.60, 2.6               # 꼬리: 타격까지 끝이 간 거리의 이 몫(또는 이 칸수)에 걸쳐 가장 진해진다
WEAK = 0.12                              # 이보다 옅은 조각은 놓지 않는다(테두리의 줄도 그려지지 않는다)
DEPTH = {'blade': 1.10, 'butt': 0.50}    # 끝에서 안쪽으로 그리는 깊이(칸)
SHARE = {'blade': (0.30, 0.42, 0.60), 'butt': (0.30,)}      # 부채꼴 그림이 덮는 몫(도는 점에서 끝까지의 길이 가운데): 그림의 가짓수
ARCS = (8, 20)                           # 부채꼴 그림이 굽은 정도(도): 조각의 각도에 가까운 것을 쓴다
R_MIN, R_MAX = 0.8, 6.5                  # 부채꼴로 놓을 수 있는 반지름. 밖이면 나란한 띠로 놓는다
ARC, STEP = 21.0, 1.30                   # 조각 하나의 각도(도)와 끝이 간 거리(칸)의 한도
MAX_TICK, MAX_ALL = 4, 22                # 한 틱의 조각, 한 타의 막의 한도
MIN_WAY = 0.10                           # 끝이 이보다 덜 간 틱에는 남기지 않는다
AIR_W = 0.38                             # 찌르기의 바람 줄이 벌어진 너비(날이 그 사이에 있다)
DUR = 5                                  # 펴고 나서 이만큼에 걸쳐 스러진다
GONE, GONE_IN = 9, 5                     # 타격 뒤 이만큼이면 막이 없다: 묶음의 마지막 타, 곧 다음 타가 오는 타
VOLT, VOLT_IN = 6, 4                     # 테두리의 번개는 이만큼
FULL, CLEAR = 127, 26                    # 불투명도(0 ~ 255)의 처음과 끝: 26 보다 옅으면 그려지지 않는다
LIFE = LATE + DUR + 1                    # 몸의 자리로 옮기는 틱에 적는 점수(효과의 시계가 그 틱의 끝부터 하나씩 줄이고, 0 이면 치운다)
SPARE = 60                               # 아직 나오지 않은 조각의 점수(fx/e/world 가 몇 틱 뒤에 치운다)
EYE = (3.5, 2.7)                         # 카메라: 아바타의 등 뒤로, 바닥 위로(칸)
AHEAD = {'drop': api.DROP['land'], 'wave': 8.5}      # 타격 때 아바타까지의 거리(칸). 없으면 LUNGE_STOP
ASIDE = {'front': 32, 'side': 80, 'mid': 26, 'far': 20, 'lane': 42, 'stop': 18, 'above': 8}      # 그 자리(api.SPOTS)에 선 라이덴이 카메라의 줄에서 비켜서 있는 각도(도)
EDGE = 0.34                              # 카메라를 이보다 덜 마주 보는 조각에는 띠를 세운다
WALL = {'blade': 0.21, 'butt': 0.12}     # 그 띠의 너비(칸): 굵은 가닥 하나와 끊긴 가는 가닥 둘이 든다
CARD = {'edge': (132 / 60, 4 / 60), 'dart': (105 / 48, 0.0)}       # 번개 그림에서 줄기의 길이, 줄기가 가운데보다 아래에 있는 만큼(칸)
SPAN, KMAX = 1.9, 1.30                   # 번개 한 마디의 길이쯤(칸), 그림을 키우는 한도

# --- 글자: 이름 -> 코드 ------------------------------------------------------------------------------------------------------------
KINDS = tuple(f'fan{int(s * 100)}_{a}' for s in SHARE['blade'] for a in ARCS) + ('strip', 'wall', *(f'butt_fan30_{a}' for a in ARCS), 'butt_strip', 'butt_wall', 'air')
CP0 = 0xE000
RIMS = tuple(f'rim_{k}' for k in KINDS if 'fan' in k or 'strip' in k)      # 막 위에 겹치는 테두리. 나머지(줄로 된 그림)는 제 그림을 두 번 겹친다
CP = {k: CP0 + i for i, k in enumerate(KINDS + RIMS)}
GAP = 0xE0FF                             # 한 글자만큼 되돌아가는 빈칸
PX = 128                                 # 글자의 높이(글꼴의 단위). 40 단위 = 1칸
UNIT = PX / 40
BACKSTEP = -(PX + 1)                     # 글자의 걸음은 너비에 1 을 더한 것이다
FX, TR = api.TAGS['fx'], api.TAGS['trail']
NEW, AT = f'{api.TAG}new', f'{api.TAG}t'
FV, BT = f'{api.TAG}fv', f'{api.TAG}b'   # 번개 한 장(시계가 나이를 세는 것: tools/raiden_fx/bolts.py 의 CARD), 이 틱에 부른 번개
SIDE = '#rdfS tmp'                       # 1 = 라이덴이 화면의 오른쪽에 있다(카메라는 그녀의 왼쪽), 0 = 왼쪽
LOOK = [f'scoreboard players set {SIDE} 0',      # 그녀에게서 아바타 쪽으로 10칸, 화면의 오른쪽으로 10칸 간 자리가 그녀에게서 10√2칸 안이면 오른쪽이다
        f'execute facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^10 rotated as @a[tag=player,limit=1] rotated ~90 0 positioned ^ ^ ^10 if entity @s[distance=..14.142] run scoreboard players set {SIDE} 1']
BORN = f'function {api.NS}fx/e/tr'       # 방금 부른 조각에 점수를 주고 시계를 돌린다
CLOCK = f'schedule function {api.NS}fx/e/world 1t replace'


# --- 벡터와 회전 (x, y, z, w) ----------------------------------------------------------------------------------------------------
def sub(a, b): return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
def add(a, b): return (a[0] + b[0], a[1] + b[1], a[2] + b[2])
def mul(a, k): return (a[0] * k, a[1] * k, a[2] * k)
def dot(a, b): return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
def cross(a, b): return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
def norm(a): return math.sqrt(dot(a, a))
def lerp(a, b, u): return tuple(x + (y - x) * u for x, y in zip(a, b))


def unit(a):
    n = norm(a)
    return mul(a, 1 / n) if n > 1e-9 else (0.0, 0.0, 1.0)


def angle(a, b):
    return math.degrees(math.acos(max(-1.0, min(1.0, dot(unit(a), unit(b))))))


def qmul(a, b):
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return (aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz)


def quat(x, y, z):
    """세 기둥이 x, y, z 인 회전(서로 수직인 오른손 틀)"""
    t = x[0] + y[1] + z[2]
    if t > 0:
        s = math.sqrt(t + 1) * 2
        return ((y[2] - z[1]) / s, (z[0] - x[2]) / s, (x[1] - y[0]) / s, s / 4)
    if x[0] > y[1] and x[0] > z[2]:
        s = math.sqrt(1 + x[0] - y[1] - z[2]) * 2
        return (s / 4, (y[0] + x[1]) / s, (z[0] + x[2]) / s, (y[2] - z[1]) / s)
    if y[1] > z[2]:
        s = math.sqrt(1 + y[1] - x[0] - z[2]) * 2
        return ((y[0] + x[1]) / s, s / 4, (z[1] + y[2]) / s, (z[0] - x[2]) / s)
    s = math.sqrt(1 + z[2] - x[0] - y[1]) * 2
    return ((z[0] + x[2]) / s, (z[1] + y[2]) / s, s / 4, (x[1] - y[0]) / s)


# --- 화면에 보이는 창 ------------------------------------------------------------------------------------------------------------
_SRC = [None]                            # 시험: 진짜 표 대신 쓸 표


def use(track):
    """자리 표를 바꿔 끼운다(시험). None = 파일의 것"""
    _SRC[0] = track


def clip_track(clip):
    t = _SRC[0] or api.track()
    return (t or {}).get('clips', {}).get(clip)


class Way:
    """한 클립에서 창의 한 끝이 가는 길. at(u) = (안쪽, 끝): 틱의 자세를 모두 지나는 매끄러운 곡선(틱마다 앞뒤 자세가 빠르기를 정한다). 안쪽에서 끝까지의 길이는 그대로다
    run = (틱, 칸): 그 틱의 앞 api.DASH ticks 틱 동안 몸이 앞으로 이만큼 달린다. 그때의 자리는 달린 만큼 앞이다(go)"""

    def __init__(self, tr, end='blade', run=None):
        self.tr, self.n, self.f0, self.run = tr, len(tr['tip']) - 1, int(tr.get('f0', 0)), run
        self.a, self.b = ('butt', 'base') if end == 'butt' else ('tip', 'base')

    def go(self, u):
        """u 틱의 화면에서 몸이 달려 나간 거리"""
        if not self.run:
            return 0.0
        h, far = self.run
        return far * min(1.0, max(0.0, 1 + (u - h) / api.DASH['ticks']))

    def _curve(self, key, i, f):
        p = self.tr[key]
        p0, p1 = tuple(p[i]), tuple(p[i + 1])
        m0 = mul(sub(p1, p[i - 1]), 0.5) if i > 0 else sub(p1, p0)
        m1 = mul(sub(p[i + 2], p0), 0.5) if i + 2 <= self.n else sub(p1, p0)
        f2, f3 = f * f, f * f * f
        return tuple((2 * f3 - 3 * f2 + 1) * a + (f3 - 2 * f2 + f) * b + (3 * f2 - 2 * f3) * c + (f3 - f2) * d for a, b, c, d in zip(p0, m0, p1, m1))

    def at(self, u):
        u = min(max(u, 0.0), self.n)
        i = min(int(math.floor(u + 1e-9)), self.n)
        f, far = u - i, (0.0, 0.0, self.go(u))
        ends = [tuple(self.tr[k][i]) for k in (self.b, self.a)]
        if f < 1e-6 or i >= self.n:
            return [add(p, far) for p in ends]
        inner, tip = self._curve(self.b, i, f), self._curve(self.a, i, f)
        return [add(inner, far), add(add(inner, mul(unit(sub(tip, inner)), math.dist(*ends))), far)]

    def speed(self, i):
        """i−1 틱에서 i 틱까지 끝이 간 거리(몸이 달린 것은 빼고)"""
        return math.dist(self.tr[self.a][i - 1], self.tr[self.a][i]) if 1 <= i <= self.n else 0.0

    def pace(self, u):
        """u 틱의 빠르기: 틱의 가운데에서 잰 값 사이를 잇는다"""
        i = int(math.floor(u + 0.5))
        f = u + 0.5 - i
        return self.speed(i) * (1 - f) + self.speed(i + 1) * f if 1 <= i else self.speed(1)


# --- 조각: 한 틱에 쓸고 지나간 면 --------------------------------------------------------------------------------------------------
def smooth(a, b, x):
    t = min(1.0, max(0.0, (x - a) / (b - a)))
    return t * t * (3 - 2 * t)


def _pivot(p, q):
    """두 날의 선이 가장 가까워지는 점(그 사이의 가운데). 나란하면 None"""
    (ba, ta), (bb, tb) = p, q
    da, db, w = unit(sub(ta, ba)), unit(sub(tb, bb)), sub(ba, bb)
    c, d, e = dot(da, db), dot(da, w), dot(db, w)
    den = 1 - c * c
    if den < 6e-4:
        return None
    o = lerp(add(ba, mul(da, (c * e - d) / den)), add(bb, mul(db, (e - c * d) / den)), 0.5)
    return o if dot(sub(ta, o), da) > 0 and dot(sub(tb, o), db) > 0 else None


def _face(c, x, y, eye):
    """(x 또는 −x, 카메라를 마주 보는 만큼 0..1): 글자의 앞은 x × y 쪽이다"""
    n = dot(unit(cross(x, y)), unit(sub(eye, c)))
    return (x, n) if n >= 0 else (mul(x, -1), -n)


def card(c, x, y):
    """그림의 너비가 x, 높이가 y, 가운데가 c 에 오게 글자를 놓는 (translation, left_rotation, scale, right_rotation)"""
    n, e1 = unit(cross(x, y)), unit(x)
    e2 = cross(n, e1)
    a, b, d = norm(x) / UNIT, dot(y, e1) / UNIT, dot(y, e2) / UNIT                   # [[a, b], [0, d]] = 돌리고 · 늘이고 · 돌리기
    e, f, g, h = (a + d) / 2, (a - d) / 2, b / 2, -b / 2
    q, r = math.hypot(e, h), math.hypot(f, g)
    a1, a2 = math.atan2(g, f), math.atan2(h, e)
    ph, th = (a2 + a1) / 2, (a2 - a1) / 2
    rz = lambda v: (0.0, 0.0, math.sin(v / 2), math.cos(v / 2))
    return sub(c, mul(x, 0.5 / PX)), qmul(quat(e1, e2, n), rz(ph)), (q + r, q - r, 1.0), rz(th)


def _cuts(way, u0, u1, arc):
    """u0 틱에서 u1 틱까지를 나눈 소수의 틱"""
    p, q = way.at(u0), way.at(u1)
    n = max(math.ceil(angle(sub(p[1], p[0]), sub(q[1], q[0])) / arc - 1e-6), math.ceil(math.dist(p[1], q[1]) / STEP - 1e-6), 1)
    n = min(n, MAX_TICK)
    return [u0 + (u1 - u0) * k / n for k in range(n + 1)]


def _strength(way, a, h):
    """u 틱에 지나간 조각의 진하기 0 ~ 1: 꼬리(a 틱부터)에서 타격(h 틱)으로 가며, 그리고 날이 빠를수록 진하다"""
    vs = [way.speed(i) for i in range(a + 1, h + 1)] or [1.0]
    ramp, full = min(sum(vs) * RAMP, RAMP_MAX), min(V_FULL, max(vs) * BEST)

    def at(u):
        i = int(math.floor(u + 1e-9))
        gone = sum(way.speed(k) for k in range(a + 1, i + 1)) + (u - i) * way.speed(i + 1)
        return smooth(-0.12 * ramp, ramp, gone) * (0.10 + 0.90 * smooth(0.15 * full, full, way.pace(u)))
    return at


def _share(way, a, b, end):
    """이 휘두름에 맞는 부채꼴의 몫: 깊이가 DEPTH 에 가장 가까운 것 하나(조각마다 바꾸면 줄이 어긋난다)"""
    rs = []
    for i in range(a, b + 1):
        p, q = way.at(i - 1), way.at(i)
        o = _pivot(p, q)
        if o and R_MIN < norm(sub(q[1], o)) < R_MAX:
            rs.append(norm(sub(q[1], o)))
    r = sorted(rs)[len(rs) // 2] if rs else 3.0
    return min(SHARE[end], key=lambda s: abs(s * r - DEPTH[end]))


def sweep(way, u0, u1, end, share, arc=ARC):
    """u0 틱에서 u1 틱까지의 조각: [(그림, 가운데, 너비, 높이, 그 가운데의 틱)]"""
    out, us = [], _cuts(way, u0, u1, arc)
    pre = 'butt_' if end == 'butt' else ''
    for ua, ub in zip(us, us[1:]):
        p, q = way.at(ua), way.at(ub)
        ta, tb = p[1], q[1]
        x, m = sub(tb, ta), lerp(ta, tb, 0.5)
        o = _pivot(p, q)
        r = norm(sub(tb, o)) if o else 0.0
        if o and R_MIN < r < R_MAX:                    # 바깥 가장자리는 활처럼 굽었다: 그림의 위가 활의 가운데, 두 귀가 ta 와 tb 다
            turn = 2 * math.degrees(math.asin(min(1.0, norm(x) / 2 / r)))
            k = min(ARCS, key=lambda a: abs(a - turn))
            up = unit(sub(m, o))
            top = add(m, mul(up, r * (1 - math.cos(math.radians(k / 2)))))
            y, kind = mul(up, r * share), f'{pre}fan{int(share * 100)}_{k}'
        else:
            top, y, kind = m, mul(unit(add(unit(sub(ta, p[0])), unit(sub(tb, q[0])))), DEPTH[end]), f'{pre}strip'
        if norm(cross(x, unit(y))) < 0.03:             # 제 길을 따라 미끄러졌다: 지나간 면이 없다
            continue
        out.append((kind, sub(top, mul(y, 0.5)), x, y, (ua + ub) / 2))
    return out


def breath(way, u0, u1, eye):
    """찌르기: u0 틱에서 u1 틱까지 날 끝이 나아간 길의 양옆에 남는 줄"""
    ta, tb = way.at(u0)[1], way.at(u1)[1]
    x, m = sub(tb, ta), lerp(ta, tb, 0.5)
    if dot(x, sub(tb, way.at(u1)[0])) <= 0 or norm(x) < MIN_WAY:       # 뒤로 빼는 창은 남기지 않는다
        return []
    return [('air', m, x, mul(_side(m, unit(x), eye), AIR_W), (u0 + u1) / 2)]


def _side(m, w, eye, out=None):
    """길 w 에 수직이면서 m 에서 카메라를 가장 마주 보는 면의 옆쪽(out 이 있으면 그쪽)"""
    to = unit(sub(eye, m))
    n = sub(to, mul(w, dot(to, w)))
    y = cross(unit(n if norm(n) > 0.05 else cross(w, (1.0, 0.0, 0.0))), w)
    return mul(y, -1) if out and dot(y, out) < 0 else y


def eyes(clip, hit, way):
    """타격 hit 때의 두 카메라 (라이덴이 화면의 왼쪽일 때, 오른쪽일 때): 틱 -> 그 틱의 몸의 틀에서 본 카메라의 자리. 비켜선 각도는 그 앞에 마지막으로 순간이동한 자리의 것이다"""
    evs = api.CLIPS[clip][2]
    spots = [k for t, k in sorted((evs[b], k) for b, k in api.BLINKS.get(clip, {}).items()) if t < hit] or [p.pre for p in api.PATTERNS if p.clip == clip and p.pre]
    a = math.radians(ASIDE[spots[-1] if spots else 'front'])
    ahead = lambda u: api.DASH['stop'] + way.run[1] - way.go(u) if way.run else AHEAD.get(clip, api.LUNGE_STOP)      # noqa: E731
    return [lambda u, k=k: (k * EYE[0] * math.sin(a), EYE[1], ahead(u) + EYE[0] * math.cos(a)) for k in (-1, 1)]


# --- 명령 ------------------------------------------------------------------------------------------------------------------------
def pick(left, right):
    """두 쪽의 줄을 한 벌로: 같은 것은 한 번, 다른 것은 그 쪽일 때만"""
    return [x for x in left if x in right] + [f'execute if score {SIDE} matches {k} run {x}' for k, a, b in ((0, left, right), (1, right, left)) for x in a if x not in b]


def num(v):
    s = f'{v:.4f}'.rstrip('0').rstrip('.')
    return '0' if s in ('-0', '') else s


def _fl(v):
    return '[' + ','.join(num(x) + 'f' for x in v) + ']'


def _xf(t, q, s, r):
    return f'{{translation:{_fl(t)},left_rotation:{_fl(q)},scale:{_fl(s)},right_rotation:{_fl(r)}}}'


def _text(kind):
    over = f'rim_{kind}'
    return f'{{text:"",extra:[{{text:"{chr(CP[kind])}{chr(GAP)}{chr(CP[over if over in CP else kind])}",font:"{api.FONT}",color:"white"}}]}}'


def sel(i):
    return f'@e[type=minecraft:text_display,tag={AT}{i}]'


def summon(i, kind, xf, op, dur=DUR):
    """i 틱에 펼 조각을 부른다. data.a = 펴는 일(끝나는 때의 도장 PortalCooldown 은 리그의 클립의 틱이고, 패턴의 틱과 같다: 퍼펙트 닷지의 느린 화면이 읽는다)"""
    return ('summon minecraft:text_display ~ ~ ~ {Tags:["' + '","'.join((FX, TR, NEW, f'{AT}{i}', 'rlk_room', 'rlk_mb_aux')) + '"],billboard:"fixed",background:0,shadow:0b,see_through:0b,line_width:1000,'
            f'text_opacity:{op}b,brightness:{{sky:15,block:15}},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,text:"",transformation:{_xf(*xf)},'
            f'data:{{a:{{text:{_text(kind)},start_interpolation:0,interpolation_duration:{dur},text_opacity:{CLEAR}b,PortalCooldown:{i + dur}}}}}}}')


def spark(i, name, c, x, y, size, life):
    """i 틱에 부르는 번개 한 장(다음 틱부터 보인다): 그림의 오른쪽이 x, 위가 y. life = 보이는 틱. 나이(아이템의 개수 1 ~ 4)는 시계가 넘긴다"""
    ages = {1: ((3, 1),), 2: ((1, 1), (4, 1)), 3: ((1, 1), (3, 1), (4, 1)), 4: ((1, 1), (2, 1), (3, 1), (4, 1)), 5: ((1, 2), (2, 1), (3, 1), (4, 1))}.get(life) or ((1, 2), (2, life - 4), (3, 1), (4, 1))
    chain = 'data:{w:0}'
    for n, w in reversed(ages[1:]):
        chain = f'item:{{count:{n}}},data:{{w:{w},n:{{{chain}}}}}'
    n, w = ages[0]
    q = quat(x, y, cross(x, y))
    return ('summon minecraft:item_display ~ ~ ~ {Tags:["' + '","'.join((FX, TR, FV, f'{BT}{i}', 'rlk_room', 'rlk_mb_aux')) + '"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,'
            f'teleport_duration:0,interpolation_duration:0,transformation:{_xf(c, q, (size,) * 3, (0.0, 0.0, 0.0, 1.0))},item:{{id:"minecraft:paper",count:{n},components:{{"minecraft:item_model":"{api.FONT}/{name}"}}}},'
            f'data:{{w:{w},n:{{{chain}}}}}}}')


def pieces(clip, t0, t1, end='blade', air=False, arc=ARC, hit=None, run=None, side=0):
    """{틱: [(그림, 가운데, 너비, 높이, 불투명도)]}: 그 틱에 펴는 카드(그 앞 한 틱에 지나간 자리). 시험과 그림이 함께 쓴다. hit = 타격의 틱(없으면 끝), run = Way 의 것, side = 라이덴이 화면의 왼쪽(0) · 오른쪽(1)"""
    tr = clip_track(clip)
    if not tr:
        return {}
    way = Way(tr, end, run)
    a, b = max(t0, way.f0), min(t1, way.n)
    if a >= b:
        return {}
    share, out, look = _share(way, a + 1, b, end), {}, eyes(clip, hit or b, way)[side]
    dense = _strength(way, a, min(hit or b, b))
    for s in range(a + 1, b + 1):
        if way.speed(s) < MIN_WAY:
            continue
        rows, here, eye = [], (0.0, 0.0, way.go(s)), look(s)
        for kind, c, x, y, u in (breath(way, s - 1, s, add(eye, here)) if air else sweep(way, s - 1, s, end, share, arc)):
            k = dense(u)
            if k < WEAK:
                continue
            op = round(FULL * k * (1 - (1 - CLEAR / FULL) * (s - u) / DUR))         # 틱의 앞쪽에 지나간 것은 그만큼 먼저 스러진다: 이웃한 틱의 조각과 이어진다
            c = sub(c, here)
            top, way_ = add(c, mul(y, 0.5)), x
            x, n = _face(c, x, y, eye)
            rows.append((kind, c, x, y, op))
            if n < EDGE and not air:
                up = mul(unit(cross(way_, y)), WALL[end])
                rows.append((('butt_' if end == 'butt' else '') + 'wall', top, _face(top, way_, up, eye)[0], up, op))
        if rows:
            out[s] = rows
    return out


def lines(clip, t0, t1, end='blade', air=False, last=None, hit=None, run=None):
    out, arc = {}, ARC
    while True:
        sides = [pieces(clip, t0, t1, end, air, arc, hit, run, k) for k in (0, 1)]
        if arc >= 40 or max(sum(map(len, p.values())) for p in sides) <= MAX_ALL:
            break
        arc *= 1.25
    for s in sorted({*sides[0], *sides[1]}):
        dur = DUR if last is None else min(DUR, last - s)
        if dur < 2:
            continue
        i = max(s - LATE, 0)                                              # 몸의 자리로 옮기는 틱
        out.setdefault(max(s - LEAD, 0), []).extend(pick(*[[summon(s, k, card(c, x, y), op, dur) for k, c, x, y, op in p.get(s, ())] for p in sides]) + [BORN])
        out.setdefault(i, [])[:0] = [f'execute rotated ~ 0 run tp {sel(s)} ~ ~ ~ ~ ~', f'scoreboard players set {sel(s)} {api.OBJ} {LIFE - DUR + dur}']
        out.setdefault(s, [])[:0] = [f'execute as {sel(s)} run data modify entity @s {{}} merge from entity @s data.a']
    return dict(sorted(out.items()))


def bolts(way, a, b, h, last, look, end='blade', thrust=False):
    """[(부르는 틱, 그림, 가운데, 오른쪽, 위, 크기, 보이는 틱)]: 끝이 간 길을 뒤따르는 번개. last = 이 틱까지는 모두 사라진다, look = eyes() 의 하나"""
    if thrust:                                                            # 찌르기: 나아간 길 하나에 한 줄기
        h = max(range(a + 1, b + 1), key=lambda i: dot(sub(way.at(i)[1], way.at(a)[1]), unit(sub(way.at(h)[1], way.at(a)[1]))))
        cuts = [(float(a), float(h))]
    else:
        dense = _strength(way, a, h)
        us = [a + i / 8 for i in range((min(b, last - 3) - a) * 8 + 1) if dense(a + i / 8) >= 0.30]
        if len(us) < 2:
            return []
        far = [0.0]
        for p, q in zip(us, us[1:]):
            far.append(far[-1] + math.dist(way.at(p)[1], way.at(q)[1]))
        n = 1 if end == 'butt' else min(3, max(1, round(far[-1] / SPAN)))
        ends = [next((u for u, d in zip(us, far) if d >= far[-1] * i / n - 1e-6), us[-1]) for i in range(n + 1)]
        cuts = list(zip(ends, ends[1:]))
    out, name = [], 'dart' if thrust else 'edge'
    long, low = CARD[name]
    for ua, ub in cuts:
        (_, ta), (_, tm), (bb, tb) = way.at(ua), way.at((ua + ub) / 2), way.at(ub)
        size, i = min(KMAX, math.dist(ta, tb) / long), math.ceil(ub - 1e-6)
        if size < 0.35 or i >= last:
            continue
        x, m = unit(sub(tb, ta)), lerp(ta, tb, 0.5)
        if size == KMAX:                                                  # 마디가 그림보다 길다: 날에 가까운 쪽에 붙인다
            m = sub(tb, mul(x, KMAX * long / 2))
        far_ = sub(tm, m)
        here = (0.0, 0.0, way.go(i + 1))                                  # i 틱에 부를 때 몸은 이미 i + 1 의 자리에 있다(go)
        y = _side(m, x, add(look(i + 1), here), far_ if norm(sub(far_, mul(x, dot(far_, x)))) > 0.05 else sub(tb, bb))
        out.append((i, name, sub(add(m, mul(y, low * size)), here), x, y, size, min(6, last - i)))
    return out


def end_of(clip, event):
    """이 타를 치는 끝: 'blade' | 'butt'"""
    return 'butt' if api.BY.get(clip, {}).get(event) == 'butt' else 'blade'


def _way(clip, event):
    """이 타의 길. 달려 지나가는 타는 길의 처음에서 플레이어의 앞까지를 더한다"""
    h, dash = api.ev(clip, event), api.HITS.get(clip) and clip == 'pass'
    return Way(clip_track(clip), end_of(clip, event), (h, api.SPOTS['lane'][0] - api.DASH['stop']) if dash else None)


def _next(clip, h):
    """(앞 타, 다음 타)의 틱. 없으면 None"""
    ts = [t for k, t in api.CLIPS[clip][2].items() if re.fullmatch(r'[hw]\d', k)]
    return max((t for t in ts if t < h), default=None), min((t for t in ts if t > h), default=None)


def window(clip, event):
    """(처음, 끝): 이 타의 휘두름. 타격 틱에서 앞뒤로, 끝이 빠른 동안. 이웃한 타와는 그 사이에서 가장 느린 틱에서 나뉜다"""
    way, h, evs = _way(clip, event), api.ev(clip, event), api.CLIPS[clip][2]
    lo, hi = max(h - BACK, way.f0), min(h + ON, way.n)
    prev, more = _next(clip, h)
    slow = lambda p, q: min(range(p + 1, q), key=lambda i: way.speed(i) + way.speed(i + 1))      # noqa: E731
    if prev is not None and prev > h - 2 * BACK:
        lo = max(lo, slow(prev, h))
    if more is not None and more < h + 2 * BACK:
        hi = min(hi, slow(h, more))
    for k, t in evs.items():                                              # 몸이 보이지 않는 동안
        if re.fullmatch(r'b\d', k):
            lo, hi = (lo, min(hi, t)) if h <= t else (max(lo, evs['a' + k[1:]]), hi)
    a = b = h
    while a > lo and way.speed(a) >= V_ON:
        a -= 1
    while b < hi and way.speed(b + 1) >= V_OFF:
        b += 1
    return a, b


def swing(clip, event):
    if not clip_track(clip):
        return {}
    (a, b), h, end = window(clip, event), api.ev(clip, event), end_of(clip, event)
    way, more, thrust = _way(clip, event), _next(clip, h)[1], api.BY.get(clip, {}).get(event) == 'thrust'
    if a >= b:
        return {}
    group = more is not None and more - h < api.GROUP
    out = lines(clip, a, b, end, thrust, last=h + (GONE_IN if group else GONE), hit=h, run=way.run)
    rows = {}
    for k, look in enumerate(eyes(clip, h, way)):
        for i, *v in bolts(way, a, b, h, h + (VOLT_IN if group else VOLT), look, end, thrust):
            rows.setdefault(i, ([], []))[k].append(spark(i, *v))
    for i, r in rows.items():
        out.setdefault(i, []).extend([*pick(*r), f'execute rotated ~ 0 run tp @e[type=minecraft:item_display,tag={BT}{i}] ~ ~ ~ ~ ~', CLOCK])
    if out:
        out[min(out)][:0] = LOOK
    return dict(sorted(out.items()))


def roll(clip, event):
    """타격 때 치는 끝이 가는 쪽(도, 정수): 0 = 라이덴의 왼쪽, 90 = 위, 180 = 오른쪽, −90 = 아래. 자리 표가 없으면 0"""
    if not clip_track(clip):
        return 0
    way, h = _way(clip, event), api.ev(clip, event)
    d = sub(way.at(h + 0.5)[1], way.at(h - 0.5)[1])
    return round(math.degrees(math.atan2(d[1], d[0])))
