"""라이덴 모듈(`boss/raiden`)의 생성기가 함께 쓰는 도구. 표는 모두 `api.py`(2페이즈의 것은 `api2.py`, 3페이즈의 것은 `api3.py`)에 있고 여기에는 줄을 만드는 함수만 있다.

읽어 들여도 아무 파일도 쓰지 않는다. 실행의 약속: 훅과 그 아래 함수의 @s 는 몸이다. 패턴의 틱은 `#pt rdm`(시작한 틱 0)이고, 패턴이 먼저
돌고 리그가 뒤에 돌므로 보이는 클립의 틱과 같다. 타격의 판정은 타격 한 틱 앞에 tell 1 로 만들어 타격의 게임 틱에 친다.
"""
import json
import math
import re
from collections import defaultdict
from importlib import import_module

from . import api, api2, api3

L = api.L
NS, OBJ, CY = api.NS, api.OBJ, api.CY
PH = api.PH
BODY = '@e[type=minecraft:husk,tag=rlk_mb_body,limit=1]'
AVATAR = '@e[tag=rlk_body,limit=1]'                 # 플레이어의 몸(F5 화면의 아바타): 맞는 자리, 겨누는 자리
PLAYER = '@a[tag=player,limit=1]'                   # 플레이어: 그 방향이 곧 카메라가 보는 쪽이다(자리는 아바타의 머리 위다)
PROTECT = 'rlk_mb_inv'                              # 맞지 않는 몸의 꼬리표(틀의 것)
BAL_HID = 'rlk_bal_hid'                             # 맞지 않아도 퍼펙트 패링의 균형치는 깎이는 몸의 꼬리표(bal/boss/may): 순간이동으로 감춰진 동안
ARENA_M = '@e[type=minecraft:marker,tag=rlk_mb_arena,limit=1]'
AT = 'at @s rotated as @s rotated ~ 0'              # 몸의 발밑, 보는 쪽으로 (^왼 ^위 ^앞)
TURN = f'function rlk:mboss/mv/turn {{max:{api.TURN}}}'
PURPLE = 0xE9A0FF                                   # 막을 수 없는 공격의 윤곽선 (홍련의 보라와 같은 색)
CM = lambda b: int(round(b * 100))                  # noqa: E731  칸 -> 1/100칸 (거리의 점수 #d 의 단위)

