# 패턴 31 다섯 손으로 다섯 번: 24 ~ 31틱
execute if score #pt rdm matches 29 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 29 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_pass/met/2
execute if score #pt rdm matches 31 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 29.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..27 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/p3_pass/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/p3_pass/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_pass/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_pass/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_pass/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_pass/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_pass/k/30
execute if score #pt rdm matches 31 run function rlk:boss/raiden/rig3/volt/v_b/low
