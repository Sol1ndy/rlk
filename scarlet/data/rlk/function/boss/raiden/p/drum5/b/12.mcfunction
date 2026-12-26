# 패턴 15 북 5: 96 ~ 103틱
execute if score #pt rdm matches 102 if function rlk:boss/raiden/p/drum5/r/4 run return 0
execute if score #pt rdm matches 96 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 102.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 96 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 97..101 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 102.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 102.. at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute if score #pt rdm matches 96 as @e[type=minecraft:text_display,tag=rlk_rd_t96] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/drum5/k/97
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/drum5/k/98
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/drum5/k/99
execute at @s if score #pt rdm matches 100 run function rlk:boss/raiden/p/drum5/k/100
execute at @s if score #pt rdm matches 101 run function rlk:boss/raiden/p/drum5/k/101
execute if score #pt rdm matches 102 as @e[type=minecraft:text_display,tag=rlk_rd_t102] run data modify entity @s {} merge from entity @s data.a
