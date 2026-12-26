"""몸과 아바타의 거리: 둘의 가운데는 바닥에서 재어 api.BODY['rule'] 칸보다 가까워지지 않는다(홍련의 싸움과 같은 규칙과 값).

싸우는 틱의 끝에 돈다(core/fight → core/body). 라이덴의 걸음은 모두 거리를 재고 가므로(core/go/**) 그녀가 아바타를 밟는 일은 없고, 아바타가 걸어
들어오는 것만 여기서 막는다: 규칙보다 가까우면 모자란 만큼, 한 틱에 api.BODY['push'] 칸까지, 0.05칸씩 재어 가며 똑바로 밀어낸다. near 칸 안에서는
아바타의 이동(Motion)에서 그녀 쪽으로 더 들어오는 몫만 뺀다. 죽었거나 카메라에 잡혀 있을 때는 돌지 않는다.
"""
from . import api
from .lib import OBJ, CY, AVATAR, sset, sop, fn, num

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
    lines = ['# #bx_r = #bx_n 의 제곱근 (400 ~ 3100000, 오차 1 안쪽): 1600 에서 시작하는 뉴턴의 방법', sset('#bx_r', 1600)]
    for _ in range(ROOT_STEPS):
        lines += [sop('#bx_k', '=', '#bx_n'), sop('#bx_k', '/=', '#bx_r'), sop('#bx_r', '+=', '#bx_k'), sop('#bx_r', '/=', '#c2')]
    w('core/sep/root', lines)
    rule, near, push = int(round(RULE * 1000)) + MARGIN, int(round(NEAR * 1000)), int(round(PUSH * 1000))
    w('core/sep/go', [
        f'# @s = 몸, 아바타가 가까이 있다. {num(RULE)}칸보다 가까우면 아바타를 똑바로 밀어낸다(1/1000칸으로 셈한다)',
        'execute unless entity @a[tag=player,scores={dead=0},limit=1] run return 0',
        'execute if entity @a[tag=rlk_mb_camh] run return 0',
        'scoreboard players set #mbPlG mb -1',
        'execute unless function rlk:mboss/mv/plpos run return 0',
        f'execute store result score #bx_px {OBJ} run data get entity @s Pos[0] 1000',
        f'execute store result score #bx_pz {OBJ} run data get entity @s Pos[2] 1000',
        sop('#bx_qx', '=', '#mbPX', 'mb'), sop('#bx_qx', '-=', '#bx_px'), sop('#bx_qz', '=', '#mbPZ', 'mb'), sop('#bx_qz', '-=', '#bx_pz'),
        f'execute unless score #bx_qx {OBJ} matches -2500..2500 run return 0',
        f'execute unless score #bx_qz {OBJ} matches -2500..2500 run return 0',
        sop('#bx_n', '=', '#bx_qx'), sop('#bx_n', '*=', '#bx_qx'), sop('#bx_k', '=', '#bx_qz'), sop('#bx_k', '*=', '#bx_qz'), sop('#bx_n', '+=', '#bx_k'),
        f'execute if score #bx_n {OBJ} matches {near * near}.. run return 0',
        sset('#bx_r', 0),
        f'execute if score #bx_n {OBJ} matches 400.. run {fn("core/sep/root")}',
        sop('#bx_d', '=', '#bx_r'),
        '# 한가운데에 겹쳤으면 그녀가 보는 쪽으로 민다',
        f'execute if score #bx_d {OBJ} matches ..9 run return run {fn("core/sep/face")}',
        sop('#bx_ux', '=', '#bx_qx'), sop('#bx_ux', '*=', '#c1000'), sop('#bx_ux', '/=', '#bx_d'),
        sop('#bx_uz', '=', '#bx_qz'), sop('#bx_uz', '*=', '#c1000'), sop('#bx_uz', '/=', '#bx_d'),
        fn('core/sep/push')])
    w('core/sep/face', [
        '# @s = 몸, 아바타가 거의 한가운데에 있다: 나가는 길은 그녀가 보는 쪽이다',
        f'kill @e[type=minecraft:marker,tag={FRONT}]',
        f'execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1 run summon minecraft:marker ~ ~ ~ {{Tags:["{FRONT}","rlk_room","rlk_mb_aux"]}}',
        f'execute store result score #bx_ux {OBJ} run data get entity {FRONT_M} Pos[0] 1000',
        f'execute store result score #bx_uz {OBJ} run data get entity {FRONT_M} Pos[2] 1000',
        f'kill {FRONT_M}', sop('#bx_ux', '-=', '#bx_px'), sop('#bx_uz', '-=', '#bx_pz'), fn('core/sep/push')])
    w('core/sep/push', [
        '# @s = 몸. #bx_d = 거리(1/1000칸), #bx_ux #bx_uz = 그녀에게서 아바타 쪽(천분율)',
        sset('#bx_p', rule), sop('#bx_p', '-=', '#bx_d'),
        f'execute if score #bx_p {OBJ} matches {push + 1}.. run {sset("#bx_p", push)}',
        *[c for a in 'xz' for c in (
            sop('#bx_k', '=', f'#bx_u{a}'), sop('#bx_k', '*=', '#c5'), sop('#bx_k', '/=', '#c100'),
            f'execute store result storage {STO}.{a} double 0.001 run scoreboard players get #bx_k {OBJ}')],
        f'execute if score #bx_p {OBJ} matches 1.. run function rlk:player/shift/on',
        f'execute if entity {WALKER} run {fn("core/sep/step")} with storage {STO}',
        f'execute if entity {WALKER} run function rlk:player/shift/off',
        f'execute if entity {AV} run {fn("core/sep/motion")}',
        'scoreboard players set #mbPlG mb -1'])
    w('core/sep/step', [
        '# {x,z} 아바타를 0.05칸 밀어낸다. 막혔거나 경기장 밖이면 여기서 끝난다',
        'scoreboard players set #pkbBlocked tmp 0',
        f'$execute at {WALKER} positioned ~$(x) ~ ~$(z) run function rlk:player/knockback/check',
        'execute if score #pkbBlocked tmp matches 1 run return 0',
        f'$execute at {WALKER} positioned ~$(x) ~ ~$(z) positioned ~ {CY} ~ unless function rlk:mboss/mv/ok run return 0',
        f'$execute at {WALKER} run tp {WALKER} ~$(x) ~ ~$(z)',
        f'scoreboard players add #bx_d {OBJ} 50', f'scoreboard players remove #bx_p {OBJ} 50',
        f'$execute if score #bx_p {OBJ} matches 1.. run {fn("core/sep/step")} {{x:$(x),z:$(z)}}'])
    w('core/sep/motion', [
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
    walk(w)


def walk(w):
    """거리를 재는 것(core/dist)과 라이덴의 걸음(core/go/**). 거리와 빠르기의 단위는 1/100칸."""
    near, far, stop = (int(round(x * 100)) for x in (api.NEAR, api.FAR, api.LUNGE_STOP))
    root = lambda n: [x for _ in range(n) for x in (sop('#t', '=', '#t2'), sop('#t', '/=', '#d'), sop('#d', '+=', '#t'), sop('#d', '/=', '#c2'))]      # noqa: E731
    w('core/dist', [
        '# #d = 몸에서 아바타까지 바닥에서 잰 거리 (1/100칸, 1 이상; @s = 몸). 앞 틱에 잰 값에서 이어 셈하므로 뉴턴의 방법 두 번이면 된다',
        '# #dv = 아바타가 앞 틱부터 멀어진 거리(라이덴의 걸음은 뺀 것). 이어 재지 않았으면 0',
        f'execute if score #dc {OBJ} = #clk {OBJ} run return 0',
        f'execute store result score #dx {OBJ} run data get entity {AVATAR} Pos[0] 100', f'execute store result score #t {OBJ} run data get entity @s Pos[0] 100',
        sop('#dx', '-=', '#t'),
        f'execute store result score #dz {OBJ} run data get entity {AVATAR} Pos[2] 100', f'execute store result score #t {OBJ} run data get entity @s Pos[2] 100',
        sop('#dz', '-=', '#t'),
        sop('#t2', '=', '#dx'), sop('#t2', '*=', '#dx'), sop('#t', '=', '#dz'), sop('#t', '*=', '#dz'), sop('#t2', '+=', '#t'),
        sop('#t', '=', '#clk'), sop('#t', '-=', '#dc'), sop('#dc', '=', '#clk'),
        sop('#t3', '=', '#t'), f'execute unless score #t3 {OBJ} matches 1 run {fn("core/dist0")}',
        *root(2), f'execute if score #d {OBJ} matches ..0 run {sset("#d", 1)}',
        sop('#dv', '=', '#d'), sop('#dv', '-=', '#dp'), sop('#dp', '=', '#d'),
        f'execute unless score #t3 {OBJ} matches 1 run {sset("#dv", 0)}',
        f'execute if score #dv {OBJ} matches {DV + 1}.. run {sset("#dv", DV)}', f'execute if score #dv {OBJ} matches ..{-DV - 1} run {sset("#dv", -DV)}'])
    w('core/dist0', ['# 앞 틱에 재지 않았다: 처음부터 셈한다 (#t2 = 거리의 제곱)', sset('#d', 1000), *root(6),
                     f'execute if score #d {OBJ} matches ..0 run {sset("#d", 1)}'])
    w('core/go/mv', [
        '# 부른 쪽이 보는 방향으로 #v (1/100칸, 49까지) 걷는다(@s = 몸, 몸의 방향은 그대로). 막혔거나 경기장의 끝이면 서 있는다',
        *[f'execute if score #v {OBJ} matches {k}0..{k}9 positioned ^ ^ ^0.{k} if function rlk:mboss/mv/ok run tp @s ~ ~ ~' for k in range(1, 5)],
        sop('#t', '=', '#v'), sop('#t', '%=', '#c10'),
        *[f'execute if score #t {OBJ} matches {k} positioned as @s positioned ^ ^ ^0.0{k} if function rlk:mboss/mv/ok run return run tp @s ~ ~ ~' for k in range(1, 10)]])
    toward = f'execute at @s facing entity {AVATAR} feet rotated ~ 0 run {fn("core/go/mv")}'
    away = f'execute at @s facing entity {AVATAR} feet rotated ~180 0 run {fn("core/go/mv")}'
    front = f'execute {"at @s rotated as @s rotated ~ 0"} run {fn("core/go/mv")}'
    w('core/go/to', ['# 아바타 쪽으로 #v 만큼(@s = 몸)', sop('#dp', '-=', '#v'), toward])
    w('core/go/from', ['# 아바타 반대쪽으로 #v 만큼(@s = 몸)', sop('#dp', '+=', '#v'), away])
    w('core/go/pace', [
        '# #v = 발을 떼는 틱이 끝날 때 #to 에 닿을 빠르기: 남은 길을 남은 틱(#left)으로 나눠 올리고, 아바타가 멀어지는 빠르기(#dv)를 더한다. #cap 까지',
        sop('#v', '=', '#d'), sop('#v', '-=', '#to'), sop('#v', '+=', '#left'), f'scoreboard players remove #v {OBJ} 1', sop('#v', '/=', '#left'),
        sop('#v', '+=', '#dv'), f'execute if score #v {OBJ} matches ..-1 run {sset("#v", 0)}', sop('#v', '<', '#cap')])
    back = [f'execute if score #d {OBJ} matches ..{near - 1} run return run {fn("core/go/back")}']
    pace = [sset('#to', stop), fn('core/go/pace')]
    w('core/go/in', [
        f'# 발을 떼는 틱(@s = 몸, #left = 이 틱까지 남은 틱): 아바타가 {num(api.FAR)}칸보다 멀면 {num(api.LUNGE_STOP)}칸까지 다가서고, {num(api.NEAR)}칸보다 가까우면 물러선다',
        fn('core/dist'), *back, f'execute if score #d {OBJ} matches {far + 1}.. run {fn("core/go/in_go")}', add_left()])
    w('core/go/in_go', ['# 다가서는 걸음(@s = 몸)', sset('#cap', int(round(api.STEP * 100))), *pace, fn('core/go/to')])
    w('core/go/last', [
        f'# 타격 앞 마지막으로 발을 떼는 틱(@s = 몸), 겨눔을 잠그기 전: {num(api.LUNGE_STOP)}칸보다 멀면 다가선다',
        fn('core/dist'), *back, f'execute if score #d {OBJ} matches {stop + 1}.. run {fn("core/go/in_go")}', add_left()])
    w('core/go/lunge', [
        f'# 겨눔을 잠근 뒤에 내딛는 틱(@s = 몸): 보는 쪽으로 곧게, {num(api.LUNGE_STOP)}칸에서 멈춘다',
        fn('core/dist'), f'execute if score #d {OBJ} matches {stop + 1}.. run {fn("core/go/lunge_go")}', add_left()])
    w('core/go/lunge_go', ['# 내딛는 걸음(@s = 몸)', sset('#cap', int(round(api.LUNGE * 100))), *pace, sop('#dp', '-=', '#v'), front])
    w('core/go/back', [
        f'# 너무 가깝다(@s = 몸): {num(api.NEAR)}칸까지 물러선다', sset('#v', near), sop('#v', '-=', '#d'),
        f'execute if score #v {OBJ} matches {int(round(api.BACK * 100)) + 1}.. run {sset("#v", api.BACK * 100)}', add_left(), sop('#dp', '+=', '#v'), away])
    lb = api.LONG_BACK
    w('core/go/draw', [
        f'# 길어지는 찌르기의 쉬는 박(@s = 몸): {num(lb["dist"])}칸까지 물러선다. 플레이어가 그보다 멀리 달아났으면 거기까지 따라간다', fn('core/dist'), add_left(),
        f'execute if score #d {OBJ} matches {round(lb["dist"] * 100) + 20}.. run return run {fn("core/go/draw_in")}',
        sset('#v', round(lb['dist'] * 100)), sop('#v', '-=', '#d'),
        f'execute if score #v {OBJ} matches ..0 run return 0', f'execute if score #v {OBJ} matches {round(lb["speed"] * 100) + 1}.. run {sset("#v", round(lb["speed"] * 100))}', sop('#dp', '+=', '#v'), away])
    w('core/go/draw_in', ['# 달아난 플레이어를 따라간다(@s = 몸)', sset('#cap', int(round(api.STEP * 100))), sset('#to', round(lb['dist'] * 100)), fn('core/go/pace'), fn('core/go/to')])
    w('core/go/run', [
        f'# 끌고 달려오는 틱(@s = 몸): 남은 길을 남은 틱으로 나눠 달린다. 한 틱에 {num(api.DRAG["max"])}칸까지',
        fn('core/dist'), f'execute if score #d {OBJ} matches {stop + 1}.. run {fn("core/go/run_go")}', add_left()])
    w('core/go/run_go', ['# 달리는 걸음(@s = 몸)', sset('#cap', round(api.DRAG['max'] * 100)), *pace, fn('core/go/to')])


def add_left():
    return f'execute if score #left {OBJ} matches 2.. run scoreboard players remove #left {OBJ} 1'
