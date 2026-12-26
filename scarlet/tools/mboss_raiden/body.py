"""몸과 아바타의 거리: 둘의 가운데는 바닥에서 재어 api.BODY['rule'] 칸보다 가까워지지 않는다(홍련의 싸움과 같은 규칙과 값).

싸우는 틱의 끝에 돈다(core/fight → core/body). 라이덴의 걸음은 모두 거리를 재고 가므로(core/go/**) 그녀가 아바타를 밟는 일은 없고, 아바타가 걸어
들어오는 것만 여기서 막는다: 규칙보다 가까우면 모자란 만큼, 한 틱에 api.BODY['push'] 칸까지, 0.05칸씩 재어 가며 똑바로 밀어낸다. near 칸 안에서는
아바타의 이동(Motion)에서 그녀 쪽으로 더 들어오는 몫만 뺀다. 죽었거나 카메라에 잡혀 있을 때는 돌지 않는다.

쉬는 때: 순간이동으로 몸이 감춰진 동안(#gone 1)과 `#free` 가 1 이상인 동안. `#free` 는 패턴이 세운다: 어느 틱에 N 으로 두면 그 틱부터 N틱 동안 이 규칙도, 플레이어 쪽의
1.4칸 규칙(꼬리표 api.BODY_TAG)도 쉰다. 지나가며 베기의 달리는 동안과 내려꽂기의 공중에 있는 동안에 쓴다. core/fight 가 틱마다 줄이고(core/free), 끊기면 core/blink/off 가 0으로 한다.
"""
from . import api
from .lib import OBJ, CY, CM, AT, AVATAR, sset, add, sop, fn, iff, gate, num

RULE, NEAR, PUSH = (api.BODY[k] for k in ('rule', 'near', 'push'))
AV = '@e[tag=rlk_av,limit=1]'
FRONT = 'rlk_rd_bx'                                  # 그녀의 앞 한 칸의 표식(한 함수 안에서 만들고 지운다)
FRONT_M = f'@e[type=minecraft:marker,tag={FRONT},limit=1]'
STO = f'{api.STORE} bx'
WALKER = '524c4b50-4d52-4947-8000-000000000030'      # 아바타를 옮기는 쪽(player/shift/on · off)
MARGIN = 10                                          # 1/1000칸: 자리를 정수로 읽으므로 규칙보다 이만큼 더 민다
ROOT_STEPS = 6
DV = 40                                              # 아바타의 빠르기를 이만큼까지만 믿는다(1/100칸/틱): 닷지의 한 틱에 튀어 나가지 않는다


def build(W):
    w = W.w
    w('core/body', [
        '# 싸우는 틱의 끝(@s = 몸, at 그 자리): 아바타가 가까이 있을 때만 거리를 지킨다',
        f'execute positioned ~ {CY} ~ if entity @e[tag=rlk_body,distance=..{num(NEAR + 0.15, 2)}] run {fn("core/sep/go")}'])
    w('core/free', [
        '# 몸의 규칙이 쉬는 한 틱(@s = 몸, #free = 이 틱을 넣어 남은 틱): 플레이어 쪽의 규칙도 함께 쉰다', add('#free', -1), f'tag @s remove {api.BODY_TAG}',
        f'execute if score #free {OBJ} matches ..0 if score #gone {OBJ} matches 0 run tag @s add {api.BODY_TAG}'])
    root(w)
    sep(w, 'core/sep', RULE, NEAR, PUSH)
    walk(w)


def root(w):
    lines = ['# #bx_r = #bx_n 의 제곱근 (400 ~ 3100000, 오차 1 안쪽): 1600 에서 시작하는 뉴턴의 방법', sset('#bx_r', 1600)]
    for _ in range(ROOT_STEPS):
        lines += [sop('#bx_k', '=', '#bx_n'), sop('#bx_k', '/=', '#bx_r'), sop('#bx_r', '+=', '#bx_k'), sop('#bx_r', '/=', '#c2')]
    w('core/sep/root', lines)
    w('core/sep/step', [
        '# {x,z} 아바타를 0.05칸 밀어낸다. 막혔거나 경기장 밖이면 여기서 끝난다',
        'scoreboard players set #pkbBlocked tmp 0',
        f'$execute at {WALKER} positioned ~$(x) ~ ~$(z) run function rlk:player/knockback/check',
        'execute if score #pkbBlocked tmp matches 1 run return 0',
        f'$execute at {WALKER} positioned ~$(x) ~ ~$(z) positioned ~ {CY} ~ unless function rlk:mboss/mv/ok run return 0',
        f'$execute at {WALKER} run tp {WALKER} ~$(x) ~ ~$(z)',
        f'scoreboard players add #bx_d {OBJ} 50', f'scoreboard players remove #bx_p {OBJ} 50',
        f'$execute if score #bx_p {OBJ} matches 1.. run {fn("core/sep/step")} {{x:$(x),z:$(z)}}'])


