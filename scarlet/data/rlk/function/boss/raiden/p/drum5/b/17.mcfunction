# 패턴 15 북 5: 136 ~ 143틱
execute if score #pt rdm matches 136 if function rlk:boss/raiden/p/drum5/r/2 run return 0
execute if score #pt rdm matches ..141 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..141 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 142.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 136 as @e[type=minecraft:text_display,tag=rlk_rd_t136] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 139 run function rlk:boss/raiden/rig2/volt/v_l/off
execute at @s if score #pt rdm matches 140 run function rlk:boss/raiden/p/drum5/k/140
execute at @s if score #pt rdm matches 141 run function rlk:boss/raiden/p/drum5/k/141
execute at @s if score #pt rdm matches 142 run function rlk:boss/raiden/p/drum5/k/142
execute at @s if score #pt rdm matches 143 run function rlk:boss/raiden/p/drum5/k/143
