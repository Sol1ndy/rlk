# 패턴 37 칼 잡는 손: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:18}
function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_catch/k/3
