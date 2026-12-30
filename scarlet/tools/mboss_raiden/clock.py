"""마지막 10 %, 시계(#ph 7): 플레이어와 홍련이 등을 맞대고 선 둘레에 소용돌이 열두 개가 고리로 열리고, 보라색 빛이 시계 방향으로 그 앞을 지난다. 빛이 닿은 소용돌이에서 창이 나온다: 뒤의 여섯은 홍련이, 앞의 여섯은 플레이어가 막는다.
여섯 가운데 need 개를 막으면 바퀴의 끝에 라이덴이 제 소용돌이로 끌려 나와 빈틈이 되고(p3/opn/rift, 피해 more %), 그 뒤에 더 빠른 다음 바퀴가 온다. 못 막았으면 쉬지 않고 같은 바퀴가 다시 돈다. 셋째 빈틈에서 체력이 바닥에 닿거나 그 빈틈이 끝나면 싸움이 끝난다(p3/floor_hit · clock/back → end/start). 표는 api3.CLOCK3 · LAPS 다.

가운데는 표식 하나(blink.RING, 태그 rlk_rd_ring: 플레이어의 닷지도 이것을 본다)이고, 시계가 시작할 때 카메라가 보던 쪽을 본다. 자리 i 는 거기서 오른쪽으로 first + step·i 도다: 앞의 여섯은 화면의 앞에 있다. 라이덴은 그 쪽에서 조금 비켜 고리의 밖에 선다(blink.py 의 stand). 빛과 창은 모두 패턴의 틱으로 움직인다: 퍼펙트 패링에 세계가 멎으면 시계도 함께 멎는다.
"""
import math

from . import api, api3, blink, p1, p3
from .body import STO, WALKER
from .lib import (OBJ, CY, ARENA_M, AVATAR, BAL_HID, CLIPS, PB, PLAYER, PROTECT, sset, add, sop, fn, iff, ret, gate, num, play3, rig3, volt_ticks)
from .p3 import CLOCK
from .react import tail
from .rift import CHEST
from .thrust import LOCK, S, own_at

C, RING = api3.CLOCK3, blink.RING
DISPLAY, LIGHT, ARMS = '@e[type=minecraft:item_display,tag=rlk_rd_rg]', '@e[type=minecraft:item_display,tag=rlk_rd_lt]', '@e[type=minecraft:item_display,tag=rlk_rd_arm_{}]'
MADE = (2, 3, 5)                             # 막은 것으로 치는 결과: 막기, 퍼펙트, 퍼펙트 닷지. 그냥 피한 것(4)은 아니다. 막기(2)는 그 박에 F 를 한 번만 눌렀을 때만 센다(#parF cb): 가장 너그러운 난이도에서는 두드리는 F 도 가끔 2단계로 막는다
INNER = 0.45                                 # 빛은 소용돌이의 앞 이만큼에서 돈다
RIM = 21.6                                   # 가운데는 경기장의 가운데에서 이보다 멀리 서지 않는다: 고리가 다 들어가야 한다
LOOSE = 2.0                                  # 빈틈 동안 머물 수 있는 거리
PUSH, HOLD = 250, (400, 330)                 # 안쪽으로 미는 몫의 한도(1/1000칸/틱). 그래도 400 을 더 나가 있으면(달리기는 한 틱에 0.28칸이다) 330
FREE = 3                                     # 홍련의 창 뒤 이만큼에 F 를 풀어 준다
TILT = {4: 20, 7: -20}                       # 카메라에서 옆모습만 보이는 두 소용돌이의 그림만 조금 돌린다(도). 창과 별과 판정의 방향은 그대로 가운데다
SCORES = {'#ckN': '1 = 시계를 처음부터 다시 세운다(다음 틱에)', '#ckR': '1 = 소용돌이의 고리가 서 있다'}


def turned(i):
    return f' rotated ~{TILT[i]} ~' if i in TILT else ''


def angle(i):
    return C['first'] + C['step'] * i


def high(a):
    lo, hi = C['y']
    return lo + (hi - lo) * (1 - math.cos(math.radians(a))) / 2


