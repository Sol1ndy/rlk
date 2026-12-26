"""라이덴 모듈(`boss/raiden`)의 생성기가 함께 쓰는 도구. 표는 모두 `api.py` 에 있고 여기에는 줄을 만드는 함수만 있다.

읽어 들여도 아무 파일도 쓰지 않는다. 실행의 약속: 훅과 그 아래 함수의 @s 는 몸이다. 패턴의 틱은 `#pt rdm`(시작한 틱 0)이고, 패턴이 먼저
돌고 리그가 뒤에 돌므로 보이는 클립의 틱과 같다. 타격의 판정은 타격 한 틱 앞에 tell 1 로 만들어 타격의 게임 틱에 친다.
"""
import math
from collections import defaultdict

from . import api

L = api.L
NS, OBJ, CY = api.NS, api.OBJ, api.CY
PH = api.PH
BODY = '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'
AVATAR = '@e[tag=rlk_body,limit=1]'                 # 플레이어의 몸(F5 화면의 아바타): 맞는 자리, 겨누는 자리
ARENA_M = '@e[type=minecraft:marker,tag=rlk_mb_arena,limit=1]'
AT = 'at @s rotated as @s rotated ~ 0'              # 몸의 발밑, 보는 쪽으로 (^왼 ^위 ^앞)
TURN = f'function rlk:mboss/mv/turn {{max:{api.TURN}}}'
BEAT_ON, BEAT_OFF = 'scoreboard players set #btOn tmp 1', 'scoreboard players set #btOn tmp 0'
PURPLE = 0xE9A0FF                                   # 막을 수 없는 공격의 윤곽선 (홍련의 보라와 같은 색)
CM = lambda b: int(round(b * 100))                  # noqa: E731  칸 -> 1/100칸 (거리의 점수 #d 의 단위)

CONSTS = (2, 5, 10, 100, 1000)
REST_NEW = -1                                       # `#mv rdm`: 다음에 쉴 때 걸음을 새로 고른다
# 모듈의 가짜 이름 가운데 api.FP 에 없는 것
FP_EXTRA = {
    **{f'#c{c}': '상수' for c in CONSTS}, '#cn1000': '상수 -1000', '#t': '셈', '#t2': '셈', '#t3': '셈', '#t5': '셈',
    '#floor': '1페이즈의 바닥(절대 체력)', '#tst': '시험 번호', '#yt': '무릎 꿇는 장면의 틱',
    '#d': '아바타까지의 거리(1/100칸)', '#dx': '셈', '#dz': '셈', '#dp': '그때의 거리에서 제 걸음을 뺀 것', '#dv': '아바타가 한 틱에 멀어진 거리(1/100칸)', '#dc': '#d 를 잰 틱',
    '#v': '이 틱의 빠르기(1/100칸)', '#cap': '빠르기의 한도', '#to': '가려는 거리', '#left': '움직일 수 있는 남은 틱',
    '#mv': '쉬는 동안의 걸음(-1 아직 안 정함 · 0 섬 · 1 다가섬 · 2 왼쪽 · 3 오른쪽 · 4 달려감 · 5 물러 뜀 · 6 멀리서 걸어옴 · 7 물러섬)', '#mt': '물러 뛴 틱', '#wt': '달려가는 남은 틱',
    '#stg': '움찔 · 비틀거림 · 빈틈의 끝자락의 남은 틱(그동안 걷지 않는다)', '#nx': '다음 패턴(번호, 104 물레 · 106 발목)', '#fs': '1 = #nx 는 첫 차례의 것',
    '#sum': '무게의 합', '#r': '뽑은 수', '#ot': '끝까지 보는 클립(#ok)의 틱', '#ok': '끝까지 보는 클립의 번호(빈틈 · 움찔 · 비틀거림)',
    '#bh': '막고 한 번씩: 이번에 가슴이 열린 동안 맞은 수', '#bp': '1 = 균형 한 칸을 깎는다', '#gd': '1 = 자루로 받았다', '#gq': '1 = 다음은 막고 한 번씩',
    '#kdRe': '다시 넘어지지 않는 틱', '#kda': '누워서 다시 맞은 수', '#kdm': '날아가는 길의 틱', '#kds': '날아가는 길이(반 칸)',
    '#kdx0': '길', '#kdz0': '길', '#kdx1': '길', '#kdz1': '길',
}
FP_EXTRA |= {k: '몸의 규칙(body.py)' for k in ('#bx_px', '#bx_pz', '#bx_qx', '#bx_qz', '#bx_n', '#bx_k', '#bx_r', '#bx_d', '#bx_ux', '#bx_uz', '#bx_p', '#bx_mx', '#bx_mz', '#bx_in', '#bx_al')}
FP_EXTRA |= {f'#w_{k}': '무게' for k in api.WEIGHTS}
FP = {**api.FP, **{k: '' for k in api.EXTRA_FP}, **FP_EXTRA}


