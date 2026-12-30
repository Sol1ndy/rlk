"""봉인이 풀린 뒤(35 % 아래, #sld 1)부터 시계의 끝까지 플레이어 곁에서 싸우는 홍련(boss/raiden/ally/**)과, 그동안 물러나는 카메라(ally/cam/**). 표는 api3 의 ALLY3 · AL3 · CAM3, 클립은 tools/scarlet_op_al.mjs 다.

몸은 표식 하나(AL)와 홍련의 리그(boss/scarlet/rig)뿐이다: 맞지 않고, 플레이어를 막지 않는다. 함께 걷는 홍련(flow/cp)처럼 부품에서 보스의 태그를 떼고, 표식도 부품과 같은 태그를 달아 명령 하나로 함께 옮긴다.
표식은 언제나 카메라가 보는 쪽(f: 라이덴을 보며 싸우는 동안에는 라이덴 쪽이다)을 보고, 바깥을 보는 몸은 클립이 그린다(시계에서는 고리의 가운데에서 뒤를 본다). 집은 화면에서 플레이어의 오른쪽 2.2칸, 뒤로 1칸이다. 거기로 걸어서 따라가고, 너무 멀거나 카메라를 가리면 꽃잎으로 사라졌다가 그 자리가 잠잠해지면 내려선다.
틱의 차례: 라이덴의 할 일(p3/tick) → 여기(ally/with) → 라이덴의 리그. 패턴이 같은 틱에 그녀의 클립을 틀면(hrRigT -1) 여기서 그 0틱이 보인다. 상태(#alSt)의 줄들은 보이기 앞에 돈다: 그때의 hrRigT 는 앞 틱의 것이다(NEXT).

그녀가 막는 창과 칼은 그림뿐이다: 판정도 별도 없다. 막을 수 없는 때(#alG 0)면 그 창은 아예 나오지 않는다. 막을 타의 12틱 앞에 제자리에 있지 않으면 거기로 달려가고(RUN), 멀거나 사라져 있으면 꽃잎으로 옮겨 선다(ally/ask · ally/again): 플레이어가 움직이고 있어도 그의 곁에서 막는다. 창은 그녀가 설 자리(TO)에서 잰 곳에 나온다. 카메라와 플레이어의 사이에는 서지 않는다(등을 맞대는 패턴과 시계만 다르다).
"""
from . import api, api3
from .lib import OBJ, NS, CY, L, ARENA_M, AVATAR, BODY, PLAYER, PROTECT, sset, add, sop, fn, iff, ret, gate, num

A = api3.ALLY3
TAG, HOME = 'rlk_rd_al', 'rlk_rd_ah'
AL, TO = (f'@e[type=minecraft:marker,tag={t},limit=1]' for t in (TAG, HOME))
SCENE = '@e[type=minecraft:marker,tag=rlk_st_hr,limit=1]'          # 장면이 남긴 그녀의 표식
PARTS = '@e[type=minecraft:item_display,tag=rlk_hr_part]'
ONE = '524c4b4d-4852-4400-8000-000000000000'                       # 그녀의 첫 부품: 없으면 리그가 없는 것이다
SHADE = '524c4b4d-4852-4400-8000-000000000040'                     # 둥근 그림자를 드리우는 부품: 표식에 붙어 있다. 클립이 몸을 표식에서 옮겨 가는 동안(패턴의 제 몫, 시계)에는 발에서 떨어지므로 그리지 않는다
NO_SHADE, SHADED = (f'data merge entity {SHADE} {{view_range:{v}f}}' for v in (0, 2))
RIG, T, HID = 'function rlk:boss/scarlet/rig/', 'hrRigT', 'hrRigS'
STAND, STEP, GUARD, CUT, AWAY, OUT, IN, PART, SEAL, RING = range(1, 11)
SIDE, BACK = A['home']
ORIGIN, FRAME = (f'at {who} positioned ^{num(SIDE)} ^ ^{num(BACK)}' for who in (AL, TO))          # 그녀의 클립이 플레이어가 서 있다고 두는 자리와 방향(f): 지금의 것, 막을 때 설 자리의 것
PACE, SPIN = 0.35, 12                        # 곁으로 가는 걸음(한 틱의 칸), 도는 빠르기(한 틱의 도)
TURNED = 60                                  # 패턴 가운데에 따라가는 것은 방향이 이만큼까지 바뀌었을 때만(도)
NEAR_OFF = 1.1                               # 플레이어가 그 자리에서 이만큼 안에 있어야 그녀의 막기가 그의 것으로 보인다. 아니면 옮겨 서서 막는다
RUN, AGAIN = 2.6, 1.5                        # 막으러 갈 때 이만큼까지는 달려서 간다. 패턴의 제 몫을 하는 동안 플레이어가 이보다 멀어졌으면 다음 창 앞에 꽃잎으로 다시 곁에 선다
VEIL, VEILED = ((1.3, 2.5, 3.7, 4.9), 1.2), 'rlk_rd_vh'          # 그녀의 소용돌이(반지름 .8칸)가 플레이어를 가리는 자리: 아바타의 뒤로 이만큼씩, 그 둘레
HURRY = 1.0                                  # 곁으로 달려갈 때 이보다 멀면 한 틱에 두 걸음을 간다: 라이덴의 둘레를 도는 플레이어를 따라잡는다
BEFORE = -40                                 # 막으러 가고 있다: 막는 클립은 아직이다(#alC)
LENS = (1.2, 2.2, 3.2, 4.2, 5.0)             # 아바타와 카메라의 사이: 뒤로 이만큼씩의 자리마다 WIDE 칸 안이 비어야 한다
WIDE, PATIENCE = 0.95, 5                     # 그 안에 이만큼의 틱을 있으면 비켜선다
WALK = 3.5                                   # 이보다 먼 자리로는 걷지 않고 꽃잎으로 간다
EDGE = 0.5                                   # 플레이어가 경기장의 끝에 있을 때 그녀가 서는 자리: 그의 옆에서 라이덴 쪽으로 이만큼
RIM = 24.6                                   # 경기장의 가운데에서 여기까지만 선다
CALM = 0.3, 4, 20                            # 사라져 있을 때 제자리가 한 틱에 이보다 적게 움직이는 틱이 이만큼 이어지면 내려선다. 이만큼 기다렸으면 그래도 내려선다
HIDDEN = 12                                  # 사라져 있는 가장 짧은 틱
JOIN = 11                                    # 사라져 있다가 패턴에 끼어들 때: 내려서는 클립의 이 틱에 패턴의 클립으로 넘어간다
CLEAR, ASIDE = 1.1, 0.9                      # 벨 때 라이덴의 앞 이만큼까지 간다. 라이덴을 제 왼쪽에 이만큼 두고 지나간다(칼이 왼쪽에서 나온다)
FRAMES = {'gate_a': -35, 'gate_b': -35, 'round': -10}          # 이 패턴에서 그녀의 틀은 카메라가 보는 쪽에서 이만큼(도) 돌아 있다: 두 사람의 뒤에서 오는 것과 막는 그녀가 플레이어를 가리지 않고 화면의 옆에 보인다
WIDER = ((0, 2.7, 1.5), (-45, SIDE, BACK))          # 라이덴이 제자리에 있을 때 설 자리: 화면에서 돌린 각도, 오른쪽, 뒤
OFF = 2.0                                    # 라이덴이 이 안에 있으면 그 자리에는 서지 않는다
PAST = 0.45, 0.2                             # 베고 나서 네 틱 동안 한 틱에 옆으로, 앞으로: 라이덴의 앞을 비스듬히 지나 원판의 옆으로 빠져나온다. 뒤로 돌아가면 원판에 가려 보이지 않는다
SCORES = {
    '#alSt': '홍련의 상태(ally.py 의 STAND ~ RING, 0 = 없다)', '#alG': '1 = 지금 그녀가 막을 수 있다(이 패턴의 몫을 하고 있다)', '#alS': '1 = 플레이어의 오른쪽(제자리)에 있다', '#alR': '1 = 왼쪽 자리를 먼저 본다: 플레이어가 그녀의 앞을 가로질러 돌고 있다', '#alW': '사라져 있는 까닭: 1 = 이 패턴이 끝날 때까지, 2 = 시계가 부를 때까지',
    '#alL': '카메라를 가린 틱. 사라져 있을 때는 제자리가 가만히 있은 틱', '#alC': '사라져 있거나 다음에 자리를 볼 때까지의 틱. 막을 때는 막는 클립의 틱', '#alH': '1 = 이 틱에 플레이어의 타가 들어갔다', '#alD': '1 = 이번 한 칼이 들어갔다', '#alP': '끼어들 패턴의 클립(1 gate_a · 2 gate_b · 3 round)', '#cam': '플레이 카메라의 거리(백분의 1칸, 0 = 손대지 않았다)',
}
PARTED = {'gate_a': 'al_gate_a', 'gate_b': 'al_gate_b', 'round': 'al_round'}


