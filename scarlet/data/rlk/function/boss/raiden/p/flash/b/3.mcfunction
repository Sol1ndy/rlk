# 패턴 4 파고들어 세 번, 옆에서 한 번: 24 ~ 31틱
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 25 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/flash/met/3
execute if score #pt rdm matches 25..26 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 31 run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/flash/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/flash/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/flash/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/flash/k/27
execute if score #pt rdm matches 28 run function rlk:boss/raiden/rig/volt/off
