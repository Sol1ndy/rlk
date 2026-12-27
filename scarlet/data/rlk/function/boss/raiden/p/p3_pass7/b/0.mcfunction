# 패턴 32 다섯 손으로 일곱 번: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 8
function rlk:mboss/mv/turn {max:18}
function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_pass7/k/3
