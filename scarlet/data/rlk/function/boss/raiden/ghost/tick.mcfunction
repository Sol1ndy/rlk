# tools/build_raiden_ghost.mjs 가 쓴다. 손으로 고치지 않는다
# 모든 허물의 한 시계. 허물이 있는 동안에만 돈다
tag @e[type=minecraft:item_display,tag=rlk_rd_ghn] remove rlk_rd_ghn
execute if score #btHold cb matches 1 run return run schedule function rlk:boss/raiden/ghost/tick 1t replace
execute as @e[type=minecraft:item_display,tag=rlk_rd_gh] unless data entity @s data.n[0] run kill @s
execute as @e[type=minecraft:item_display,tag=rlk_rd_gh] run data modify entity @s {} merge from entity @s data.n[0]
execute as @e[type=minecraft:item_display,tag=rlk_rd_gh] run data remove entity @s data.n[0]
execute if entity @e[type=minecraft:item_display,tag=rlk_rd_gh] run schedule function rlk:boss/raiden/ghost/tick 1t replace
