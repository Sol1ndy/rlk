# 패턴 2 두 번, 쉼, 두 번: 48 ~ 55틱
execute if score #pt rdm matches 50 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 50 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/duo/met/4
execute if score #pt rdm matches 50 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/duo
execute if score #pt rdm matches 48 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/duo/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/duo/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/duo/k/50
execute if score #pt rdm matches 53 run function rlk:boss/raiden/rig/volt/off