def sep(w, to, rule_, near_, push_):
    """규칙 하나: <to>/{go,face,push,motion}. 아바타가 near_ 칸 안에 있는 틱에 <to>/go 를 부른다(@s = 몸). 제곱근과 밀어내는 걸음은 core/sep/{root,step} 을 함께 쓴다."""
    rule, near, push = int(round(rule_ * 1000)) + MARGIN, int(round(near_ * 1000)), int(round(push_ * 1000))
    box = near + 750
    w(f'{to}/go', [
        f'# @s = 몸, 아바타가 가까이 있다. {num(rule_)}칸보다 가까우면 아바타를 똑바로 밀어낸다(1/1000칸으로 셈한다)',
        'execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0',
        'execute if entity @a[tag=rlk_mb_camh] run return 0',
        'scoreboard players set #mbPlG mb -1',
        'execute unless function rlk:mboss/mv/plpos run return 0',
        f'execute store result score #bx_px {OBJ} run data get entity @s Pos[0] 1000',
        f'execute store result score #bx_pz {OBJ} run data get entity @s Pos[2] 1000',
        sop('#bx_qx', '=', '#mbPX', 'mb'), sop('#bx_qx', '-=', '#bx_px'), sop('#bx_qz', '=', '#mbPZ', 'mb'), sop('#bx_qz', '-=', '#bx_pz'),
        f'execute unless score #bx_qx {OBJ} matches -{box}..{box} run return 0',
        f'execute unless score #bx_qz {OBJ} matches -{box}..{box} run return 0',
        sop('#bx_n', '=', '#bx_qx'), sop('#bx_n', '*=', '#bx_qx'), sop('#bx_k', '=', '#bx_qz'), sop('#bx_k', '*=', '#bx_qz'), sop('#bx_n', '+=', '#bx_k'),
        f'execute if score #bx_n {OBJ} matches {near * near}.. run return 0',
        sset('#bx_r', 0),
        f'execute if score #bx_n {OBJ} matches 400.. run {fn("core/sep/root")}',
        sop('#bx_d', '=', '#bx_r'),
        '# 한가운데에 겹쳤으면 그녀가 보는 쪽으로 민다',
        f'execute if score #bx_d {OBJ} matches ..9 run return run {fn(f"{to}/face")}',
        sop('#bx_ux', '=', '#bx_qx'), sop('#bx_ux', '*=', '#c1000'), sop('#bx_ux', '/=', '#bx_d'),
        sop('#bx_uz', '=', '#bx_qz'), sop('#bx_uz', '*=', '#c1000'), sop('#bx_uz', '/=', '#bx_d'),
        fn(f'{to}/push')])
    w(f'{to}/face', [
        '# @s = 몸, 아바타가 거의 한가운데에 있다: 나가는 길은 그녀가 보는 쪽이다',
        f'kill @e[type=minecraft:marker,tag={FRONT}]',
        f'execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {{Tags:["{FRONT}","rlk_room","rlk_mb_aux"]}}',
        f'execute store result score #bx_ux {OBJ} run data get entity {FRONT_M} Pos[0] 1000',
        f'execute store result score #bx_uz {OBJ} run data get entity {FRONT_M} Pos[2] 1000',
        f'kill {FRONT_M}', sop('#bx_ux', '-=', '#bx_px'), sop('#bx_uz', '-=', '#bx_pz'), fn(f'{to}/push')])
    w(f'{to}/push', [
        '# @s = 몸. #bx_d = 거리(1/1000칸), #bx_ux #bx_uz = 그녀에게서 아바타 쪽(천분율)',
        sset('#bx_p', rule), sop('#bx_p', '-=', '#bx_d'),
        f'execute if score #bx_p {OBJ} matches {push + 1}.. run {sset("#bx_p", push)}',
        *[c for a in 'xz' for c in (
            sop('#bx_k', '=', f'#bx_u{a}'), sop('#bx_k', '*=', '#c5'), sop('#bx_k', '/=', '#c100'),
            f'execute store result storage {STO}.{a} double 0.001 run scoreboard players get #bx_k {OBJ}')],
        f'execute if score #bx_p {OBJ} matches 1.. run function rlk:player/shift/on',
        f'execute if entity {WALKER} run {fn("core/sep/step")} with storage {STO}',
        f'execute if entity {WALKER} run function rlk:player/shift/off',
        f'execute if entity {AV} run {fn(f"{to}/motion")}',
        'scoreboard players set #mbPlG mb -1'])
    w(f'{to}/motion', [
        '# @s = 몸. 아바타의 이동에서, 이 틱이 끝날 때 규칙보다 더 가까워질 몫만 뺀다 (칸/틱 x 10000)',
        f'execute store result score #bx_mx {OBJ} run data get entity {AV} Motion[0] 10000',
        f'execute store result score #bx_mz {OBJ} run data get entity {AV} Motion[2] 10000',
        sop('#bx_in', '=', '#bx_mx'), sop('#bx_in', '*=', '#bx_ux'), sop('#bx_k', '=', '#bx_mz'), sop('#bx_k', '*=', '#bx_uz'),
        sop('#bx_in', '+=', '#bx_k'), sop('#bx_in', '/=', '#cn1000'),
        sop('#bx_al', '=', '#bx_d'), f'scoreboard players remove #bx_al {OBJ} {rule}', sop('#bx_al', '*=', '#c10'),
        f'execute if score #bx_al {OBJ} matches ..-1 run {sset("#bx_al", 0)}',
        f'execute if score #bx_in {OBJ} <= #bx_al {OBJ} run return 0',
        sop('#bx_in', '-=', '#bx_al'),
        *[c for a in 'xz' for c in (sop('#bx_k', '=', f'#bx_u{a}'), sop('#bx_k', '*=', '#bx_in'), sop('#bx_k', '/=', '#c1000'), sop(f'#bx_m{a}', '+=', '#bx_k'))],
        f'execute store result entity {AV} Motion[0] double 0.0001 run scoreboard players get #bx_mx {OBJ}',
        f'execute store result entity {AV} Motion[2] double 0.0001 run scoreboard players get #bx_mz {OBJ}'])


