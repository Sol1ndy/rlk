# 패턴 15 북 5: 144 ~ 151틱
execute if score #pt rdm matches 145 if function rlk:boss/raiden/p/drum5/r/3 run return 0
execute if score #pt rdm matches 145..149 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 144 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 145..149 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 150.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 144 run function rlk:boss/raiden/p/drum5/k/144
execute at @s if score #pt rdm matches 145 run function rlk:boss/raiden/p/drum5/k/145
execute if score #pt rdm matches 146 as @e[type=minecraft:text_display,tag=rlk_rd_t146] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 148 run function rlk:boss/raiden/p/drum5/k/148
execute at @s if score #pt rdm matches 149 run function rlk:boss/raiden/p/drum5/k/149
execute at @s if score #pt rdm matches 150 run function rlk:boss/raiden/p/drum5/k/150
execute at @s if score #pt rdm matches 151 run function rlk:boss/raiden/p/drum5/k/151
