# 패턴 13 북 3: 104 ~ 111틱
execute if score #pt rdm matches 111 if function rlk:boss/raiden/p/drum3/r/4 run return 0
execute if score #pt rdm matches ..107 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 111 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..107 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 108..110 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 111 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 104 as @e[type=minecraft:text_display,tag=rlk_rd_t104] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 106 run function rlk:boss/raiden/p/drum3/k/106
execute at @s if score #pt rdm matches 107 run function rlk:boss/raiden/p/drum3/k/107
execute at @s if score #pt rdm matches 108 run function rlk:boss/raiden/p/drum3/k/108
execute at @s if score #pt rdm matches 109 run function rlk:boss/raiden/p/drum3/k/109
execute at @s if score #pt rdm matches 110 run function rlk:boss/raiden/p/drum3/k/110
execute if score #pt rdm matches 111 as @e[type=minecraft:text_display,tag=rlk_rd_t111] run data modify entity @s {} merge from entity @s data.a