CONSTS = (2, 5, 10, 100, 360, 1000)
CLIPS = {**api.CLIPS, **api2.CLIPS2, **api3.CLIPS3}         # 세 페이즈의 클립
CID = {k: i for i, k in enumerate(CLIPS)}           # 리그의 클립 번호: 둘째 리그의 것은 첫째에, 셋째의 것은 둘째에 이어진다
BESIDE, WIDE = 25, 40                               # 카메라의 줄(아바타의 등 뒤)에서 이만큼은 비켜서야 아바타에 가리지 않는다. 이보다 더 비켜설 것은 없다(도)
REST_NEW = -1                                       # `#mv rdm`: 다음에 쉴 때 걸음을 새로 고른다
NEW_DIST = f'scoreboard players set #dc {OBJ} -2'   # 몸이 훌쩍 옮겨졌다: core/dist 가 앞 틱에서 이어 셈하지 않고 처음부터 잰다
# 모듈의 가짜 이름 가운데 api.FP 에 없는 것. blink · proj · p1 의 것은 그 파일의 SCORES 에 있고 생성기가 여기에 합친다
FP_EXTRA = {
    **{f'#c{c}': '상수' for c in CONSTS}, '#cn1000': '상수 -1000', '#t': '셈', '#t2': '셈', '#t3': '셈', '#t5': '셈',
    '#floor': '1페이즈의 바닥(절대 체력)', '#tst': '시험 번호', '#yt': '무릎 꿇는 장면의 틱',
    '#d': '아바타까지의 거리(1/100칸)', '#dx': '거리의 제곱', '#dz': '셈', '#dpr': '그때의 거리에서 제 걸음을 뺀 것', '#dv': '아바타가 한 틱에 멀어진 거리(1/100칸)', '#dc': '#d 를 잰 틱(-2 = 처음부터 다시 잰다)',
    '#v': '이 틱의 빠르기(1/100칸)', '#cap': '빠르기의 한도', '#to': '가려는 거리', '#left': '움직일 수 있는 남은 틱',
    '#free': '몸의 규칙이 쉬는 남은 틱(달려들거나 공중에 있는 동안. 패턴이 세운다)', '#pj': '날아가는 것의 수(1 이상이면 proj/tick 이 돈다)',
    '#mv': '쉬는 동안의 걸음(-1 아직 안 정함 · 0 섬 · 1 왼쪽 · 2 오른쪽 · 3 다가섬 · 4 물러섬)',
    '#stg': '끝까지 보는 클립의 남은 틱(그동안 걷지 않는다)', '#ok': '끝까지 보는 클립의 번호(빈틈 · 움찔 · 비틀거림 · 내려앉음)', '#ot': '끝까지 보는 클립의 틱',
    '#nx': '다음 패턴의 번호(0 = 아직)', '#fs': '1 = #nx 는 첫 차례의 것', '#sum': '무게의 합', '#r': '뽑은 수', '#ow': '1 = 바로 앞 패턴 뒤에 순간이동해 물러났다',
    '#tu': '1 = 이 틱에 콤보의 넷째 타를 흘린다',
    '#kdRe': '다시 넘어지지 않는 틱', '#kda': '누워서 다시 맞은 수', '#kdm': '날아가는 길의 틱', '#kds': '날아가는 길이(반 칸)',
    '#kdx0': '길', '#kdz0': '길', '#kdx1': '길', '#kdz1': '길',
}
FP_EXTRA |= {k: '몸의 규칙(body.py)' for k in ('#bx_px', '#bx_pz', '#bx_qx', '#bx_qz', '#bx_n', '#bx_k', '#bx_r', '#bx_d', '#bx_ux', '#bx_uz', '#bx_p', '#bx_mx', '#bx_mz', '#bx_in', '#bx_al')}
FP_EXTRA |= {f'#w_{k}': '무게' for k in (*api.WEIGHTS, *api2.WEIGHTS2, *api3.WEIGHTS3)}
FP = {**api.FP, **api2.FP2, **api3.FP3, **{k: '' for k in api.EXTRA_FP}, **FP_EXTRA}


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


def at_body(cmd):
    """리그의 한 틱: 순간이동하는 동안(#bk)에는 몸이 지금 있는 자리에서. 훅이 부른 자리는 옮기기 전의 것이라, 옮긴 틱에 몸이 조금이라도 더 돌면 리그만 옛 자리로 돌아가 거기 남는다."""
    return [gate(f'if score #bk {OBJ} matches 1.. at @s', cmd), gate(f'unless score #bk {OBJ} matches 1..', cmd)]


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
OTHERS = ('rig', 'rig2', 'rig3', 'fx', 'ghost', 'ghost2', 'ghost3')       # 남의 생성기가 쓰는 폴더: 쓰지도 지우지도 않는다
STORED = re.compile(rf'storage {api.STORE} ([a-z_]+)')
CALL_OTHERS = re.compile(rf'function (?:rlk:)({api.ROOT}/(?:{"|".join(OTHERS)})/[a-z0-9_/]+)')