def walk(w):
    """거리를 재는 것(core/dist)과 라이덴의 걸음(core/go/**). 거리와 빠르기의 단위는 1/100칸."""
    near, far, stop = (CM(x) for x in (api.NEAR, api.FAR, api.LUNGE_STOP))
    square = lambda k, i: [f'execute store result score {k} {OBJ} run data get entity {AVATAR} Pos[{i}] 100',      # noqa: E731
                           f'execute store result score #t {OBJ} run data get entity @s Pos[{i}] 100', sop(k, '-=', '#t'), sop(k, '*=', k)]
    w('core/dist', [
        '# #d = 몸에서 아바타까지 바닥에서 잰 거리 (1/100칸; @s = 몸). 앞 틱의 거리에서 제 걸음을 뺀 것(#dpr)에서 시작하므로 뉴턴의 방법 한 번이면 된다(걷고 달리는 아바타에게 0.02칸 안쪽)',
        f'# #dv = 아바타가 앞 틱부터 멀어진 거리({num(DV / 100)}칸까지). 이어 재지 않았으면 0',
        f'execute if score #dc {OBJ} = #clk {OBJ} run return 0', *square('#dx', 0), *square('#dz', 2), sop('#dx', '+=', '#dz'),
        add('#dc'), f'execute unless score #dc {OBJ} = #clk {OBJ} run {fn("core/dist0")}', iff('#dpr', '..0', sset('#dpr', 1)),
        sop('#d', '=', '#dx'), sop('#d', '/=', '#dpr'), sop('#d', '+=', '#dpr'), sop('#d', '/=', '#c2'),
        sop('#dv', '=', '#d'), sop('#dv', '-=', '#dpr'), iff('#dv', f'{DV + 1}..', sset('#dv', DV)), sop('#dpr', '=', '#d')])
    w('core/dist0', ['# 앞 틱에 재지 않았다: 처음부터 셈한다 (#dx = 거리의 제곱, #dpr = 그 제곱근)', sop('#dc', '=', '#clk'), sset('#dpr', 1000),
                     *[x for _ in range(6) for x in (sop('#t', '=', '#dx'), sop('#t', '/=', '#dpr'), sop('#dpr', '+=', '#t'), sop('#dpr', '/=', '#c2'))]])
    top = (max(CM(x) for x in (api.STEP, api.BACK, api.LUNGE, api.WALK_SPEED)) - 1) // 10
    w('core/go/mv', [f'# 부른 쪽이 보는 방향으로 #v (1/100칸, {top + 1}0까지) 걷는다(@s = 몸, 몸의 방향은 그대로). 막혔거나 경기장의 끝이면 서 있는다',
                     *[iff('#v', f'{k}1..{k + 1}0', f'return run {fn(f"core/go/v/{k}")}') for k in range(1, top + 1)], fn('core/go/v/0')])
    for k in range(top + 1):
        w(f'core/go/v/{k}', [f'# {num(k / 10 + 0.01)} ~ {num(k / 10 + 0.1)}칸 앞으로: 0.02칸씩', *[
            f'execute if score #v {OBJ} matches {v - 1}..{v} positioned ^ ^ ^{num(v / 100)} if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~' for v in range(k * 10 + 2, k * 10 + 11, 2)]])
    toward, away, front = (gate(how, fn('core/go/mv')) for how in (f'at @s facing entity {AVATAR} feet rotated ~ 0', f'at @s facing entity {AVATAR} feet rotated ~180 0', AT))
    still = iff('#gone', 1, 'return 0')         # 감춰진 동안에는 걷지 않는다: 번개가 꽂히고 허물이 모이는 바로 그 자리에 나타난다
    w('core/go/to', ['# 아바타 쪽으로 #v 만큼(@s = 몸). 몸이 감춰져 있으면 그 자리에 있는다', still, sop('#dpr', '-=', '#v'), toward])
    w('core/go/from', ['# 아바타 반대쪽으로 #v 만큼(@s = 몸). 몸이 감춰져 있으면 그 자리에 있는다', still, sop('#dpr', '+=', '#v'), away])
    pace = lambda to, cap: [sop('#v', '=', '#d'), to, sop('#v', '/=', '#left'), sop('#v', '+=', '#dv'), cap]      # noqa: E731
    w('core/go/pace', [
        '# #v = 발을 떼는 틱이 끝날 때 #to 에 닿을 빠르기: 남은 길을 남은 틱(#left)으로 나누고, 아바타가 멀어지는 빠르기(#dv)를 더한다. 0 이상, #cap 까지',
        *pace(sop('#v', '-=', '#to'), sop('#v', '<', '#cap')), iff('#v', '..-1', sset('#v', 0))])
    step = lambda top: [*pace(add('#v', -stop), iff('#v', f'{top + 1}..', sset('#v', top))), iff('#v', '..0', 'return 0')]      # noqa: E731
    w('core/go/in_go', [f'# {num(api.LUNGE_STOP)}칸까지 다가서는 걸음(@s = 몸): core/go/pace 와 같은 셈', *step(CM(api.STEP)), fn('core/go/to')])
    w('core/go/lunge_go', [f'# {num(api.LUNGE_STOP)}칸까지 곧게 내딛는 걸음(@s = 몸): core/go/pace 와 같은 셈', *step(CM(api.LUNGE)), sop('#dpr', '-=', '#v'), front])
    w('core/go/back', [
        f'# 너무 가깝다(@s = 몸): {num(api.NEAR)}칸까지 물러선다', sset('#v', near), sop('#v', '-=', '#d'), iff('#v', f'{CM(api.BACK) + 1}..', sset('#v', CM(api.BACK))), add_left(), fn('core/go/from')])
    calm = lambda a, b: gate(f'at @s positioned ~ {CY} ~ if entity {within(a, b + 0.01)} if score #left {OBJ} matches 2..', 'return run ' + add('#left', -1))      # noqa: E731
    back, on = iff('#d', f'..{near - 1}', f'return run {fn("core/go/back")}'), lambda d, go: iff('#d', f'{d + 1}..', fn(f'core/go/{go}'))
    w('core/go/in', [
        f'# 발을 떼는 틱(@s = 몸, #left = 이 틱까지 남은 틱): 아바타가 {num(api.FAR)}칸보다 멀면 {num(api.LUNGE_STOP)}칸까지 다가서고, {num(api.NEAR)}칸보다 가까우면 물러선다. 그 사이면 재지도 않는다',
        calm(api.NEAR, api.FAR), fn('core/dist'), back, on(far, 'in_go'), add_left()])
    w('core/go/last', [
        f'# 타격 앞 마지막으로 발을 떼는 틱(@s = 몸), 겨눔을 잠그기 전: {num(api.LUNGE_STOP)}칸보다 멀면 다가선다', calm(api.NEAR, api.LUNGE_STOP), fn('core/dist'), back, on(stop, 'in_go'), add_left()])
    w('core/go/lunge', [
        f'# 겨눔을 잠근 뒤에 내딛는 틱(@s = 몸): 보는 쪽으로 곧게, {num(api.LUNGE_STOP)}칸에서 멈춘다', calm(0, api.LUNGE_STOP), fn('core/dist'), on(stop, 'lunge_go'), add_left()])


def within(a, b):
    """부른 자리에서 a ~ b칸에 있는 아바타의 선택자(뛰어오른 만큼은 멀게 나온다): core/dist 로 재지 않아도 되는 틱을 가린다. 재는 데 스무 줄이 든다."""
    return f'@e[tag=rlk_body,distance={num(a) if a else ""}..{num(b)},limit=1]'


def add_left():
    return f'execute if score #left {OBJ} matches 2.. run scoreboard players remove #left {OBJ} 1'
