# 패턴 1 빠르게 세 번 베기: 32 ~ 39틱
execute if score #pt rdm matches 36 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 36 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/tri/met/3
execute if score #pt rdm matches 36 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/tri
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/tri/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/tri/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/tri/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/tri/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/tri/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/tri/k/37
execute if score #pt rdm matches 38 as @e[type=minecraft:text_display,tag=rlk_rd_t38] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 39 run function rlk:boss/raiden/rig/volt/off
