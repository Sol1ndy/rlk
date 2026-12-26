# 패턴 12 북 2: 72 ~ 79틱
execute if score #pt rdm matches 79 if function rlk:boss/raiden/p/drum2/r/4 run return 0
execute if score #pt rdm matches ..73 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..73 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 74..78 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 79 run function rlk:boss/raiden/p2/glide/hold
execute if score #pt rdm matches 72 run function rlk:boss/raiden/rig2/volt/v_r/off
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/drum2/k/74
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/drum2/k/75
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/drum2/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/drum2/k/77
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/drum2/k/78
execute if score #pt rdm matches 79 as @e[type=minecraft:text_display,tag=rlk_rd_t79] run data modify entity @s {} merge from entity @s data.a