def num(v, nd=3):
    return L.num(round(float(v), nd), nd)


def fn(rel):
    return f'function {NS}{rel}'


def sset(name, v):
    return f'scoreboard players set {name} {OBJ} {int(v)}'


def add(name, v=1):
    v = int(v)
    return f'scoreboard players {"add" if v >= 0 else "remove"} {name} {OBJ} {abs(v)}'


def sop(a, op, b, obj_b=OBJ):
    return f'scoreboard players operation {a} {OBJ} {op} {b} {obj_b}'


def gate(cond, cmd):
    """`execute <조건> run <명령>`. 명령이 execute 로 시작하면 그 사슬에 잇는다. 명령이 비었으면 빈 글."""
    if not cmd:
        return ''
    return f'execute {cond} {cmd[8:]}' if cmd.startswith('execute ') else f'execute {cond} run {cmd}'


def iff(name, rng, cmd):
    return gate(f'if score {name} {OBJ} matches {rng}', cmd)


def ret(name, rng, cmd):
    """조건이 맞으면 그 명령만 하고 끝낸다."""
    return f'execute if score {name} {OBJ} matches {rng} run return run {cmd}' if cmd else ''


def flat(lines):
    out = []
    for x in lines:
        if isinstance(x, (list, tuple)):
            out += flat(x)
        elif x:
            out.append(x)
    return out


# --------------------------------------------------------------------------------------------------------------------- 쓰기
class Writer:
    """data/rlk/function/boss/raiden/** 를 쓴다. rig/ 와 fx/ 는 남의 것이라 쓰지도 지우지도 않는다."""

    def __init__(self):
        self.out = L.Out()
        self.root = L.FN / api.ROOT

    def w(self, rel, lines):
        assert not rel.startswith(('rig/', 'fx/')), rel
        lines = flat(lines)
        assert lines and lines[0].startswith('# '), f'{rel}: 첫 줄은 설명이어야 한다'
        p = (L.FN / f'{api.ROOT}/{rel}.mcfunction').resolve()
        assert p not in self.out.written, f'{rel} 를 두 번 쓴다'
        return self.out.write(f'{api.ROOT}/{rel}', lines)

    def has(self, rel):
        return (L.FN / f'{api.ROOT}/{rel}.mcfunction').resolve() in self.out.written

    def clean(self):
        n = 0
        for p in sorted(self.root.rglob('*.mcfunction')):
            top = p.relative_to(self.root).parts[0]
            if top not in ('rig', 'fx') and p.resolve() not in self.out.written:
                p.unlink()
                n += 1
        for p in sorted(self.root.rglob('*'), reverse=True):
            if p.is_dir() and p.relative_to(self.root).parts[0] not in ('rig', 'fx') and not any(p.iterdir()):
                p.rmdir()
        return n


# --------------------------------------------------------------------------------------------------------------------- 창의 자리
_TRACK = api.track()


def have_track():
    return bool(_TRACK)


def spot(clip, t, end='tip', back=(0.0, 0.0, 2.3)):
    """클립의 t 틱에 보이는 자리(^왼 ^위 ^앞): tip · base · butt · head · chest · hand_r · hand_l. 자리 표가 없으면 back."""
    c = _TRACK['clips'].get(clip) if _TRACK else None
    return tuple(c[end][t]) if c else tuple(back)