def clip(name):
    """그녀의 클립을 트는 한 줄(@s = 표식). 리그에 아직 없으면 서 있는 동작을 튼다"""
    assert name in api3.AL3, name
    return RIG + 'play/' + (name if (L.FN / f'boss/scarlet/rig/play/{name}.mcfunction').exists() else 'op_stand')


def at_pose(t, cmd):
    """이 틱에 클립의 t 틱이 보일 때(@s = 표식, 보이기 앞)"""
    return gate(f'if score @s {T} matches {t - 1}', cmd)


def poses(a, b, cmd):
    return gate(f'if score @s {T} matches {a - 1}..{b - 1}', cmd)


def fx_at(name):
    return fn(f'fx/p3/{name}')


def snd_at(name):
    return fn(f'fx/snd/p3/{name}')


def build(W):
    body(W.w)
    tick(W.w)
    places(W.w)
    states(W.w)
    parts(W.w)
    dash(W.w)
    ring(W.w)
    camera(W.w)


# --------------------------------------------------------------------------------------------------------------- 몸
def body(w):
    w('ally/make', ['# 그녀를 새로 세운다(여기, 보는 쪽으로)', fn('ally/off'), f'summon minecraft:marker ~ ~ ~ {{Tags:["{TAG}","rlk_hr_part","rlk_room"]}}', f'tp {AL} ~ ~ ~ ~ 0', f'execute as {AL} at @s run {fn("ally/rig")}'])
    w('ally/rig', ['# 그녀의 몸(@s = 표식, at 그 자리). 보스의 정리가 지우지 않게 부품에서 그 태그를 뗀다(flow/cp/rig 처럼)', RIG + 'spawn', *[f'tag {PARTS} remove {t}' for t in ('rlk_mb_aux', 'rlk_mb_part')], RIG + 'look/form/normal', clip('al_stand')])
    w('ally/spawn', ['# 장면 없이 세운다(@s = 라이덴의 몸): 사라진 채로 서고, 자리가 비면 꽃잎에서 내려선다', f'execute at {AVATAR} positioned ~ {CY} ~ facing entity {BODY} feet rotated ~ 0 positioned ^{num(-SIDE)} ^ ^{num(-BACK)} run {fn("ally/make")}',
                      sset('#alSt', AWAY), sset('#alC', HIDDEN - 2), f'execute as {AL} run {fn("ally/hide")}'])
    w('ally/take', ['# 장면 j 가 남긴 그녀를 선 자리에서 이어받는다(@s = 라이덴의 몸). 없으면 새로 세운다', f'execute unless entity {SCENE} run return run {fn("ally/spawn")}', f'kill {AL}', f'execute as {SCENE} at @s run {fn("ally/own")}'])
    w('ally/own', ['# 이 표식이 그녀다(@s = 표식)', *[f'tag @s add {t}' for t in (TAG, 'rlk_hr_part', 'rlk_room')], 'tag @s remove rlk_st_hr', *[f'tag {PARTS} remove {t}' for t in ('rlk_mb_aux', 'rlk_mb_part')], f'execute unless entity {ONE} run {fn("ally/rig")}', sset('#alSt', STAND), sset('#alS', 1)])
    w('ally/off', ['# 그녀를 거둔다(부르는 이 없음, 여러 번 불러도 된다). 그녀의 리그는 다른 데서도 쓴다: 이 표식이 있을 때만 거둔다', *[sset(k, 0) for k in SCORES if k != '#cam'], f'kill {TO}', f'execute unless entity {AL} run return 0', f'kill {AL}', RIG + 'kill'])


