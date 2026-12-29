# 패턴 11 북 1: 80 ~ 87틱
execute if score #pt rdm matches 81 if function rlk:boss/raiden/p/drum1/r/1 run return 0
execute if score #pt rdm matches 81.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 80 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 81.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/drum1/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/drum1/k/81
execute at @s if score #pt rdm matches 82 run function rlk:boss/raiden/p/drum1/k/82
execute if score #pt rdm matches 83 as @e[type=minecraft:text_display,tag=rlk_rd_t83] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/drum1/k/85
