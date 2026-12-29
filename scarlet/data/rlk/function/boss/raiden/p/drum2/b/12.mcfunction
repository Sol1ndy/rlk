# 패턴 12 북 2: 96 ~ 103틱
execute if score #pt rdm matches 99 if function rlk:boss/raiden/p/drum2/r/4 run return 0
execute if score #pt rdm matches ..98 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 99.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/drum2/k/96
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/drum2/k/97
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/drum2/k/98
execute if score #pt rdm matches 99 as @e[type=minecraft:text_display,tag=rlk_rd_t99] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 102 run function rlk:boss/raiden/rig2/volt/v_g/off
