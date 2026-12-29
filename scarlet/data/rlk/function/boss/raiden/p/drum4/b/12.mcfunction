# 패턴 14 북 4: 96 ~ 103틱
execute if score #pt rdm matches 99 if function rlk:boss/raiden/p/drum4/r/1 run return 0
execute if score #pt rdm matches 99.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..98 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 99.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/drum4/k/96
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/drum4/k/97
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/drum4/k/98
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/drum4/k/99
execute at @s if score #pt rdm matches 100 run function rlk:boss/raiden/p/drum4/k/100
execute if score #pt rdm matches 101 as @e[type=minecraft:text_display,tag=rlk_rd_t101] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 102 run function rlk:boss/raiden/rig2/volt/v_g/off
execute at @s if score #pt rdm matches 103 run function rlk:boss/raiden/p/drum4/k/103
