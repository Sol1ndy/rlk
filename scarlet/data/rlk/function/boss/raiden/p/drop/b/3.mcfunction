# 패턴 6 머리 위에서 내려꽂기: 24 ~ 31틱
execute if score #pt rdm matches 29 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 29 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/drop/met/1
execute if score #pt rdm matches 29 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/drop
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/drop/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/drop/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/drop/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/drop/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/drop/k/28
