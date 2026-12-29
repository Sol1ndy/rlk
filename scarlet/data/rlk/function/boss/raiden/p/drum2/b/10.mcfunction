# 패턴 12 북 2: 80 ~ 87틱
execute if score #pt rdm matches 87 if function rlk:boss/raiden/p/drum2/r/3 run return 0
execute if score #pt rdm matches ..83 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 87 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..83 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 84..86 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 87 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 81 run function rlk:boss/raiden/rig2/volt/v_l/off
execute if score #pt rdm matches 82 at @s rotated as @s rotated ~ 0 positioned ^-2.57 ^2.35 ^2.77 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 83 run function rlk:boss/raiden/p/drum2/k/83
execute at @s if score #pt rdm matches 84 run function rlk:boss/raiden/p/drum2/k/84
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/drum2/k/85
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/drum2/k/86
execute if score #pt rdm matches 87 as @e[type=minecraft:text_display,tag=rlk_rd_t87] run data modify entity @s {} merge from entity @s data.a