# --------------------------------------------------------------------------------------------------------------- 한 틱
def tick(w):
    w('ally/with', ['# 봉인이 풀린 뒤의 한 틱(@s = 라이덴의 몸, p3/hook · bal_tick): 카메라와 홍련', fn('ally/cam/tick'), f'execute unless entity {AL} run {fn("ally/spawn")}', f'execute as {AL} at @s run {fn("ally/live")}', sset('#alH', 0)])
    w('ally/live', ['# 그녀의 한 틱(@s = 표식, at 그 자리): 상태의 일을 하고, 클립의 다음 틱을 보인다', f'execute unless entity {ONE} run {fn("ally/rig")}', add('#alC'), fn('ally/state'),
                    f'execute if score @s {HID} matches 1 run return 0', f'scoreboard players add @s {T} 1', f'execute at @s run {RIG}run'])
    names = {STAND: 'stand', STEP: 'step', GUARD: 'guard', CUT: 'cut', AWAY: 'away', OUT: 'out', IN: 'in', PART: 'part', SEAL: 'seal', RING: 'ring'}
    w('ally/state', ['# 상태의 일 하나(@s = 표식, at 그 자리)', *[ret('#alSt', n, fn(f'ally/s/{k}')) for n, k in names.items()], fn('ally/to/stand')])
    w('ally/sync', ['# 부품이 표식을 따라온다(@s = 표식)', f'execute at @s run tp {PARTS} ~ ~ ~ ~ ~'])


