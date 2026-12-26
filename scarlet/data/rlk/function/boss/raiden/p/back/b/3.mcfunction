# 패턴 2 되돌려 베기: 24 ~ 31틱
execute if score #pt rdm matches 28 run scoreboard players set #left rdm 7
execute if score #pt rdm matches ..29 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 28..29 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 30.. run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 27 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/back/k/29
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/back/k/31
