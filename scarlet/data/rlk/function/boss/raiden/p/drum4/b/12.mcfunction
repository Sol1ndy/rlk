# 패턴 14 북 4: 96 ~ 103틱
execute if score #pt rdm matches 96 if function rlk:boss/raiden/p/drum4/r/5 run return 0
execute if score #pt rdm matches 101 if function rlk:boss/raiden/p/drum4/r/6 run return 0
execute if score #pt rdm matches ..97 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 101.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..97 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 98..100 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 101.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches ..99 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ run tp @e[type=minecraft:item_display,tag=rlk_rd_th] ~ ~ ~
execute if score #pt rdm matches 96 as @e[type=minecraft:text_display,tag=rlk_rd_t96] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 98 run function rlk:boss/raiden/rig2/volt/v_g/low
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/drum4/k/99
execute at @s if score #pt rdm matches 100 run function rlk:boss/raiden/p/drum4/k/100
execute at @s if score #pt rdm matches 101 run function rlk:boss/raiden/p/drum4/k/101
