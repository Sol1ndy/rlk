# 패턴 33 칼과 빈손: 32 ~ 39틱
execute if score #pt rdm matches 34 run scoreboard players set #left rdm 8
execute if score #pt rdm matches ..37 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 34..37 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 38.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/p3_empty/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/p3_empty/k/33
execute if score #pt rdm matches 34 run function rlk:boss/raiden/rig3/volt/v_h/high
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/p3_empty/k/35
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_empty/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_empty/k/39
