# 패턴 6 머리 위에서 내려꽂기: 1 ~ 7틱
execute if score #pt rdm matches ..3 run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 4 run function rlk:boss/raiden/p/drop/k/4
execute if score #pt rdm matches 5 run function rlk:boss/raiden/rig/volt/off
