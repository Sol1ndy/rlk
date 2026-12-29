# 패턴 11 북 1: 88 ~ 95틱
execute if score #pt rdm matches 93 if function rlk:boss/raiden/p/drum1/r/2 run return 0
execute if score #pt rdm matches 93.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..92 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 93.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/drum1/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/drum1/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/drum1/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/drum1/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/drum1/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/drum1/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/drum1/k/94
execute if score #pt rdm matches 95 as @e[type=minecraft:text_display,tag=rlk_rd_t95] run data modify entity @s {} merge from entity @s data.a