def place(i, r=C['r']):
    """자리 i 의 소용돌이의 가운데, 고리의 가운데를 보고"""
    a = angle(i)
    return f'at {RING} rotated ~{num(a % 360)} 0 positioned ^ ^ ^{num(r)} positioned ~ {num(CY + high(a))} ~ rotated ~180 {round(math.degrees(math.atan2(high(a) - CHEST, r)))}'


def build(W):
    starts(W.w)
    rounds(W.w)
    stay(W.w)
    for n in (1, 2, 3):
        lap(W, n)


# --------------------------------------------------------------------------------------------------------------- 들어가고 나가기
def starts(w):
    w('clock/start', ['# 10 % 에 닿은 뒤의 첫 빈 틱(@s = 몸, ai3/due): 라이덴이 사라지고, 플레이어의 자리가 시계의 가운데가 된다', fn('core/pat/cut'), fn('clock/enter'), fn('clock/new')])
    w('clock/enter', [
        '# 시계로(@s = 몸): 이제부터 라이덴은 빈틈이 아니면 맞지 않고, 끊기지 않으며, 균형도 없다', sset('#ph', CLOCK), f'tag @s add {PROTECT}', *[f'tag @s remove {t}' for t in (BAL_HID, 'rlk_bal_pend')], *[f'scoreboard players set @s {k} 0' for k in ('balMax', 'bal', 'balT', 'balF')],
        'data remove storage rlk:bal brow', 'scoreboard players set #mbBalOff mb 1', *[sset(k, 0) for k in ('#rok', '#due', '#rdy', '#nx', '#rec', '#stg', '#opn', '#kd', '#kdm', '#skc', '#skd', '#tu', '#fs', '#free')], fn('p3/floor')])
    w('clock/new', ['# 시계를 새로 세운다(@s = 몸, #lap = 이 바퀴부터): 가운데를 정하고 라이덴이 앞 제자리로 간다. 소용돌이는 번개가 꽂히는 틱부터 열린다(clock/land)', sset('#ckN', 0), sset('#stg', 0), sset('#opn', 0), fn('clock/wipe'), fn('clock/set'), fn('ally/ring/out'), *blink.go('stand', out=blink.FIVE, into=blink.FIVE)])
    w('clock/set', [
        '# 가운데의 표식: 플레이어의 자리, 경기장의 끝이면 고리가 들어가도록 안쪽으로', f'execute at {AVATAR} positioned ~ {CY} ~ run summon minecraft:marker ~ ~ ~ {{Tags:["{blink.RING_TAG}","rlk_room","rlk_mb_aux"]}}',
        *[f'execute as {RING} at @s unless entity {ARENA_M[:-1]},distance=..{num(RIM)}] facing entity {ARENA_M} feet rotated ~ 0 run tp @s ^ ^ ^{d}' for d in (2, 1, 0.5, 0.5, 0.5)],
        '# 고리의 앞은 카메라가 보는 쪽이다', f'execute as {RING} at @s rotated as {PLAYER} run tp @s ~ ~ ~ ~ 0'])
    w('clock/land', ['# 라이덴이 앞 제자리에 나타나는 틱(@s = 몸, ai3/land): 고리가 아직 없으면 열고, 있으면 다음 바퀴를 기다린다', ret('#ckR', 1, fn('clock/round')), fn('clock/in')])
    w('clock/in', ['# 소용돌이 열둘이 차례로 열린다(@s = 몸; 소리와 자리는 p3/opn/k/p3_ring)', sset('#ckR', 1), *tail('p3_ring'), play3('p3_ring'), volt_ticks('p3_ring').get(0), fn('ally/ring/in')])
    n = C['n']
    for i in range(n):
        w(f'clock/ring/{i}', [f'# {i + 1}째로 열리는 소용돌이: 뒤의 {C["back"]}번 자리부터 시계 방향으로', *[f'execute {place((C["back"] + i) % n)}{turned((C["back"] + i) % n)} run {c}' for c in (fn('fx/p3/ring') + f' {{i:{(C["back"] + i) % n}}}', fn('fx/snd/p3/ring_open'))],
                                *([own_at(h, 34) for h in ('a1', 'a2', 'a3')] if i == 2 else [])])
    w('clock/wipe', ['# 고리와 빛과 가운데의 표식을 바로 치운다', sset('#ckR', 0), f'kill {DISPLAY}', f'kill {LIGHT}', f'kill {RING}'])
    w('clock/off', ['# 시계를 거둔다(부르는 이 없음, 여러 번 불러도 된다)', fn('clock/wipe'), sset('#lap', 0), sset('#ckN', 0), sset('#rok', 0)])
    w('clock/again', ['# 플레이어가 죽었거나 나갔다, 또는 /reload(@s = 몸): 하던 바퀴를 버리고 시계를 다시 세운다. 막아 낸 바퀴는 그대로다', fn('core/pat/cut'), f'tag @s add {PROTECT}', *[sset(k, 0) for k in ('#opn', '#nx', '#stg', '#rok')], fn('clock/wipe'), sset('#ckN', 1)])


