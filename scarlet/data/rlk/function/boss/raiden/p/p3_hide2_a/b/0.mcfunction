# 패턴 43 엇박 두 번 (이르게): 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..6 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_hide2_a/k/3
execute at @s if score #pt rdm matches 6 run function rlk:boss/raiden/p/p3_hide2_a/k/6
execute at @s if score #pt rdm matches 7 run function rlk:boss/raiden/p/p3_hide2_a/k/7
