# 패턴 15 북 5: 152 ~ 159틱
execute if score #pt rdm matches 153 if function rlk:boss/raiden/p/drum5/r/6 run return 0
execute if score #pt rdm matches 153..158 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 152 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 153..158 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 159 run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 152 run function rlk:boss/raiden/p/drum5/k/152
execute if score #pt rdm matches 153 as @e[type=minecraft:text_display,tag=rlk_rd_t153] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 156 run function rlk:boss/raiden/rig2/volt/v_l/off
execute if score #pt rdm matches 157 at @s rotated as @s rotated ~ 0 positioned ^-2.56 ^2.05 ^2.74 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 158 run function rlk:boss/raiden/p/drum5/k/158
execute at @s if score #pt rdm matches 159 run function rlk:boss/raiden/p/drum5/k/159
