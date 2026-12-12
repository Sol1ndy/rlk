# 미리 짓기 (room/tick, #zbOn room 1 이고 전투 중이 아닐 때 매 틱): 목록의 구역 하나를 한 조각 짓는다. 목록이 비면 끈다
execute unless entity @e[type=minecraft:marker,tag=rlk_zpb,limit=1] run return run scoreboard players set #zbOn room 0
execute as @e[type=minecraft:marker,tag=rlk_zpb,limit=1] run function rlk:room/zb_step