# --------------------------------------------------------------------------------------------------------------- 바퀴와 바퀴의 사이
def rounds(w):
    first = api3.PAT3['lap1'].tid
    w('clock/state', ['# 바퀴도 빈틈도 아닌 틱(@s = 몸): 순간이동, 다시 세우기, 고리가 열리는 클립, 바퀴', ret('#bk', '1..', fn('ai3/blink')), ret('#ckN', 1, fn('clock/new')), iff('#stg', '1..', add('#stg', -1)), ret('#stg', '1..', fn('p3/opn/on')), fn('clock/round')])
    w('clock/round', ['# 바퀴가 시작된다(@s = 몸)', iff('#lap', 0, sset('#lap', 1)), sset('#rok', 0), sset('#fs', 0), f'tag @s add {PROTECT}', fn('p3/floor'), 'scoreboard players set #mbFloorHit mb 0', sset('#nx', first - 1), sop('#nx', '+=', '#lap'), fn('ai3/start')])
    w('clock/done', [f'# 바퀴가 끝났다(@s = 몸): {C["need"]}개를 막았으면 빈틈, 아니면 이 틱에 같은 바퀴가 다시', fn('core/pat/off'), ret('#rok', f'{C["need"]}..', fn('clock/open')), fn('clock/round')])
    w('clock/open', ['# 다 막았다(@s = 몸): 창을 놓지 못한 라이덴이 제 소용돌이로 끌려 나온다. 셋째 바퀴였으면 고리도 함께 닫힌다', f'kill {LIGHT}', *[iff('#lap', '3..', c) for c in (sset('#ckR', 0), fn('fx/p3/ring_shut'), f'execute at {RING} positioned ~ ~1.2 ~ run {fn("fx/snd/p3/ring_shut")}')], f'execute at {RING} positioned ~ ~1.2 ~ run {fn("fx/snd/p3/lap")}', f'tag @s remove {PROTECT}', 'scoreboard players set #mbFloorHit mb 0', fn('ally/ring/rest'), fn('p3/opn/rift')])
    w('clock/back', ['# 빈틈이 끝났다(@s = 몸, p3/opn/end): 셋째였으면 싸움이 끝나고, 아니면 앞 제자리로 돌아가 다음 바퀴다', f'tag @s add {PROTECT}', sset('#stg', 0), sset('#rec', 0), ret('#lap', '3..', fn('end/start')), add('#lap'), *blink.go('stand', out=blink.FIVE, into=blink.FIVE)])
    w('clock/free', ['# 홍련의 창이 지났다(@s = 몸): 그 박에 함께 누른 F 는 막은 F 와 같다. 패링의 쿨타임이 여기서 끝나고(parLk: player/def/press) 다음 F 를 받는다. 이 사이에 둘 이상 눌렀으면(#parF cb: 두드리기) 아니다',
                     'execute if score #parF cb matches 2.. run return run scoreboard players set #parF cb 0', 'scoreboard players set #parF cb 0', 'scoreboard players set #parB cb 0', 'scoreboard players set #parN cb 0',
                     'execute store result score #now cb run time query gametime', 'scoreboard players operation #now cb -= #btAdj cb', f'execute as {PLAYER} if score @s parLk > #now cb run scoreboard players operation @s parLk = #now cb'])


