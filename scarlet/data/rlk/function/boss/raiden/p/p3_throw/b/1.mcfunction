# 패턴 34 던지고 따라가기: 8 ~ 15틱
execute if score #pt rdm matches ..12 run function rlk:boss/raiden/p/p3_throw/keep
execute if score #pt rdm matches ..12 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 14 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 14.. as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/proj/sword/fly
execute at @s if score #pt rdm matches 11 run function rlk:boss/raiden/p/p3_throw/k/11
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/p3_throw/k/13
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/p3_throw/k/15
