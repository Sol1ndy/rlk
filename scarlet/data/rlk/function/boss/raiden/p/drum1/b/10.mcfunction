# 패턴 11 북 1: 80 ~ 87틱
execute if score #pt rdm matches 81 if function rlk:boss/raiden/p/drum1/r/3 run return 0
execute if score #pt rdm matches 80 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 81.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/drum1/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/drum1/k/81
execute if score #pt rdm matches 82 as @e[type=minecraft:text_display,tag=rlk_rd_t82] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 84 run function rlk:boss/raiden/rig2/volt/v_g/off
