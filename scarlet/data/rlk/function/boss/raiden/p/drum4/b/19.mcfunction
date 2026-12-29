# 패턴 14 북 4: 152 ~ 159틱
execute if score #pt rdm matches 156 if function rlk:boss/raiden/p/drum4/r/5 run return 0
execute if score #pt rdm matches 156..157 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..155 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 156..157 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 158.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 154.. at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute at @s if score #pt rdm matches 152 run function rlk:boss/raiden/p/drum4/k/152
execute at @s if score #pt rdm matches 153 run function rlk:boss/raiden/p/drum4/k/153
execute at @s if score #pt rdm matches 154 run function rlk:boss/raiden/p/drum4/k/154
execute at @s if score #pt rdm matches 155 run function rlk:boss/raiden/p/drum4/k/155
execute if score #pt rdm matches 156 as @e[type=minecraft:text_display,tag=rlk_rd_t156] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 159 run function rlk:boss/raiden/p/drum4/k/159
