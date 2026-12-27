# 패턴 34 던지고 따라가기: 48 ~ 55틱
execute if score #pt rdm matches 51 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 51 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_throw/met/3
execute if score #pt rdm matches 51 run kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
execute if score #pt rdm matches 51 run kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
execute if score #pt rdm matches 53 run scoreboard players set #left rdm 9
execute if score #pt rdm matches 53.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 51.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..50 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/proj/sword/fly
execute if score #pt rdm matches 49 run function rlk:boss/raiden/proj/sword/strike
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/p3_throw/k/50
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_throw/k/52
execute if score #pt rdm matches 54 run function rlk:boss/raiden/rig3/volt/v_h/high
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_throw/k/55