# --------------------------------------------------------------------------------------------------------------- 가운데에 머문다
def stay(w):
    lim = round(C['stay'] * 1000)
    near = lambda v: f'{AVATAR[:-1]},distance=..{num(v)}]'      # noqa: E731
    w('clock/stay', [f'# 시계의 틱의 끝(@s = 몸): 플레이어가 가운데에서 {num(C["stay"])}칸 밖이면 안쪽으로 민다. 빈틈 동안은 {num(LOOSE)}칸', 'execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0', 'execute if entity @a[tag=rlk_mb_camh] run return 0',
                     sset('#t2', lim), iff('#opn', '1..', sset('#t2', round(LOOSE * 1000))), iff('#opn', '1..', f'execute at {RING} if entity {near(LOOSE)} run return 0'), f'execute as {RING} at @s unless entity {near(C["stay"])} run {fn("clock/pull")}'])
    w('clock/pull', [
        '# @s = 가운데의 표식, #t2 = 머무는 거리(1/1000칸). 거리의 규칙(core/sep)과 같은 셈이고 미는 쪽만 안이다', 'scoreboard players set #mbPlG mb -1', 'execute unless function rlk:mboss/mv/plpos run return 0',
        *[f'execute store result score #bx_p{a} {OBJ} run data get entity @s Pos[{i}] 1000' for a, i in (('x', 0), ('z', 2))], sop('#bx_qx', '=', '#bx_px'), sop('#bx_qx', '-=', '#mbPX', 'mb'), sop('#bx_qz', '=', '#bx_pz'), sop('#bx_qz', '-=', '#mbPZ', 'mb'),
        *[f'execute unless score #bx_q{a} {OBJ} matches -8000..8000 run return 0' for a in 'xz'], sop('#bx_n', '=', '#bx_qx'), sop('#bx_n', '*=', '#bx_qx'), sop('#bx_k', '=', '#bx_qz'), sop('#bx_k', '*=', '#bx_qz'), sop('#bx_n', '+=', '#bx_k'),
        sset('#bx_r', 0), fn('core/sep/root'), sop('#bx_d', '=', '#bx_r'), sop('#bx_p', '=', '#bx_d'), sop('#bx_p', '-=', '#t2'), iff('#bx_p', '..0', 'return 0'), iff('#bx_p', f'{HOLD[0]}..', sset('#t2', 0)), iff('#bx_p', f'{PUSH + 1}..', sset('#bx_p', PUSH)), iff('#t2', 0, sset('#bx_p', HOLD[1])),
        *[c for a in 'xz' for c in (sop('#bx_k', '=', f'#bx_q{a}'), sop('#bx_k', '*=', '#c5'), sop('#bx_k', '*=', '#c10'), sop('#bx_k', '/=', '#bx_d'), f'execute store result storage {STO}.{a} double 0.001 run scoreboard players get #bx_k {OBJ}')],
        'function rlk:player/shift/on', f'execute if entity {WALKER} run {fn("clock/step")} with storage {STO}', f'execute if entity {WALKER} run function rlk:player/shift/off', 'scoreboard players set #mbPlG mb -1'])
    chk = lambda c: f'$execute at {WALKER} positioned ~$(x) ~ ~$(z) run {c}'      # noqa: E731
    w('clock/step', ['# {x,z} 아바타를 안으로 0.05칸 민다. 거리의 규칙의 걸음(core/sep/step)과 같고, 라이덴이 설 수 있는 곳인지는 묻지 않는다: 플레이어는 그보다 밖(경기장의 끝)에서도 시계를 시작할 수 있고, 거기서도 가운데로 와야 한다', 'scoreboard players set #pkbBlocked tmp 0', chk('function rlk:player/knockback/check'),
                     'execute if score #pkbBlocked tmp matches 1 run return 0', f'$execute at {WALKER} run tp {WALKER} ~$(x) ~ ~$(z)', add('#bx_d', 50), add('#bx_p', -50), f'$execute if score #bx_p {OBJ} matches 1.. run {fn("clock/step")} {{x:$(x),z:$(z)}}'])