def blade_at(clip, t):
    """별이 뜨는 자리: 그 틱에 위에 있는 끝(물레의 자루 끝 타에서는 자루 끝). 자리 표가 없으면 오른쪽 위."""
    if not have_track():
        return (-0.9, 2.4, 0.0)
    tip, base, butt = (spot(clip, t, e) for e in ('tip', 'base', 'butt'))
    if clip.startswith('wheel') and butt[1] > tip[1]:
        return butt
    return tuple(a * 0.65 + b * 0.35 for a, b in zip(tip, base))


SIGN_LOW = 1.3                    # 보라 별의 고리가 물에 잘리지 않는 높이(칸)


def sign_at(clip, t):
    """보라 별이 뜨는 자리: 날이 높이 있으면 날에, 바닥에 깔려 있으면 앞손 곁의 자루 위로 올린다(물에 반쯤 잠긴 고리는 별로 읽히지 않는다)."""
    p = blade_at(clip, t)
    if p[1] >= SIGN_LOW or not have_track():
        return p
    x, _y, z = (a * 0.7 + b * 0.3 for a, b in zip(spot(clip, t, 'hand_r'), spot(clip, t, 'base')))
    return (x, SIGN_LOW, z)


GROUND = 0.09                     # 창의 끝이 이보다 낮으면 바닥에 닿은 것이다


def touch(clip, t0, end='tip'):
    """t0 틱부터 처음으로 창의 끝이 바닥에 닿는 때: (틱, 그때 내려오는 빠르기, 다시 떨어지는 틱). 클립의 끝까지 닿아 있으면 셋째가 None 이다. 닿지 않거나 자리 표가 없으면 None."""
    y = [p[1] for p in _TRACK['clips'][clip][end]] if _TRACK else []
    a = next((t for t in range(t0, len(y)) if y[t] <= GROUND), None)
    return a and (a, (y[max(0, a - 2)] - y[a]) / 2, next((t for t in range(a, len(y)) if y[t] > GROUND), None))


def way(clip, t, end='tip'):
    """t 틱에 창의 끝이 바닥 위를 지나가는 빠르기(칸/틱)와 그쪽(몸의 앞에서 오른쪽으로 잰 도)."""
    a, b = spot(clip, t - 1, end), spot(clip, t + 1, end)
    return math.hypot(b[0] - a[0], b[2] - a[2]) / 2, round(math.degrees(math.atan2(a[0] - b[0], b[2] - a[2])))


def landings(clip):
    """발이 바닥에 닿는 때마다 (틱, 자리, 물결의 넓이(10분의 1칸)): 높이 들었던 발일수록 넓다."""
    return [(t, (x, 0.0, z), min(10, max(4, round(40 * high)))) for t, _foot, x, z, high in _TRACK['clips'][clip]['feet']] if _TRACK else []


def here(p, floor=False):
    """`execute` 의 자리말: 몸에서 본 자리 p. floor = 그 아래의 바닥."""
    x, y, z = p
    return f'{AT} positioned ^{num(x, 2)} ^{num(0 if floor else y, 2)} ^{num(z, 2)}' + (f' positioned ~ {CY} ~' if floor else '')


def put(p, cmd, floor=False):
    return gate(here(p, floor), cmd)


def fx(name, p=(0, 0, 0), floor=True, **a):
    return put(p, api.fx(name, **a), floor)


def snd(name, p=None):
    c = api.snd(name)
    return put(p, c) if p else gate('at @s', c)


def fx_clear():
    """라이덴의 효과를 모두 지우는 줄(아직 없으면 빈 글)."""
    return fn('fx/clear') if (L.FN / api.ROOT / 'fx/clear.mcfunction').exists() else ''


def trail_swing(clip, event):
    """창이 지나온 자리의 줄 {틱: [명령]}. 효과 쪽의 파일이나 자리 표가 없으면 {}."""
    try:
        from . import trail
    except ImportError:
        return {}
    return trail.swing(clip, event) or {}


