# 패턴 48 소용돌이로 던진 칼: 1 ~ 7틱
execute if score #pt rdm matches 6 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 6 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 6.. run function rlk:boss/raiden/p/p3_gate_a/keep
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 2.. run function rlk:boss/raiden/p/p3_gate/own
execute at @s if score #pt rdm matches 1 run function rlk:boss/raiden/p/p3_gate_a/k/1
execute if score #pt rdm matches 2 run function rlk:boss/raiden/rig3/volt/v_b/low
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/p3_gate_a/k/3
execute at @s if score #pt rdm matches 5 run function rlk:boss/raiden/p/p3_gate_a/k/5
