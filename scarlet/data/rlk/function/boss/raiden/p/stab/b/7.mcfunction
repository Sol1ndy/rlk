# 패턴 3 연속 찌르기: 56 ~ 63틱
execute if score #pt rdm matches 57 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 57 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/5
execute if score #pt rdm matches 57 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/stab
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/stab/k/56
execute if score #pt rdm matches 58 run function rlk:boss/raiden/rig/volt/low
execute if score #pt rdm matches 62 run function rlk:boss/raiden/rig/volt/off