# --------------------------------------------------------------------------------------------------------------- 자리
def places(w):
    w('ally/lens', ['# 표식 TO 가 아바타와 카메라의 사이에 있는가 -> 1, 아니면 실패', *[f'execute at {AVATAR} positioned ~ {CY} ~ rotated as {PLAYER} rotated ~ 0 positioned ^ ^ ^{num(-k)} if entity {TO[:-1]},distance=..{num(WIDE)}] run return 1' for k in LENS], 'return fail'])
    w('ally/lens_me', ['# 그녀가 아바타와 카메라의 사이에 있는가 -> 1, 아니면 실패', *[f'execute at {AVATAR} positioned ~ {CY} ~ rotated as {PLAYER} rotated ~ 0 positioned ^ ^ ^{num(-k)} if entity {AL[:-1]},distance=..{num(WIDE)}] run return 1' for k in LENS], 'return fail'])
    w('ally/room', ['# 여기에 설 수 있는가(보는 쪽 = f) -> 1, 아니면 실패. 표식 TO 가 여기에 선다', f'execute unless entity {TO} run summon minecraft:marker ~ ~ ~ {{Tags:["{HOME}","rlk_room","rlk_mb_aux"]}}', f'tp {TO} ~ ~ ~ ~ ~',
                    f'execute if entity {ARENA_M[:-1]},distance=..{num(RIM)}] if function rlk:flow/cp/free unless function {NS}ally/lens run return 1', 'return fail'])
    f = f'execute at {AVATAR} positioned ~ {CY} ~ facing entity {BODY} feet rotated ~ 0 positioned'
    cam = f'execute at {AVATAR} positioned ~ {CY} ~ rotated as {PLAYER} rotated ~ 0 positioned'
    w('ally/right', ['# 화면에서 본 제자리(ally/side)가 막혔으면: 라이덴 쪽에서 본 플레이어의 오른쪽 -> 1(표식 TO), 아니면 실패', f'{f} ^{num(-SIDE)} ^ ^{num(-BACK)} if function {NS}ally/room run return 1', 'return fail'])
    w('ally/left', ['# 오른쪽이 막혔으면 왼쪽, 화면에서 본 것부터(거기서는 막지 않고 서 있기만 한다)', *[f'{x} ^{num(SIDE)} ^ ^{num(-BACK)} if function {NS}ally/room run return 1' for x in (cam, f)], 'return fail'])
    w('ally/side', ['# 화면의 오른쪽(보는 쪽 = 카메라가 보는 쪽). 라이덴이 거기 있으면 아니다', f'{cam} ^{num(-SIDE)} ^ ^{num(-BACK)} unless entity {BODY[:-1]},distance=..{num(OFF)}] if function {NS}ally/room run return 1', 'return fail'])
    w('ally/seen', ['# 플레이어의 오른쪽 제자리: 화면에서 본 것. 라이덴이 화면의 가운데에 없어도 그녀는 카메라의 바로 앞에 서지 않고, 막을 소용돌이는 화면의 옆에 열린다. 등 뒤의 것을 막는 패턴에서는 그 틀이 조금 돌아 있다(FRAMES). 거기에 설 수 없으면 라이덴 쪽에서 본 오른쪽 -> 1(표식 TO), 아니면 실패',
                    *[iff('#pat', api3.PAT3[k].tid, f'execute at {AVATAR} positioned ~ {CY} ~ rotated as {PLAYER} rotated ~{a} 0 positioned ^{num(-SIDE)} ^ ^{num(-BACK)} if function {NS}ally/room run return 1') for k, a in FRAMES.items()], f'execute if function {NS}ally/side run return 1',
                    '# 라이덴이 거기 있으면: 조금 더 멀리, 그다음은 왼쪽으로 돌린 틀에서',
                    *[f'execute at {AVATAR} positioned ~ {CY} ~ rotated as {PLAYER} rotated ~{a} 0 positioned ^{num(-x)} ^ ^{num(-z)} unless entity {BODY[:-1]},distance=..{num(OFF)}] if function {NS}ally/room run return 1' for a, x, z in WIDER], f'return run function {NS}ally/right'])
    w('ally/veil', ['# 그녀가 막는 소용돌이의 한 틱(@s = 그림): 아바타와 카메라의 사이에 들면 그동안 보이지 않는다', *[f'execute at {AVATAR} positioned ~ {CY + 1.7:g} ~ rotated as {PLAYER} rotated ~ 0 positioned ^ ^ ^{num(-k)} if entity @s[distance=..{num(VEIL[1])}] run return run {fn("ally/veil_on")}' for k in VEIL[0]], f'execute if entity @s[tag={VEILED}] run {fn("ally/veil_off")}'])
    w('ally/veil_on', ['# 바뀐 틱에만 쓴다: 쓸 때마다 도는 동작이 처음부터 다시 이어진다', f'execute if entity @s[tag={VEILED}] run return 0', f'tag @s add {VEILED}', 'data modify entity @s view_range set value 0f'])
    w('ally/veil_off', ['# 다시 보인다', f'tag @s remove {VEILED}', 'data modify entity @s view_range set value 2f'])
    w('ally/edge', ['# 플레이어가 경기장의 끝을 등지고 있어 뒤쪽 두 자리가 다 밖이면: 옆(거기서는 막지 않고 서 있기만 한다)', *[f'{f} ^{num(x)} ^ ^{num(EDGE)} if function {NS}ally/room run return run {fn("ally/home_l")}' for x in (-SIDE, SIDE)], 'return fail'])
    w('ally/home', ['# 설 자리 -> 1(표식 TO, #alS), 아니면 실패', iff('#alR', 1, f'execute if function {NS}ally/left run return run {fn("ally/home_l")}'), f'execute if function {NS}ally/seen run return run {fn("ally/home_r")}', f'execute if function {NS}ally/left run return run {fn("ally/home_l")}', f'return run {fn("ally/edge")}'])
    w('ally/home_r', ['# 오른쪽', sset('#alS', 1), 'return 1'])
    w('ally/home_l', ['# 왼쪽', sset('#alS', 0), 'return 1'])
    w('ally/turned', ['# #t = 표식 TO 가 보는 쪽에서 그녀가 보는 쪽을 뺀 각도(-180 ~ 179; @s = 표식)', f'execute store result score #t {OBJ} run data get entity {TO} Rotation[0]', f'execute store result score #t2 {OBJ} run data get entity @s Rotation[0]', sop('#t', '-=', '#t2'), add('#t', 540), sop('#t', '%=', '#c360'), add('#t', -180)])
    w('ally/spin', ['# TO 가 보는 쪽으로 조금 돈다(@s = 표식)', fn('ally/turned'), iff('#t', f'{SPIN}..', sset('#t', SPIN)), iff('#t', f'..{-SPIN}', sset('#t', -SPIN)), f'execute store result storage {api.STORE} al.d int 1 run scoreboard players get #t {OBJ}', f'{fn("ally/spin_by")} with storage {api.STORE} al'])
    w('ally/spin_by', ['# {d} 도 돈다(@s = 표식)', '$execute at @s run tp @s ~ ~ ~ ~$(d) 0'])
    w('ally/near', ['# TO 로 한 걸음(@s = 표식): 방향도 함께 맞춘다', f'execute at @s if entity {TO[:-1]},distance=..{num(PACE + 0.01)}] at {TO} run tp @s ~ ~ ~',
                    f'execute at @s unless entity {TO[:-1]},distance=..{num(PACE + 0.01)}] facing entity {TO} feet rotated ~ 0 positioned ^ ^ ^{num(PACE)} run tp @s ~ ~ ~', fn('ally/spin'), fn('ally/sync')])
    w('ally/wrong', ['# 여기 있으면 안 되는가(@s = 표식, at 그 자리) -> 1, 아니면 실패: 플레이어에게서 너무 멀거나, 카메라를 가린 채로 몇 틱이 지났다', f'execute positioned ~ {CY} ~ unless entity {AVATAR[:-1]},distance=..{num(A["far"])}] run return 1',
                     f'execute unless function {NS}ally/lens_me run {sset("#alL", 0)}', f'execute if function {NS}ally/lens_me run {add("#alL")}', iff('#alL', f'{PATIENCE}..', f'return run {fn("ally/swap")}'), 'return fail'])
    w('ally/swap', ['# 플레이어가 그녀의 앞을 가로질러 갔다: 이제 다른 쪽이 그의 뒤쪽이다. 거기로 따라간다', sset('#alL', 0), iff('#alR', 1, f'return run {fn("ally/swap_r")}'), sset('#alR', 1), 'return 1'])
    w('ally/swap_r', ['# 다시 오른쪽', sset('#alR', 0), 'return 1'])