class Writer:
    """data/rlk/function/boss/raiden/** 를 쓴다. OTHERS 의 함수 가운데 아직 없는 것을 부르는 줄은 빼고 self.miss 에 적어 둔다: 리그나 효과가 나중에 생기면 이것을 다시 돌린다."""

    def __init__(self):
        self.out = L.Out()
        self.root = L.FN / api.ROOT
        self.miss = set()

    def w(self, rel, lines):
        assert rel.split('/')[0] not in OTHERS, rel
        lines = [x for x in flat(lines) if not self.lost(x)]
        assert lines and lines[0].startswith('# '), f'{rel}: 첫 줄은 설명이어야 한다'
        p = (L.FN / f'{api.ROOT}/{rel}.mcfunction').resolve()
        assert p not in self.out.written, f'{rel} 를 두 번 쓴다'
        return self.out.write(f'{api.ROOT}/{rel}', lines)

    def lost(self, line):
        gone = [f for f in CALL_OTHERS.findall(line) if not (L.FN / f'{f}.mcfunction').exists()] if line[0] != '#' else []
        self.miss |= {f[len(api.ROOT) + 1:] for f in gone}
        return bool(gone)

    def has(self, rel):
        return (L.FN / f'{api.ROOT}/{rel}.mcfunction').resolve() in self.out.written

    def stores(self):
        """모듈의 저장소에 적히는 이름들: 여기서 쓴 함수와 OTHERS 의 함수에서 모은다"""
        others = [p for d in OTHERS for p in (self.root / d).rglob('*.mcfunction')]
        return sorted({k for p in [*self.out.written, *others] for k in STORED.findall(p.read_text(encoding='utf-8'))})

    def clean(self):
        n = 0
        for p in sorted(self.root.rglob('*.mcfunction')):
            if p.relative_to(self.root).parts[0] not in OTHERS and p.resolve() not in self.out.written:
                p.unlink()
                n += 1
        for p in sorted(self.root.rglob('*'), reverse=True):
            if p.is_dir() and p.relative_to(self.root).parts[0] not in OTHERS and not any(p.iterdir()):
                p.rmdir()
        return n


# --------------------------------------------------------------------------------------------------------------------- 창의 자리
AWAY = (0.0, 99.0, 0.0)            # 그 틱에 없는 것(손을 떠난 칼)의 자리: 표에는 비어 있다. 바닥에도 화면에도 닿지 않는 곳으로 둔다


def _tracks():
    """세 리그의 자리 표를 하나로(클립의 이름은 겹치지 않는다). 둘째에는 언월도 · 큰 손 · 북채 · 북의 자리도, 셋째에는 큰 칼과 다섯 손바닥의 자리도 있다"""
    one, more = api.track(), {}
    for p in (L.ROOT / api2.TRACK2, L.ROOT / api3.TRACK3):
        more |= json.loads(p.read_text(encoding='utf-8'))['clips'] if p.exists() else {}
    for c in more.values():
        c.update({k: [p or AWAY for p in v] for k, v in c.items() if isinstance(v, list) and None in v})
    return {**(one or {}), 'clips': {**(one or {}).get('clips', {}), **more}} if more else one


_TRACK = _tracks()


def have_track(clip=None):
    """창의 자리 표가 있는가. clip 을 주면 그 클립이 약속한 길이로 들어 있는가."""
    return bool(_TRACK) if clip is None else bool(_TRACK) and _TRACK['clips'].get(clip, {}).get('len') == CLIPS[clip][0]


def spot(clip, t, end='tip', back=(0.0, 0.0, 2.3)):
    """클립의 t 틱에 보이는 자리(^왼 ^위 ^앞): tip · base · butt · head · chest · hand_r · hand_l. 자리 표가 없으면 back."""
    c = _TRACK['clips'].get(clip) if _TRACK else None
    return tuple(c[end][t]) if c and t < len(c[end]) else tuple(back)


def blade_at(clip, t):
    """별이 뜨는 자리: 그 틱에 보이는 날의 가운데. 자리 표가 없으면 오른쪽 위."""
    return tuple(a * 0.65 + b * 0.35 for a, b in zip(spot(clip, t, 'tip', (-0.9, 2.6, -0.2)), spot(clip, t, 'base', (-0.9, 2.0, 0.3))))


SIGN_LOW = 1.3                    # 보라 별의 고리가 물에 잘리지 않는 높이(칸)


def sign_at(clip, t):
    """보라 별이 뜨는 자리: 날이 높이 있으면 날에, 바닥에 깔려 있으면 앞손 곁의 자루 위로 올린다(물에 반쯤 잠긴 고리는 별로 읽히지 않는다)."""
    p = blade_at(clip, t)
    if p[1] >= SIGN_LOW or not have_track(clip):
        return p
    x, _y, z = (a * 0.7 + b * 0.3 for a, b in zip(spot(clip, t, 'hand_r'), spot(clip, t, 'base')))
    return (x, SIGN_LOW, z)


GROUND, BOUNCE = 0.09, 3          # 창의 끝이 이보다 낮으면(칸) 바닥에 닿은 것이고, 떨어졌다가 이 틱 안에 다시 닿으면 튄 것이다


