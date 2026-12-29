# 패턴 14 북 4: 128 ~ 135틱
execute if score #pt rdm matches 131 if function rlk:boss/raiden/p/drum4/r/2 run return 0
execute if score #pt rdm matches 131..132 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..130 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 131..132 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 133.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 129..134 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute at @s if score #pt rdm matches 128 run function rlk:boss/raiden/p/drum4/k/128
execute at @s if score #pt rdm matches 129 run function rlk:boss/raiden/p/drum4/k/129
execute at @s if score #pt rdm matches 130 run function rlk:boss/raiden/p/drum4/k/130
execute if score #pt rdm matches 131 as @e[type=minecraft:text_display,tag=rlk_rd_t131] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 134 run function rlk:boss/raiden/p/drum4/k/134
execute at @s if score #pt rdm matches 135 run function rlk:boss/raiden/p/drum4/k/135
