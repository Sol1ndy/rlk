# 패턴 34 던지고 따라가기: 1 ~ 7틱
execute if score #pt rdm matches 6 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 6 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 6.. run function rlk:boss/raiden/p/p3_throw/keep
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_throw/k/3
execute at @s if score #pt rdm matches 5 run function rlk:boss/raiden/p/p3_throw/k/5