def contacts(clip, end='tip', low=0.0):
    """창의 끝이 바닥에 닿아 있는 때마다 (닿는 틱, 그때 내려오는 빠르기, 떨어지는 틱). 클립의 끝까지 닿아 있으면 셋째가 None 이다. 박혀 있던 창은 바닥을 지나 올라오는 틱에 떨어진다. low = 자리 표보다 가라앉아 있는 높이."""
    y, runs = [p[1] - low for p in _TRACK['clips'][clip][end]] if have_track(clip) else [], []
    for t in (t for t, h in enumerate(y) if h <= GROUND):
        if runs and t - runs[-1][1] <= BOUNCE:
            runs[-1][1] = t
        else:
            runs.append([t, t])
    return [(a, (y[max(0, a - 2)] - y[a]) / 2, next((t for t in range(a, len(y)) if (y[t] > 0 if y[a] < -GROUND else t > z)), None)) for a, z in runs]


def way(clip, t, end='tip'):
    """t 틱에 창의 끝이 바닥 위를 지나가는 빠르기(칸/틱)와 그쪽(몸의 앞에서 오른쪽으로 잰 도)."""
    a, b = spot(clip, t - 1, end), spot(clip, t + 1, end)
    return math.hypot(b[0] - a[0], b[2] - a[2]) / 2, round(math.degrees(math.atan2(a[0] - b[0], b[2] - a[2])))


def landings(clip):
    """발이 바닥에 닿는 때마다 (틱, 자리, 물결의 넓이(10분의 1칸)): 높이 들었던 발일수록 넓다. 셋째 리그의 표에는 발이 없다: 걷는 클립의 두 걸음(step1 · step2)만 안다."""
    if clip in api3.CLIPS3:
        return [(CLIPS[clip][2][e], (x, 0.0, 0.1), 5) for e, x in (('step1', 0.13), ('step2', -0.13)) if e in CLIPS[clip][2]]
    return [(t, (x, 0.0, z), min(10, max(4, round(40 * high)))) for t, _foot, x, z, high in _TRACK['clips'][clip].get('feet', ())] if have_track(clip) else []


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


def fx_clocks():
    """2 · 3페이즈의 효과가 스스로 거는 예약(퍼지는 고리의 시계, 늦게 나는 소리)을 푸는 줄들: fx/clear 는 제 시계 하나만 멈춘다."""
    names = {m for p in (L.FN / api.ROOT / 'fx').rglob('*.mcfunction') for m in re.findall(r'schedule function (\S+/fx/(?:e|snd)/(?:p2|p3|out)/\S+)', p.read_text(encoding='utf-8'))}
    return [f'schedule clear {m}' for m in sorted(names)]


def trail_swing(clip, event):
    """창이 지나온 자리의 줄 {틱: [명령]}. 효과 쪽의 파일이나 자리 표가 없으면 {}."""
    if not have_track(clip):
        return {}
    name = 'trail3' if clip in api3.CLIPS3 else 'trail2' if clip in api2.CLIPS2 else 'trail'
    try:
        return import_module(f'.{name}', __package__).swing(clip, event) or {}
    except ImportError:
        return {}


# --------------------------------------------------------------------------------------------------------------------- 2페이즈: 둘째 리그와 그 효과. 아직 없는 함수를 부르는 줄은 Writer 가 뺀다
IN_ARMOR = f'score @s {api.RIG_OBJ}C matches {len(api.CLIPS)}..{api3.FIRST_ID3 - 1}'      # @s = 몸: 둘째 리그의 클립이 돌고 있다(갑주를 입고 있다)
IN_FIVE = f'score @s {api.RIG_OBJ}C matches {api3.FIRST_ID3}..'      # @s = 몸: 셋째 리그의 클립이 돌고 있다(다섯 손). 갑주가 벗겨지는 장면(#ph 5)의 클립에는 번호의 약속이 없다: 거기서는 묻지 않는다
TORN = 2                                            # 북의 마디 밖에서는 별 · 창 · 허물의 자리를 북 둘이 찢어져 가라앉은 높이로 셈한다: 0 ~ 4 의 가운데라 0.2칸 안쪽으로 맞는다


