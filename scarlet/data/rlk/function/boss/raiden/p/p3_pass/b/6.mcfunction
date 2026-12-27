# 패턴 31 다섯 손으로 다섯 번: 48 ~ 55틱
execute if score #pt rdm matches 48 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 53 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 53 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass/met/5
execute if score #pt rdm matches 53 if score #res rdm matches 3 run return run function rlk:boss/raiden/p3/opn/pass
execute if score #pt rdm matches ..49 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..49 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 50..51 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 48 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_pass/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/p3_pass/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/p3_pass/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/p3_pass/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_pass/k/53
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_pass/k/55