# --------------------------------------------------------------------------------------------------------------------- 타격
SHAPE = {'sector': L.hz_sector, 'disc': L.hz_disc, 'line': L.hz_line}


def hazard(key, h, dmg=None, cond=None):
    """타격 h 의 판정을 만드는 줄(타격 한 틱 앞): 몸의 발밑, 몸이 보는 쪽. cond: 모든 줄에 거는 조건."""
    out = L.hz_opts(kb=h.kb, el=0, noparry=1 if h.mode == 'S' else 0, strong=h.strong or None)
    out.append(f'execute {AT} positioned ~ {CY} ~ run {SHAPE[h.shape](*h.dims, 1, dmg or h.dmg)}')
    out.append(f'execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run {fn(f"core/hz/{key}")}')
    return [gate(cond, x) for x in out] if cond else out


# --------------------------------------------------------------------------------------------------------------------- 패턴
SPAN = 8                          # 한 묶음의 틱


class PB:
    """패턴 하나의 명령을 틱마다 모아 p/<키>/{start,tick,b/<묶음>,k/<틱>} 로 쓴다.
    한 틱의 차례: 앞 타의 결과(first) → 돌기 · 걸음(rng) → 그 틱의 일(at: 걸음 뒤의 자리에서)."""

    def __init__(self, key, W):
        self.key, self.W, self.p = key, W, api.PAT[key]
        self.clip = self.p.clip
        self.len = api.CLIPS[self.clip][0]
        self.first, self.ticks, self.ranges = defaultdict(list), defaultdict(list), []

    def ev(self, e):
        return api.ev(self.clip, e)

    def before(self, t, *lines):
        self.first[t] += flat(lines)

    def at(self, t, *lines):
        self.ticks[t] += flat(lines)

    def rng(self, t0, t1, cmd):
        t0 = max(1, t0)
        if t1 >= t0:
            self.ranges.append((t0, t1, cmd))

    def trail(self, event):
        for t, ls in sorted(trail_swing(self.clip, event).items()):
            if 0 <= t <= self.len:
                self.at(t, ls)

    def write(self):
        key, w = self.key, self.W.w
        name = f'패턴 {self.p.tid} {self.p.name}'
        w(f'p/{key}/start', [f'# {name}: 시작하는 틱(@s = 몸)', *self.ticks.get(0, [])])
        last = max(self.len, *self.ticks)
        tick, spans = [f'# {name}: 한 틱(@s = 몸, #pt rdm 1 ~ {last}). 여덟 틱씩 묶었다'], []
        for i in range(0, last // SPAN + 1):
            a, b = max(1, i * SPAN), min(last, i * SPAN + SPAN - 1)
            lines = [iff('#pt', t, c) for t in range(a, b + 1) for c in self.first.get(t, [])]
            for t0, t1, c in self.ranges:
                lo, hi = max(a, t0), min(b, t1)
                if lo > hi:
                    continue
                r = f'{lo}' if lo == hi else f'..{hi}' if lo == a else f'{lo}..' if hi == b else f'{lo}..{hi}'
                lines.append(c if (lo, hi) == (a, b) else iff('#pt', r, c))
            for t in range(a, b + 1):
                ls = self.ticks.get(t, [])
                if len(ls) == 1 and not ls[0].startswith('$'):
                    lines.append(iff('#pt', t, ls[0]))
                elif ls:
                    w(f'p/{key}/k/{t}', [f'# {name}: {t}틱', *ls])
                    lines.append(f'execute at @s if score #pt {OBJ} matches {t} run {fn(f"p/{key}/k/{t}")}')
            if lines:
                w(f'p/{key}/b/{i}', [f'# {name}: {a} ~ {b}틱', *lines])
                spans.append((b, fn(f'p/{key}/b/{i}')))
        for i, (b, c) in enumerate(spans):
            tick.append(f'return run {c}' if i == len(spans) - 1 else ret('#pt', f'..{b}', c))
        w(f'p/{key}/tick', tick)
