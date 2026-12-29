# 패턴 11 북 1: 104 ~ 111틱
execute if score #pt rdm matches 105 if function rlk:boss/raiden/p/drum1/r/3 run return 0
execute if score #pt rdm matches 104 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 105.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 104 run function rlk:boss/raiden/p/drum1/k/104
execute at @s if score #pt rdm matches 105 run function rlk:boss/raiden/p/drum1/k/105
execute if score #pt rdm matches 106 as @e[type=minecraft:text_display,tag=rlk_rd_t106] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 108 run function rlk:boss/raiden/rig2/volt/v_g/off
