# 패턴 34 던지고 따라가기: 16 ~ 23틱
execute if score #pt rdm matches 19 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 19 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_throw/met/1
execute if score #pt rdm matches 19 run kill @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1]
execute if score #pt rdm matches 19 run kill @e[type=minecraft:item_display,tag=rlk_rd_tb]
execute if score #pt rdm matches 19.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..18 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/proj/sword/fly
execute if score #pt rdm matches 21.. run function rlk:boss/raiden/p/drop/follow
execute if score #pt rdm matches 17 run function rlk:boss/raiden/proj/sword/strike
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_throw/k/18
execute if score #pt rdm matches 20 run function rlk:boss/raiden/rig3/volt/v_b/low
