# 패턴 15 북 5: 160 ~ 167틱
execute if score #pt rdm matches 162 if function rlk:boss/raiden/p/drum5/r/7 run return 0
execute if score #pt rdm matches 162.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..161 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 162.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 160 run function rlk:boss/raiden/p/drum5/k/160
execute at @s if score #pt rdm matches 161 run function rlk:boss/raiden/p/drum5/k/161
execute if score #pt rdm matches 162 as @e[type=minecraft:text_display,tag=rlk_rd_t162] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 165 run function rlk:boss/raiden/p/drum5/k/165
execute at @s if score #pt rdm matches 166 run function rlk:boss/raiden/p/drum5/k/166
execute at @s if score #pt rdm matches 167 run function rlk:boss/raiden/p/drum5/k/167
