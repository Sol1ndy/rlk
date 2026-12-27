# 패턴 34 던지고 따라가기: 40 ~ 47틱
execute if score #pt rdm matches ..44 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 46 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 46.. as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/proj/sword/fly
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_throw/k/43
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_throw/k/45
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_throw/k/47
