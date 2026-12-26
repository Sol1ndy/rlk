# 패턴 13 북 3: 88 ~ 95틱
execute if score #pt rdm matches 89 if function rlk:boss/raiden/p/drum3/r/5 run return 0
execute if score #pt rdm matches 88 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 89.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/drum3/k/88
execute if score #pt rdm matches 89 as @e[type=minecraft:text_display,tag=rlk_rd_t89] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 92 run function rlk:boss/raiden/rig2/volt/v_g/off
