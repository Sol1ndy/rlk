# 패턴 10 흘려내고 옆에서: 24 ~ 31틱
execute if score #pt rdm matches 26 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 26 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/turn/met/2
execute if score #pt rdm matches 26 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/turn
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/turn/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/turn/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/turn/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/turn/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/turn/k/28
