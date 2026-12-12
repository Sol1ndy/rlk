# @s = 구역 표식: 건설 함수(room/lz/<fn>_<테마>, tools/flatten_zones.py)의 다음 조각 하나를 짓는다. zs = 지은 조각 수.
# 건설 함수는 #zs room 번째 조각의 줄만 실행하고 조각 수를 돌려준다(return) → #zn room. 함수가 없으면 0.
# 마지막 조각 = 벽 위로 보이는 높은 나무(와 그 밑 풀 · 꽃): 미리 짓지 않고(room/zb_step) 문이 열리는 틱에 짓는다(room/zb_rest)
scoreboard players add @s zs 1
scoreboard players operation #zs room = @s zs
data modify storage rlk:room zbm.fn set from entity @s data.fn
data modify storage rlk:room zbm.n set from storage rlk:room th.n
scoreboard players set #zn room 0
execute store result score #zn room run function rlk:room/zb_fn with storage rlk:room zbm
