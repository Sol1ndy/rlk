# 패턴 32 다섯 손으로 일곱 번: 8 ~ 15틱
execute if score #pt rdm matches 12 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..13 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 8 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 12..13 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 14.. run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 9 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 10 run function rlk:boss/raiden/p/p3_pass7/k/10
execute at @s if score #pt rdm matches 11 run function rlk:boss/raiden/p/p3_pass7/k/11
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/p3_pass7/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/p3_pass7/k/15
