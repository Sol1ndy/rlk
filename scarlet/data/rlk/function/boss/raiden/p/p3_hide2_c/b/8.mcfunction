# 패턴 47 엇박 두 번 (늦게): 64 ~ 71틱
execute if score #pt rdm matches 70 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 70 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_c/met/4
execute if score #pt rdm matches 70 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/hide
execute if score #pt rdm matches ..66 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..66 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 67..68 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/p3_hide2_c/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/p3_hide2_c/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/p3_hide2_c/k/68
execute at @s if score #pt rdm matches 69 run function rlk:boss/raiden/p/p3_hide2_c/k/69
execute at @s if score #pt rdm matches 70 run function rlk:boss/raiden/p/p3_hide2_c/k/70
execute at @s if score #pt rdm matches 71 run function rlk:boss/raiden/p/p3_hide2_c/k/71
