# 패턴 15 북 5: 152 ~ 159틱
execute if score #pt rdm matches 153 if function rlk:boss/raiden/p/drum5/r/4 run return 0
execute if score #pt rdm matches 153..156 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 152 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 153..156 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 157.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 153..158 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute at @s if score #pt rdm matches 152 run function rlk:boss/raiden/p/drum5/k/152
execute if score #pt rdm matches 153 as @e[type=minecraft:text_display,tag=rlk_rd_t153] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 155 run function rlk:boss/raiden/rig2/volt/v_l/low
execute if score #pt rdm matches 156 run function rlk:boss/raiden/rig2/volt/v_r/off
execute at @s if score #pt rdm matches 158 run function rlk:boss/raiden/p/drum5/k/158
execute at @s if score #pt rdm matches 159 run function rlk:boss/raiden/p/drum5/k/159
