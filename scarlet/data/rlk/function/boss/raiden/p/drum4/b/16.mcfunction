# 패턴 14 북 4: 128 ~ 135틱
execute if score #pt rdm matches 132 if function rlk:boss/raiden/p/drum4/r/4 run return 0
execute if score #pt rdm matches 132.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..131 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 132.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 128 run function rlk:boss/raiden/p/drum4/k/128
execute at @s if score #pt rdm matches 129 run function rlk:boss/raiden/p/drum4/k/129
execute at @s if score #pt rdm matches 130 run function rlk:boss/raiden/p/drum4/k/130
execute at @s if score #pt rdm matches 131 run function rlk:boss/raiden/p/drum4/k/131
execute at @s if score #pt rdm matches 132 run function rlk:boss/raiden/p/drum4/k/132
execute at @s if score #pt rdm matches 133 run function rlk:boss/raiden/p/drum4/k/133
execute if score #pt rdm matches 134 as @e[type=minecraft:text_display,tag=rlk_rd_t134] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 135 run function rlk:boss/raiden/rig2/volt/v_g/off
