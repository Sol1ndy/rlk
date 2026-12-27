# 패턴 47 엇박 두 번 (늦게): 64 ~ 71틱
execute if score #pt rdm matches 66 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 66 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_c/met/4
execute if score #pt rdm matches 66 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/p3_hide2_c/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/p3_hide2_c/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_hide2_c/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_hide2_c/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/p3_hide2_c/k/68
execute if score #pt rdm matches 71 run function rlk:boss/raiden/rig3/volt/v_b/off
