# 패턴 32 다섯 손으로 일곱 번: 48 ~ 55틱
execute if score #pt rdm matches 49 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 49 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/5
execute if score #pt rdm matches 51 run scoreboard players set #left rdm 3
execute if score #pt rdm matches 55 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 55 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/6
execute if score #pt rdm matches 49..51 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 55 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 51 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 52..53 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_pass7/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_pass7/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/p3_pass7/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/p3_pass7/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_pass7/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_pass7/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/p3_pass7/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_pass7/k/55
