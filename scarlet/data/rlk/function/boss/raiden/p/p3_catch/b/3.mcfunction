# 패턴 37 칼 잡는 손: 24 ~ 31틱
execute if score #pt rdm matches 29 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 29.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 28 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_catch/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_catch/k/31