# --------------------------------------------------------------------------------------------------------------- 상태
def states(w):
    ln = lambda c: api3.AL3[c][0]      # noqa: E731
    w('ally/to/stand', ['# 곁에 서 있는다(@s = 표식)', sset('#alSt', STAND), sset('#alG', 0), sset('#alC', 0), SHADED, clip('al_stand')])
    w('ally/to/out', ['# 꽃잎이 되어 사라진다(@s = 표식)', sset('#alSt', OUT), sset('#alG', 0), sset('#alL', 0), clip('al_out')])
    w('ally/to/over', ['# 꽃잎으로 옮겨 선다(@s = 표식, at 그 자리): 설 자리가 있으면 거기에 바로 내려서고, 없으면 사라진다', f'execute unless function {NS}ally/home run return run {fn("ally/to/out")}', sset('#alG', 0), gate('positioned ~ ~1.1 ~', snd_at('ally_out')), fn('ally/petals'), fn('ally/to/in')])
    w('ally/gone', ['# 꽃잎만 남는다(@s = 표식, at 그 자리)', sset('#alSt', AWAY), sset('#alC', 0), sset('#alL', 0), gate(f'positioned ~ ~1.1 ~', snd_at('ally_out')), fn('ally/petals'), fn('ally/hide')])
    w('ally/hide', ['# 사라져 있다(@s = 표식): 부품의 크기만 0 이면 둥근 그림자와 물에 비친 모습(골반의 view_range 를 따라간다)은 남으므로 그 둘도 그리지 않는다', RIG + 'state/hidden', *[f'data merge entity {u} {{view_range:0f}}' for u in (ONE, SHADE)]])
    w('ally/show', ['# 다시 보인다(@s = 표식). 사라져 있던 것이 아니면 아무것도 쓰지 않는다: 쓰면 가던 움직임이 끊긴다', f'execute unless score @s {HID} matches 1 run return 0', RIG + 'state/normal', *[f'data merge entity {u} {{view_range:2f}}' for u in (ONE, SHADE)]])
    w('ally/petals', ['# 꽃잎(여기): 그녀가 사라지고 나타나는 자리', 'execute positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/petal_burst {r:14}', f'particle minecraft:cherry_leaves ~ ~1.1 ~ 0.25 0.5 0.25 0 6 force {PLAYER}'])
    w('ally/to/in', ['# 꽃잎에서 내려선다(@s = 표식): TO 의 자리에', sset('#alSt', IN), sset('#alW', 0), sset('#alL', 0), f'execute at {TO} run tp @s ~ ~ ~ ~ 0', fn('ally/sync'), fn('ally/show'), clip('al_in'), f'execute at @s run {fn("ally/petals")}'])
    land = api3.AL3['al_in'][2]['land']
    w('ally/s/stand', [
        '# 서 있는 틱(@s = 표식, at 그 자리): 잘못된 자리거나 멀어졌으면 꽃잎으로 옮겨 서고, 가까우면 달려서 곁으로 간다. 패턴 가운데에는 플레이어가 걸어서 멀어진 만큼만 따라간다: 라이덴이 순간이동해 방향이 바뀐 것은 끝난 뒤에 맞춘다', f'execute if function {NS}ally/wrong run return run {fn("ally/to/over")}', iff('#alC', '..2', 'return 0'), sset('#alC', 0), iff('#bk', '1..', 'return 0'),
        f'execute unless function {NS}ally/home run return 0', fn('ally/turned'), iff('#pat', '1..', f'execute unless score #t {OBJ} matches -{TURNED}..{TURNED} run return 0'), '# 반대쪽으로 갈 때는 플레이어의 등 뒤를 가로지르지 않는다', f'execute unless entity {TO[:-1]},distance=..{num(WALK)}] run return run {fn("ally/to/over")}',
        f'execute if entity {TO[:-1]},distance=..{num(A["near"])}] if score #t {OBJ} matches {-A["turn"]}..{A["turn"]} run return 0', sset('#alSt', STEP), clip('al_step')])
    w('ally/s/step', ['# 곁으로 가는 틱(@s = 표식, at 그 자리)', f'execute if function {NS}ally/wrong run return run {fn("ally/to/over")}', f'execute unless function {NS}ally/home run return run {fn("ally/to/stand")}', f'execute unless entity {TO[:-1]},distance=..{num(WALK + 0.3)}] run return run {fn("ally/to/over")}',
                      f'execute at @s unless entity {TO[:-1]},distance=..{num(HURRY)}] run {fn("ally/near")}', fn('ally/near'), fn('ally/turned'), f'execute at @s if entity {TO[:-1]},distance=..0.05] if score #t {OBJ} matches -{SPIN}..{SPIN} run {fn("ally/to/stand")}'])
    w('ally/s/out', ['# 사라지는 틱(@s = 표식, at 그 자리)', at_pose(api3.AL3['al_out'][2]['gone'], fn('ally/gone'))])
    w('ally/s/away', ['# 사라져 있는 틱(@s = 표식): 부를 때까지, 패턴이 끝날 때까지, 자리가 빌 때까지', iff('#alW', 2, 'return 0'), iff('#alW', 1, iff('#pat', '1..', 'return 0')), iff('#alC', f'..{HIDDEN}', 'return 0'), iff('#bk', '1..', 'return 0'), f'execute unless function {NS}ally/home run return run {sset("#alL", 0)}',
                     '# 자리가 빨리 움직이고 있으면(플레이어가 라이덴의 둘레를 돈다) 기다린다: 내려서자마자 다시 사라지지 않게', f'execute at @s if entity {TO[:-1]},distance=..{num(CALM[0])}] run {add("#alL", 2)}', add('#alL', -1), iff('#alL', '..-1', sset('#alL', 0)), f'execute at {TO} run tp @s ~ ~ ~', iff('#alC', f'{CALM[2]}..', sset('#alL', CALM[1])), iff('#alL', f'{CALM[1]}..', fn('ally/to/in'))])
    w('ally/s/in', ['# 내려서는 틱(@s = 표식, at 그 자리)', at_pose(land, snd_at('ally_in')), iff('#alP', '1..', at_pose(JOIN, f'return run {fn("ally/join")}')), at_pose(ln('al_in'), f'return run {fn("ally/to/stand")}'),
                    '# 내려서는 동안에도 플레이어의 걸음을 따라간다: 그 자리에 내려서면 지나가는 그의 앞을 가린다', *[iff('#alP', r, poses(1, JOIN - 1, f'execute if function {NS}ally/{k} run {fn("ally/near")}')) for r, k in ((0, 'home'), ('1..', 'seen'))],
                    '# 내려선 뒤에는 움직이는 플레이어를 바로 따라 달린다', iff('#alP', 0, poses(JOIN, ln('al_in') - 1, f'execute if function {NS}ally/home at @s unless entity {TO[:-1]},distance=..{num(A["near"])}] run {fn("ally/to/step")}'))])
    w('ally/to/step', ['# 곁으로 달려간다(@s = 표식)', sset('#alSt', STEP), clip('al_step')])
    w('ally/s/guard', ['# 막는 틱(@s = 표식): 설 자리(TO)로 가서 막고, 클립이 끝나면 다시 선다', fn('ally/near'), iff('#alC', f'{ln("al_b1") + 1}..', fn('ally/to/stand'))])
    w('ally/seal', ['# 검기를 받치고 있다(@s = 라이덴의 몸, 패턴의 0틱)', sset('#alSt', SEAL), sset('#alG', 0), sset('#alL', 0), f'execute as {AL} run {fn("ally/show")}', f'execute as {AL} run {clip("al_seal")}'])
    w('ally/pushed', ['# 받치고 있는 검기에 {d} 칸 밀린다(@s = 표식, at 그 자리)', '$tp @s ^ ^ ^-$(d)', fn('ally/sync')])
    w('ally/s/seal', ['# 검기를 받치고 함께 가른 뒤(@s = 표식): 밀려난 플레이어의 곁으로 꽃잎과 함께 옮겨 선다', at_pose(ln('al_seal'), fn('ally/to/over'))])
    w('ally/cut', ['# 라이덴이 하던 것이 끊겼다(@s = 라이덴의 몸, p3/cut): 막기를 거두고 선다. 사라졌으면 비는 대로 돌아온다', iff('#alSt', AWAY, iff('#alW', 1, sset('#alW', 0))), sset('#alG', 0), sset('#alP', 0), *[iff('#alSt', n, f'execute as {AL} run {fn("ally/to/stand")}') for n in (GUARD, PART)],
                   iff('#alSt', CUT, f'execute as {AL} run {fn("ally/to/out")}')])
    w('ally/leave', ['# 이 패턴 동안은 사라져 있는다(@s = 라이덴의 몸, 패턴의 0틱)', sset('#alW', 1), iff('#alSt', f'{STAND}..{CUT}', f'execute as {AL} run {fn("ally/to/out")}'), iff('#alSt', IN, f'execute as {AL} run {fn("ally/to/out")}')])