def call(rel, a):
    return fn(rel) + (' {' + ','.join(f'{k}:{int(v)}' for k, v in a.items()) + '}' if a else '')


def rig2(name, **a):
    """둘째 리그를 부르는 한 줄(api2.RIG2_CALLS · RIG2_MACRO, play/ sink/ model/ volt/)."""
    return call(f'rig2/{name}', a)


def play2(clip):
    assert clip in api2.CLIPS2, clip
    return rig2(f'play/{clip}')


def rigs(name):
    """그때 서 있는 리그를 부르는 세 줄: 2페이즈에는 둘째, 그 앞에는 첫째, 그 뒤에는 셋째."""
    return [iff('#ph', f'..{api2.PH2["armor"] - 1}', api.rig(name)), iff('#ph', api2.PH2['p2'], rig2(name)), iff('#ph', THIRD, rig3(name))]


def fx2(name, at=(0, 0, 0), floor=True, **a):
    assert tuple(a) == api2.FX2[name], (name, a)
    return put(at, call(f'fx/p2/{name}', a), floor)


def snd2(name, at=None, **a):
    assert name in api2.SOUNDS2, name
    c = call(f'fx/snd/p2/{name}', a)
    return put(at, c) if at else gate('at @s', c)


def hush(name):
    """길게 이어지는 소리를 끊는 줄들: 효과 쪽의 함수가 트는 소리의 이름을 읽는다(아직 없으면 [])."""
    p = L.FN / f'{api.ROOT}/fx/snd/p2/{name}.mcfunction'
    return [f'stopsound @a[tag=player] {src} {event}' for event, src in re.findall(r'playsound (\S+) (\S+)', p.read_text(encoding='utf-8'))] if p.exists() else []


def sunk(p, n=TORN):
    """북이 n 개 찢어져 가라앉은 갑주에서 본 자리."""
    return (p[0], p[1] - api2.SINK * n, p[2])


# --------------------------------------------------------------------------------------------------------------------- 3페이즈: 셋째 리그와 그 효과. 2페이즈의 것과 같은 꼴이다
THIRD = f'{api3.PH3["p3"]}..{api3.PH3["over"]}'     # `#ph` 가 이 사이면 p3.py 의 것이다


def rig3(name, **a):
    """셋째 리그를 부르는 한 줄(api3.RIG3_CALLS · RIG3_MACRO, play/ volt/ arm/)."""
    return call(f'rig3/{name}', a)


def play3(clip):
    assert clip in api3.CLIPS3, clip
    return rig3(f'play/{clip}')


def either(clip):
    """1페이즈와 3페이즈가 함께 쓰는 동작(뜻과 길이가 같다)을 그때 서 있는 리그로 트는 두 줄."""
    return [gate(f'unless {IN_FIVE}', api.play(clip)), gate(f'if {IN_FIVE}', play3(f'p3_{clip}'))]


def fx3(name, at=(0, 0, 0), floor=True, **a):
    assert tuple(a) == api3.FX3[name], (name, a)
    return put(at, call(f'fx/p3/{name}', a), floor)


def snd3(name, at=None):
    assert name in api3.SOUNDS3, name
    return put(at, fn(f'fx/snd/p3/{name}')) if at else gate('at @s', fn(f'fx/snd/p3/{name}'))


# --------------------------------------------------------------------------------------------------------------------- 타격
SHAPE = {'sector': L.hz_sector, 'disc': L.hz_disc, 'line': L.hz_line, 'band': L.hz_line, **{k: L.hz_disc for k in ('fly', 'rift', 'wave')}}          # 던진 칼 · 소용돌이의 팔 · 검기는 플레이어의 자리에 놓는 원이다


HELD = f'1..{api.HOLD}'            # 박자가 멎어 있는 틱의 #wt(훅이 틱의 처음에 하나 줄인다)
WAIT = iff('#wt', '1..', add('#wt', -1))


