# 이 자리가 비었으면 그녀의 자리 (@s = 플레이어, at 그 바닥; flow/cp/side · side2) → #cpO 1, #cpE 그녀와의 거리(0 0.45칸 안 · 1 1칸 · 2 2.4칸 · 3 더 멀다). 걷는 중이면 flow/cp/pace
execute if score #cpW fl matches 1 rotated as @e[tag=rlk_body,limit=1] rotated ~ 0 run return run function rlk:flow/cp/pace
execute unless function rlk:flow/cp/free run return 0
scoreboard players set #cpO fl 1
scoreboard players set #cpE fl 3
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..2.4,limit=1] run scoreboard players set #cpE fl 2
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..1,limit=1] run scoreboard players set #cpE fl 1
execute if entity @e[type=minecraft:marker,tag=rlk_cp,distance=..0.45,limit=1] run scoreboard players set #cpE fl 0
tp @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ ~ ~
