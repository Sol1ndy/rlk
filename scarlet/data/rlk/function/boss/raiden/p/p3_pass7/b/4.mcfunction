# 패턴 32 다섯 손으로 일곱 번: 32 ~ 39틱
execute if score #pt rdm matches 36 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 36 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/3
execute if score #pt rdm matches 38 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 36.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 38.. run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/p3_pass7/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/p3_pass7/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/p3_pass7/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/p3_pass7/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/p3_pass7/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/p3_pass7/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_pass7/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_pass7/k/39
