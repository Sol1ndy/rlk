# 패턴 1 큰 걸음 베기: 24 ~ 31틱
execute if score #pt rdm matches 27 run scoreboard players set #left rdm 8
execute if score #pt rdm matches ..29 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 27..29 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 30.. run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 26 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/step/k/29
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/step/k/31
