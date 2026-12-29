# 패턴 14 북 4: 144 ~ 151틱
execute if score #pt rdm matches 144 if function rlk:boss/raiden/p/drum4/r/5 run return 0
execute if score #pt rdm matches ..149 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..149 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 150.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 146.. at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute if score #pt rdm matches 144 as @e[type=minecraft:text_display,tag=rlk_rd_t144] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 145 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run function rlk:boss/raiden/fx/p2/thread
execute if score #pt rdm matches 147 run function rlk:boss/raiden/rig2/volt/v_r/off
execute at @s if score #pt rdm matches 151 run function rlk:boss/raiden/p/drum4/k/151