def stand(res=None):
    """북의 마디에서 박의 다음 틱에: 이 틱 뒤로 api.HOLD 틱 동안 패턴과 리그가 멎는다. 퍼펙트 패링은 세계가 그만큼 멎으므로(player/def/beat/p/clock) 막든 맞든 박과 박 사이의 진짜 틱이 같다.
    res = 그 타의 결과가 든 점수: 퍼펙트 패링(3)과 퍼펙트 닷지(5)는 세계가 이미 멎었다"""
    go = sset('#wt', api.HOLD + 1)
    return gate(f'unless score {res} {OBJ} matches 3 unless score {res} {OBJ} matches 5', go) if res else go


def held(*rig):
    """훅의 뒤쪽: 멎어 있는 틱에는 리그가 돌지 않고 난이도의 빠르기도 모으지 않는다(3). 멎기 바로 앞의 틱은 모으기만 한다(2): 두 번째 걸음이 멎은 동안을 먹지 않는다"""
    return ['# 박자가 멎어 있는 틱에는 리그도 선다', iff('#wt', HELD, 'return run scoreboard players set #mbQk mb 3'), *rig, iff('#wt', api.HOLD + 1, 'scoreboard players set #mbQk mb 2')]


def quick(rows):
    """패턴의 빠르기(mboss/quick): 공격이 도는 틱마다 청한다. 순간이동의 틱들은 모으기만(2: 허물과 몸이 한 틱씩 맞물린다). 닷지로만 피하는 것이 잇달아 오는 사이는 표의 틱 그대로
    돈다(0): 둘째가 퍼펙트 닷지 뒤로 맞지 않는 열한 틱(api.DODGE_WAIT) 안에 오면 피할 것도 없이 지나간다. rows = [(패턴의 번호, 앞의 틱, 뒤의 틱, 이 % 부터)]"""
    return [iff('#pat', '1..', 'scoreboard players set #mbQk mb 1'), iff('#bk', '1..', 'execute if score #mbQk mb matches 1 run scoreboard players set #mbQk mb 2'),
            *[iff('#pat', tid, iff('#pt', f'{a}..{b - 1}', f'execute if score #qk opt matches {q}.. run scoreboard players set #mbQk mb 0')) for tid, a, b, q in rows]]


# --------------------------------------------------------------------------------------------------------------------- 패턴
# --------------------------------------------------------------------------------------------------------------- 싸움에서 이야기의 장면으로
def to_scene(s, ph, *more):
    """모든 것을 거두고 이야기의 장면 s 를 부르는 줄들(@s = 몸). 부른 뒤 세 틱은 싸움의 화면이 그대로 보이고(장면의 첫 그림을 세우는 틱: story/<s>/pre), 그동안의 리그는 in_scene 의 것이다"""
    return ['scoreboard players set #mbFloorHit mb 0', fn('core/pat/cut'), 'kill @e[type=minecraft:marker,tag=rlk_mb_hz]', f'tag @s add {PROTECT}', 'tag @s remove rlk_bal_pend',
            '# 퍼펙트 닷지의 느린 화면도 여기서 끝난다: 세계가 선 틱에는 이 모듈이 돌지 않아(mboss/main) 장면의 첫 틱을 놓칠 수 있다', 'function rlk:player/def/beat/end',
            '# 체력바는 이 타격까지 그린 채로 장면의 첫 틱까지 남는다(장면이 도는 한 틱이 감춘다): 마지막 타격과 컷 사이에 화면에서 아무것도 먼저 사라지지 않는다', 'function rlk:mboss/bars', 'scoreboard players set #mbBarOff mb 1',
            '# 붉은 끝(방금 잃은 체력)은 체력바가 멎은 동안에는 줄지 않는다: 여기서 잊지 않으면 장면이 끝난 뒤에 다시 보인다', 'scoreboard players reset @s buTrail',
            'scoreboard players set #mbBalOff mb 1', sset('#ph', ph), sset('#sct', -1),
            *[sset(k, 0) for k in ('#opn', '#rec', '#stg', '#nx', '#kd', '#kdm', '#skc', '#skd')], *more, 'function rlk:mboss/music/stop', f'function rlk:story/go {{s:"{s}"}}']