# --------------------------------------------------------------------------------------------------------------- 한 바퀴
def lap(W, n):
    key, d = f'lap{n}', api3.LAPS[n - 1]
    p = api3.PAT3[key]
    pb, hits, evs = PB(f'p3_{key}', W, p, ()), api3.HITS3[key], CLIPS[p.clip][2]
    pb.at(0, fn(f'ally/ring/lap{n}'), f'execute unless entity {LIGHT[:-1]},limit=1] {lit(0, d)} run {fn("fx/p3/light")}')
    pb.at(1, f'execute as {LIGHT} run data modify entity @s teleport_duration set value 1')
    for t in range(1, pb.len + 1):
        pb.at(t, f'execute {lit(t, d)} run tp {LIGHT} ~ ~ ~ ~ ~')
    pb.at(3, [own_at(h, pb.len) for h in ('a1', 'a2', 'a3')])          # 돌아오는 바퀴에서는 앞의 것이 닫히는 틱에 새로 열린다
    p3.charge(pb)
    for j in range(C['n']):
        i, t, arm = (C['back'] + j) % C['n'], S['hit'] + d * j, f't{j % 3 + 1}'
        hers = j < C['n'] // 2
        at = place(i)
        pb.at(t - S['hit'], fn('fx/p3/ring_flare') + f' {{i:{i}}}')
        pb.at(t - p1.CUE_SWING, gate(at, fn('fx/snd/p3/thrust')))
        if hers:
            pb.at(t - S['hit'], gate(at, rig3(f'arm/{arm}s')))
            pb.at(t, *[gate(f'{at} positioned ^ ^ ^{num(S["short"])}', c) for c in (fn('fx/p3/ally_block'), fn('fx/snd/p3/ally_block'))])
            pb.at(t + FREE, fn('clock/free'))
        else:
            blow(pb, W, j - C['n'] // 2 + 1, i, t, arm, hits, evs)
    pb.at(pb.len, fn('clock/done'))
    pb.write()


def lit(t, d):
    """빛의 t 틱의 자리와 가는 쪽"""
    a = angle(C['back']) + C['step'] * t / d
    return f'at {RING} rotated ~{num(a % 360, 1)} 0 positioned ^ ^ ^{num(C["r"] - INNER)} positioned ~ {num(CY + high(a))} ~ rotated ~90 0'


def blow(pb, W, m, i, t, arm, hits, evs):
    """플레이어의 m 째 창: 자리는 그대로고, 겨눔이 잠길 때까지 창이 그를 따라 돈다"""
    at, h = place(i), hits[m - 1]
    head, pitch = at.split(' rotated ~180 ')
    aim = f'{head} facing entity {AVATAR} feet rotated ~ {pitch}'
    pb.at(t - S['hit'], gate(aim, rig3(f'arm/{arm}')))
    pb.rng(t - S['hit'] + 1, t - LOCK, gate(aim, f'tp {ARMS.format(arm)} ~ ~ ~ ~ ~'))
    if f's{m}' in evs:
        pb.at(evs[f's{m}'], [gate(f'{at} positioned ^ ^ ^0.3', c) for c in (api.STAR, api.STAR_SND)])
    way = f'at {RING} rotated ~{num((angle(i) + 180) % 360)} 0'
    pb.at(t - 1, p1.lay(pb.key, h, where=way, kbdir=1), 'function rlk:mboss/opts_reset')
    pb.at(t, *[gate(f'at {AVATAR} positioned ~ {num(CY + p1.ARC_TOP)} ~', c) for c in (api.snd('zap'), api.fx('arc', r=p1.ARC))])
    pb.before(t + 1, fn('core/ev'), *[iff('#res', r, ('execute unless score #parF cb matches 2.. run ' if r == 2 else '') + add('#rok')) for r in MADE], iff('#res', '1..3', fn(f'p/{pb.key}/met/{m}')), 'scoreboard players set #parF cb 0')
    p1.met(pb, W, m, 0, False, p3.STRUCK, f'at {AVATAR} rotated as {RING} rotated ~{num(angle(i) % 360)} 0 positioned ^ ^1.3 ^{num(p1.MET)}')