# --------------------------------------------------------------------------------------------------------------- 그 타와 같은 틱에 막는 것, 패턴의 한 몫
def parts(w):
    here = f'{ORIGIN} if entity {AVATAR[:-1]},distance=..{num(NEAR_OFF)}]'
    w('ally/ask', ['# 이 타에 함께 막을 수 있는가(@s = 라이덴의 몸, 타의 12틱 앞): #alG, 그녀가 설 자리는 TO. 이 패턴 동안 사라져 있거나, 베고 있거나, 오른쪽에 설 수 없을 때만 못 막는다', sset('#alG', 0), '# 봉인이 풀리기 전에는 그녀가 없다', iff('#alSt', 0, 'return 0'), iff('#alW', '1..', 'return 0'), iff('#alSt', CUT, 'return 0'), iff('#alSt', f'{PART}..', 'return 0'),
                   f'execute if score #alSt {OBJ} matches {STAND}..{GUARD} unless score #alSt {OBJ} matches {STEP} if score #alS {OBJ} matches 1 if score #alL {OBJ} matches 0 {here} run return run {fn("ally/ask_here")}', f'execute unless function {NS}ally/seen run return 0',
                   f'execute unless score #alSt {OBJ} matches {AWAY}..{OUT} at {AL} if entity {TO[:-1]},distance=..{num(RUN)}] run return run {fn("ally/ask_run")}', fn('ally/flash'), f'execute as {AL} run {clip("al_stand")}', fn('ally/ask_ok')])
    w('ally/ask_ok', ['# 막으러 간다', sset('#alG', 1), sset('#alS', 1), sset('#alR', 0), sset('#alSt', GUARD), sset('#alC', BEFORE), sset('#alL', 0)])
    w('ally/ask_here', ['# 제자리에 서 있다: 선 자리가 막을 자리다', f'execute as {AL} at @s run {fn("ally/mark")}', fn('ally/ask_ok')])
    w('ally/ask_run', ['# 가까이 있다: 그 자리로 달려가서 막는다', f'execute unless score #alSt {OBJ} matches {STEP} as {AL} run {clip("al_step")}', fn('ally/ask_ok')])
    w('ally/mark', ['# 선 자리를 TO 에 적는다(@s = 표식, at 그 자리)', f'execute unless entity {TO} run summon minecraft:marker ~ ~ ~ {{Tags:["{HOME}","rlk_room","rlk_mb_aux"]}}', f'tp {TO} ~ ~ ~ ~ ~'])
    w('ally/flash', ['# 꽃잎으로 TO 의 자리에 옮겨 선다: 있던 자리와 선 자리에 꽃잎이 진다', f'execute unless score #alSt {OBJ} matches {AWAY} as {AL} at @s run {fn("ally/petals")}', f'execute as {AL} run {fn("ally/flash_to")}'])
    w('ally/flash_to', ['# (@s = 표식)', f'execute at {TO} run tp @s ~ ~ ~ ~ ~', fn('ally/sync'), fn('ally/show'), f'execute at @s run {fn("ally/petals")}', f'execute at @s positioned ~ ~1.1 ~ run {snd_at("ally_in")}'])
    w('ally/again', ['# 패턴의 제 몫을 하는 동안 다음 창이 나오기 바로 앞(@s = 라이덴의 몸): 플레이어가 움직였거나 화면을 돌렸으면 그녀도 그만큼 돌아 선다. 많이 달라졌으면 꽃잎으로 옮겨 선다. 클립은 그대로 간다', iff('#alG', 0, 'return 0'), f'execute unless score #alSt {OBJ} matches {PART} run return 0',
                     f'execute unless function {NS}ally/seen run return run execute as {AL} at @s run {fn("ally/mark")}', sset('#alC', 0), f'execute at {AL} unless entity {TO[:-1]},distance=..{num(AGAIN)}] run {fn("ally/flash")}'])
    for c in sorted({c for row in A['guard'].values() for c in row.values()}):
        w(f'ally/guard/{c}', [f'# 옆에서 온 창을 막는다(@s = 라이덴의 몸, 타의 {api3.THRUST3["hit"]}틱 앞): 그사이 끊겼으면 창도 나오지 않는다', f'execute unless score #alSt {OBJ} matches {GUARD} run {sset("#alG", 0)}', iff('#alG', 1, sset('#alC', 0)), iff('#alG', 1, f'execute as {AL} run {clip(c)}')])
    for i, (k, c) in enumerate(PARTED.items(), 1):
        w(f'ally/part/{k}', [f'# 패턴 {api3.PAT3[k].name}의 제 몫(@s = 라이덴의 몸, 패턴의 0틱): 지금 플레이어의 자리와 카메라가 보는 쪽이 이 클립의 틀이다. 오른쪽에 설 수 없으면 하지 않는다', sset('#alG', 0), sset('#alP', i),
                             iff('#alSt', f'{STAND}..{GUARD}', f'execute if function {NS}ally/seen run return run {fn(f"ally/part/{k}_go")}'), iff('#alSt', f'{AWAY}..{IN}', f'execute if function {NS}ally/seen run return run {fn("ally/part/come")}'), sset('#alP', 0)])
        w(f'ally/part/{k}_go', ['# 서 있던 자리에서', sset('#alG', 1), sset('#alS', 1), sset('#alP', 0), sset('#alSt', PART), sset('#alC', 0), NO_SHADE, f'execute as {AL} run {clip(c)}'])
    w('ally/part/come', ['# 사라져 있었다: 내려서면서 끼어든다', sset('#alG', 1), sset('#alS', 1), f'execute as {AL} run {fn("ally/to/in")}'])
    w('ally/join', ['# 내려서던 틱에 패턴의 클립으로 넘어간다(@s = 표식)', *[iff('#alP', i, clip(c)) for i, c in enumerate(PARTED.values(), 1)], f'scoreboard players set @s {T} {JOIN - 1}', sset('#alP', 0), sset('#alC', 0), sset('#alSt', PART), NO_SHADE])
    w('ally/s/part', ['# 패턴의 제 몫을 하는 틱(@s = 표식): 처음 몇 틱에, 그리고 자리를 다시 잡은(again) 뒤 몇 틱에 클립의 틀에 맞춰 선다', iff('#alC', '..9', fn('ally/near')), *[gate(f'if score @s hrRigC matches {cid} if score @s {T} matches {n - 1}..', fn('ally/to/stand')) for cid, n in lengths()]])


