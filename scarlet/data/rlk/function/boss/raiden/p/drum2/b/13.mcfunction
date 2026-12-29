# 패턴 12 북 2: 104 ~ 111틱
execute if score #pt rdm matches 105 if function rlk:boss/raiden/p/drum2/r/4 run return 0
execute if score #pt rdm matches 104 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 105.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 104 run function rlk:boss/raiden/p/drum2/k/104
execute if score #pt rdm matches 105 as @e[type=minecraft:text_display,tag=rlk_rd_t105] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 108 run function rlk:boss/raiden/rig2/volt/v_g/off
