# 패턴 32 다섯 손으로 일곱 번: 72 ~ 79틱
execute if score #pt rdm matches 76 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 76 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass7/met/7
execute if score #pt rdm matches 76 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/pass
execute if score #pt rdm matches 72 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 72 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 73..74 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/p3_pass7/k/72
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/p3_pass7/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/p3_pass7/k/74
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/p3_pass7/k/75
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/p3_pass7/k/76
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/p3_pass7/k/78