def lengths():
    """[(리그의 클립 번호, 길이)]: 패턴의 몫인 세 클립. 리그에 아직 없으면 서 있는 동작의 번호와 길이다"""
    out = {}
    for c in PARTED.values():
        p = L.FN / f'boss/scarlet/rig/play/{clip(c).rsplit("/", 1)[1]}.mcfunction'
        out[int(p.read_text(encoding='utf-8').split('hrRigC ')[1].split()[0])] = api3.AL3[c][0] if p.stem == c else 64
    return sorted(out.items())


# --------------------------------------------------------------------------------------------------------------- 한 칼
def dash(w):
    n, _loop, e = api3.AL3['al_dash']
    go, cut, gone = e['go'], e['cut'], e['gone']
    w('ally/dash', ['# 패턴의 끝을 퍼펙트로 막았다(@s = 라이덴의 몸, 빈틈의 첫 틱): 곁에 있으면 한 번 벤다', f'execute unless score #ph {OBJ} matches {api3.PH3["p3"]} run return 0', *[iff('#alSt', k, fn('ally/dash_go')) for k in (STAND, STEP, GUARD, PART)]])
    w('ally/dash_go', ['# 달려 나간다', sset('#alSt', CUT), sset('#alG', 0), sset('#alD', 0), SHADED, f'execute as {AL} run {clip("al_dash")}'])
    w('ally/s/cut', [f'# 한 칼의 틱(@s = 표식): 벨 자리는 플레이어 쪽에서 잰다. {cut}틱에 라이덴의 앞 {num(CLEAR)}칸에서 베고, 화면의 오른쪽으로 지나간다', poses(0, cut - 1, f'execute at {BODY} facing entity {AVATAR} feet rotated ~ 0 positioned ^{num(ASIDE)} ^ ^{num(CLEAR)} rotated ~180 0 run {fn("ally/aim")}'), poses(0, cut - 1, fn('ally/spin')),
                     *[at_pose(t, f'{fn("ally/run")} {{n:{cut - t}}}') for t in range(go, cut)], at_pose(cut, fn('ally/slash')), *[at_pose(t, fn('ally/hurt')) for t in (cut + 1, cut + 2)], poses(cut + 1, cut + 4, f'execute at @s rotated as {PLAYER} rotated ~ 0 run tp @s ^{num(-PAST[0])} ^ ^{num(PAST[1])}'), poses(0, cut + 4, fn('ally/sync')), '# 그리고 곁으로 달려 돌아온다', at_pose(gone, fn('ally/to/step'))])
    w('ally/aim', ['# 벨 자리(여기, 그녀가 갈 쪽으로)', f'execute unless entity {TO} run summon minecraft:marker ~ ~ ~ {{Tags:["{HOME}","rlk_room","rlk_mb_aux"]}}', f'tp {TO} ~ ~ ~ ~ ~'])
    axis = lambda a, i: [f'execute store result score {a} {OBJ} run data get entity {TO} Pos[{i}] 1000', f'execute store result score #t3 {OBJ} run data get entity @s Pos[{i}] 1000', sop(a, '-=', '#t3'), f'$scoreboard players set #t3 {OBJ} $(n)', sop(a, '/=', '#t3')]      # noqa: E731
    w('ally/run', ['# 남은 {n} 틱에 나누어 간다(@s = 표식)', *axis('#t', 0), *axis('#t2', 2), *[f'execute store result storage {api.STORE} al.{k} double 0.001 run scoreboard players get {s} {OBJ}' for k, s in (('x', '#t'), ('z', '#t2'))], f'{fn("ally/run_by")} with storage {api.STORE} al'])
    w('ally/run_by', ['# {x, z} 칸만큼(@s = 표식)', '$execute at @s run tp @s ~$(x) ~ ~$(z)'])
    w('ally/slash', ['# 베는 틱(@s = 표식)', *[f'execute if score #gone {OBJ} matches 0 at {BODY} positioned ~ ~1.3 ~ run {c}' for c in (fx_at('ally_cut'), snd_at('ally_cut'))], fn('ally/hurt')])
    w('ally/hurt', ['# 그 한 칼의 피해(@s = 표식). 플레이어의 타와 같은 틱이면 다음 틱에', iff('#alD', 1, 'return 0'), iff('#alH', 1, 'return 0'), iff('#gone', 1, 'return 0'), sset('#alD', 1), f'execute as {BODY} at @s unless entity @s[tag={PROTECT}] run {fn("ally/bite")}'])
    w('ally/bite', [f'# 최대 체력의 {A["cut"]["hp"] / 10:g}%(@s = 라이덴의 몸, at 그 자리). 바닥에는 닿지 않는다: 그 한 칸은 플레이어의 몫이다', sset('#t', A['cut']['hp']), fn('p3/level'), sop('#t', '=', '@s', 'mhpC'), sop('#t', '-=', '#mbFloor', 'mb'), add('#t', -1), sop('#t2', '<', '#t'), iff('#t2', '..0', 'return 0'),
                    f'scoreboard players operation #mbTrue mb = #t2 {OBJ}', 'function rlk:mboss/true_hit'])


