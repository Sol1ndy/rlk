# 패턴 4 파고들어 세 번, 옆에서 한 번: 32 ~ 39틱
execute if score #pt rdm matches 33 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 33 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/flash/met/3
execute if score #pt rdm matches 33..34 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 39 run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/flash/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/flash/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/flash/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/flash/k/35
execute if score #pt rdm matches 36 run function rlk:boss/raiden/rig/volt/off