def in_scene(alone):
    """장면이 도는 한 틱의 앞 줄들(@s = 몸). alone: 장면이 시작되지 못했거나 멈췄을 때의 명령"""
    return [f'execute unless score #stOn st matches 1 run return run {alone}',
            '# 장면의 첫 그림이 나가는 틱: 체력바와 플레이어의 스킬 그림을 거두고, 한 틱을 하얗게 한다(타격의 입자는 명령으로 지울 수 없어 두 틱 더 남는다). 다시 들어와 검은 화면에서 기다렸으면(#stW) 장면이 스스로 연다',
            'execute if score #stPre st matches 3 run function rlk:mboss/bars_hide',
            'execute if score #stPre st matches 3 as @a[tag=player,limit=1] run function rlk:player/sk/cut',
            'execute if score #stPre st matches 3 unless score #stW st matches 1.. run function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:1,out:2}']


def music_from(t, play):
    """장면의 t 틱의 앞 틱부터 음악을 거는 줄들"""
    return ['# 건너뛰면 장면이 소리를 모두 끊는다: 돌던 음악도 처음부터 다시', sop('#t', '=', '#stT', 'st'), sop('#t', '-=', '#sct'), sop('#sct', '=', '#stT', 'st'),
            f'execute unless score #t {OBJ} matches 0..1 if score #mbMusPh mb matches 1.. run function rlk:mboss/music/stop',
            f'execute if score #stT st matches {t - 1}.. if score #mbMusPh mb matches 0 run {play}']


SPAN = 8                          # 한 묶음의 틱


def volt_ticks(clip):
    """날의 번개(api.VOLT, 2페이즈는 api2.VOLT2: 언월도와 두 큰 손, 3페이즈는 api3.VOLT3: 벨 손과 큰 칼)가 바뀌는 틱마다 한 줄: {틱: 명령}. 표의 구간이 끝난 다음 틱에는 끈다."""
    if clip not in api.CLIPS:
        third = clip in api3.CLIPS3
        rows, parts, rig_ = ([(p, *more) for p, _hand, *more in api3.VOLT3.get(clip, ())], api3.VOLT_PARTS3, rig3) if third else (api2.VOLT2.get(clip, ()), api2.VOLT_PARTS, rig2)
        out = defaultdict(list)
        for part in parts:
            now = ['off', *(next((v for p, a, b, v in reversed(rows) if p == part and a <= t <= b), 'off') for t in range(CLIPS[clip][0]))]
            for t, (was, v) in enumerate(zip(now, now[1:])):
                if v != was:
                    out[t].append(rig_(f'volt/{part}/{v}'))
        return out
    rows = api.VOLT.get(clip, ())
    out = {b + 1: api.volt('off') for _, b, _ in rows}
    out.update({a: api.volt(v) for a, _, v in rows})
    return {t: c for t, c in sorted(out.items()) if c}


class PB:
    """패턴 하나의 명령을 틱마다 모아 p/<키>/{start,tick,b/<묶음>,k/<틱>} 로 쓴다.
    한 틱의 차례: 앞 타의 결과(first) → 돌기 · 걸음(rng) → 그 틱의 일(at: 걸음 뒤의 자리에서) → 날의 번개(volt_ticks: write 가 넣는다)."""

    def __init__(self, key, W, p=None, moves=None):
        """p: 패턴의 줄(없으면 key 로 찾는다), moves: 발을 옮기는 틱들(없으면 api.MOVES 의 것)"""
        self.key, self.W, self.p = key, W, p or api.PAT.get(key) or api2.PAT2[key]
        self.clip = self.p.clip
        self.moves = api.MOVES.get(self.clip, ()) if moves is None else moves
        self.len = CLIPS[self.clip][0]
        self.gone = []                      # 패턴 안의 순간이동: (사라지는 틱, 다시 보이는 틱)
        self.first, self.ticks, self.ranges = defaultdict(list), defaultdict(list), []

    def ev(self, e):
        return CLIPS[self.clip][2][e]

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
        for t, c in volt_ticks(self.clip).items():
            self.at(t, c)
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
                w(f'p/{key}/b/{i}', [f'# {name}: {a} ~ {b}틱' if a < b else f'# {name}: {b}틱', *lines])
                spans.append((b, fn(f'p/{key}/b/{i}')))
        for i, (b, c) in enumerate(spans):
            tick.append(f'return run {c}' if i == len(spans) - 1 else ret('#pt', f'..{b}', c))
        w(f'p/{key}/tick', tick)
