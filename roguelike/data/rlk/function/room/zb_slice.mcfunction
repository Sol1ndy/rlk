# @s = 구역 표식: 건설 함수(room/lz/<fn>_<테마>, tools/flatten_zones.py)의 다음 조각 하나를 짓는다. zs = 지은 조각 수.
# 건설 함수는 #zs room 번째 조각의 줄만 실행하고 조각 수를 돌려준다(return) → 다 지었으면 rlk_zbd(건설 끝) 태그. 함수가 없으면(0) 바로 끝
scoreboard players add @s zs 1
scoreboard players operation #zs room = @s zs
data modify storage rlk:room zbm.fn set from entity @s data.fn
data modify storage rlk:room zbm.n set from storage rlk:room th.n
scoreboard players set #zn room 0
execute store result score #zn room run function rlk:room/zb_fn with storage rlk:room zbm
execute if score @s zs < #zn room run return 0
tag @s remove rlk_zpb
tag @s add rlk_zbd
