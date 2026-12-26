# 패턴 3 연속 찌르기: 40 ~ 47틱
execute if score #pt rdm matches 43 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 43 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/5
execute if score #pt rdm matches 43 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/stab
execute if score #pt rdm matches ..41 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/stab/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/stab/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/stab/k/42
execute if score #pt rdm matches 44 run function rlk:boss/raiden/rig/volt/low
