# 카메라보다 뒤에 있다 (@s = 플레이어, at 몸의 바닥, 카메라가 보는 쪽; flow/cp/side). 카메라의 바로 앞을 지나지 않는다: 축에서 1.9칸 넘게 벗어난 뒤에야 곁으로 가고, 그 전에는 카메라의 바로 뒤로
# 다가와(6칸 안) 옆으로 나온다(flow/cp/out). 플레이어가 걷는 중이면 그만큼 앞을 겨눈다
execute if score #cpO fl matches 1 if score #cpS fl matches 1 positioned ^51.9 ^ ^ if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run return 0
execute if score #cpO fl matches 1 if score #cpS fl matches 2 positioned ^-51.9 ^ ^ if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] run return 0
execute positioned ^ ^ ^-5 run tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
execute positioned ^ ^ ^-56 unless entity @e[type=minecraft:marker,tag=rlk_cp,distance=..50,limit=1] positioned ^ ^ ^56 run function rlk:flow/cp/out
execute if score #cpW fl matches 1 as @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] at @s rotated as @e[tag=rlk_body,limit=1] rotated ~ 0 run tp @s ^ ^ ^2.6
scoreboard players set #cpO fl 1
