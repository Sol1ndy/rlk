# 패턴 45 다섯 줄의 별: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:boss/raiden/p/p3_star/keep
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_star/k/3
