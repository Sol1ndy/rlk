# 패턴 10 흘려내고 옆에서: 1 ~ 7틱
execute if score #pt rdm matches ..2 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 7 run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 1 run function rlk:boss/raiden/p/turn/k/1
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/turn/k/3
execute if score #pt rdm matches 4 run function rlk:boss/raiden/rig/volt/off
