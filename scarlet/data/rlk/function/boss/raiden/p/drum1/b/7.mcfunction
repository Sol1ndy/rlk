# 패턴 11 북 1: 56 ~ 63틱
execute if score #pt rdm matches 57 if function rlk:boss/raiden/p/drum1/r/1 run return 0
execute if score #pt rdm matches 57.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 56 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 57.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/drum1/k/56
execute at @s if score #pt rdm matches 57 run function rlk:boss/raiden/p/drum1/k/57
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/drum1/k/58
execute if score #pt rdm matches 59 as @e[type=minecraft:text_display,tag=rlk_rd_t59] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/drum1/k/61
