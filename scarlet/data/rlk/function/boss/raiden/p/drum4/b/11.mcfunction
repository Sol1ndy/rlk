# 패턴 14 북 4: 88 ~ 95틱
execute if score #pt rdm matches 88 if function rlk:boss/raiden/p/drum4/r/4 run return 0
execute if score #pt rdm matches ..90 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..90 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 91.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 94.. at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/drum4/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/drum4/k/89
execute if score #pt rdm matches 90 as @e[type=minecraft:text_display,tag=rlk_rd_t90] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/drum4/k/91
execute at @s if score #pt rdm matches 92 run function rlk:boss/raiden/p/drum4/k/92
execute at @s if score #pt rdm matches 93 run function rlk:boss/raiden/p/drum4/k/93
execute at @s if score #pt rdm matches 94 run function rlk:boss/raiden/p/drum4/k/94
execute at @s if score #pt rdm matches 95 run function rlk:boss/raiden/p/drum4/k/95
