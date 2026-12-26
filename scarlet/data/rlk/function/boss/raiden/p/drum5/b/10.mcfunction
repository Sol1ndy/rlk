# 패턴 15 북 5: 80 ~ 87틱
execute if score #pt rdm matches 85 if function rlk:boss/raiden/p/drum5/r/2 run return 0
execute if score #pt rdm matches 85.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..84 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 85.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 80 at @s rotated as @s rotated ~ 0 positioned ^2.9 ^3 ^1.76 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/drum5/k/81
execute at @s if score #pt rdm matches 82 run function rlk:boss/raiden/p/drum5/k/82
execute at @s if score #pt rdm matches 83 run function rlk:boss/raiden/p/drum5/k/83
execute at @s if score #pt rdm matches 84 run function rlk:boss/raiden/p/drum5/k/84
execute if score #pt rdm matches 85 as @e[type=minecraft:text_display,tag=rlk_rd_t85] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/drum5/k/86
