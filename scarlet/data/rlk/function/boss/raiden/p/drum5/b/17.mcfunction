# 패턴 15 북 5: 136 ~ 143틱
execute if score #pt rdm matches ..140 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..140 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 141.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 137..142 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute if score #pt rdm matches 136 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run function rlk:boss/raiden/fx/p2/thread
execute if score #pt rdm matches 138 run function rlk:boss/raiden/rig2/volt/v_r/off
execute at @s if score #pt rdm matches 142 run function rlk:boss/raiden/p/drum5/k/142
execute at @s if score #pt rdm matches 143 run function rlk:boss/raiden/p/drum5/k/143
