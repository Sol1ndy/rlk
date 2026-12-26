# 패턴 6 머리 위에서 내려꽂기: 16 ~ 23틱
execute if score #pt rdm matches ..22 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..22 run function rlk:boss/raiden/p/drop/follow
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/drop/k/21
execute if score #pt rdm matches 22 run function rlk:boss/raiden/p/drop/lock
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/drop/k/23