# --------------------------------------------------------------------------------------------------------------- 시계
def ring(w):
    from .blink import RING as MID
    w('ally/ring/out', ['# 시계가 서기 시작한다(@s = 라이덴의 몸): 꽃잎으로 사라져 가운데에 내려선다', sset('#alW', 2), sset('#alP', 0), sset('#alG', 0), iff('#alSt', f'{STAND}..{CUT}', f'execute as {AL} run {fn("ally/to/out")}'), iff('#alSt', f'{IN}..{SEAL}', f'execute as {AL} run {fn("ally/to/out")}')])
    w('ally/ring/in', ['# 플레이어와 등을 맞대고 내려선다(@s = 라이덴의 몸): 표식은 고리의 가운데에서 뒤를 본다', f'execute unless entity {AL} run {fn("ally/spawn")}', sset('#alSt', RING), sset('#alW', 0), sset('#alG', 1), f'execute as {AL} at {MID} rotated ~180 0 run {fn("ally/ring/at")}'])
    w('ally/ring/at', ['# 여기에(@s = 표식)', 'tp @s ~ ~ ~ ~ 0', fn('ally/sync'), fn('ally/show'), NO_SHADE, clip('al_ring'), f'execute positioned ^ ^ ^1.1 run {fn("ally/petals")}'])
    land = api3.AL3['al_ring'][2]['land']
    w('ally/s/ring', ['# 고리의 가운데의 틱(@s = 표식). 내려서는 클립도, 바퀴의 클립도, 빈틈의 클립도 무릎을 댄 자세로 끝나고 다음 클립까지 그대로 있는다', iff('#lap', 0, at_pose(land, snd_at('ally_in')))])
    for n in (1, 2, 3):
        w(f'ally/ring/lap{n}', [f'# 시계 {n}바퀴의 제 몫(@s = 라이덴의 몸, 바퀴의 0틱)', sset('#alSt', RING), sset('#alG', 1), f'execute as {AL} run {clip(f"al_lap{n}")}'])
    w('ally/ring/rest', ['# 빈틈(@s = 라이덴의 몸): 일어나 플레이어의 오른쪽 앞으로 비켜서서 엎어진 라이덴을 지켜보고, 다음 바퀴의 앞에 제자리로 돌아와 무릎을 댄다(al_up). 그의 뒤에 그대로 있으면 라이덴 쪽으로 돌아선 카메라의 바로 앞이다', f'execute as {AL} run {clip("al_up")}'])
    assert api3.AL3['al_up'][0] <= api3.ev('p3_rift_open', 'back') + 2, '빈틈보다 길면 다음 바퀴의 0틱에 제자리에 없다'


# --------------------------------------------------------------------------------------------------------------- 카메라
def camera(w):
    c, step = api3.CAM3, round(api3.CAM3['step'] * 100)
    play, near, far = (round(c[k] * 100) for k in ('play', 'ally', 'clock'))
    w('ally/cam/tick', [f'# 플레이 카메라의 거리(@s = 몸, #cam 백분의 1칸): 홍련과 함께면 {c["ally"]}칸, 시계에서는 {c["clock"]}칸까지 한 틱에 {c["step"]}칸씩', iff('#cam', f'..{play - 1}', sset('#cam', play)), sset('#t', near), iff('#ph', api3.PH3['clock'], sset('#t', far)),
                        f'execute if score #cam {OBJ} = #t {OBJ} run return 0', f'execute if score #cam {OBJ} < #t {OBJ} run return run {fn("ally/cam/out")}', fn('ally/cam/in')])
    w('ally/cam/out', ['# 한 걸음 물러난다', add('#cam', step), fn('ally/cam/set')])
    w('ally/cam/in', ['# 한 걸음 다가온다', add('#cam', -step), fn('ally/cam/set')])
    w('ally/cam/set', ['# 받침의 크기(s)는 두고 거리(d)만 적는다', f'execute store result storage rlk:view ride.d double 0.01 run scoreboard players get #cam {OBJ}', 'function rlk:view/ride_apply'])
    w('ally/cam/off', [f'# 싸움을 떠나는 길마다: 다시 {c["play"]}칸(부르는 이 없음, 여러 번 불러도 된다). 장면이 카메라를 갖고 있으면 적어만 둔다: 장면이 돌려줄 때 읽는다', iff('#cam', f'..{play}', f'return run {sset("#cam", 0)}'), f'execute if score #cam {OBJ} matches 1.. run data modify storage rlk:view ride.d set value {num(c["play"])}d',
                       f'execute if score #cam {OBJ} matches 1.. unless entity @a[tag=rlk_mb_camh] unless score #ph {OBJ} matches {api3.PH3["over"]} run function rlk:view/ride_apply', sset('#cam', 0)])
