# 패턴 15 북 5: 128 ~ 135틱
execute if score #pt rdm matches 135 if function rlk:boss/raiden/p/drum5/r/4 run return 0
execute if score #pt rdm matches ..129 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 135 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..129 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 130..134 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 135 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 128 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 130 at @s rotated as @s rotated ~ 0 positioned ^-3.31 ^2.73 ^2.94 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 131 run function rlk:boss/raiden/p/drum5/k/131
execute at @s if score #pt rdm matches 132 run function rlk:boss/raiden/p/drum5/k/132
execute at @s if score #pt rdm matches 133 run function rlk:boss/raiden/p/drum5/k/133
execute at @s if score #pt rdm matches 134 run function rlk:boss/raiden/p/drum5/k/134
execute if score #pt rdm matches 135 as @e[type=minecraft:text_display,tag=rlk_rd_t135] run data modify entity @s {} merge from entity @s data.a
