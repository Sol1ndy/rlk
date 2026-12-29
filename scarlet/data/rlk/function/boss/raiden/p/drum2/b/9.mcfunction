# 패턴 12 북 2: 72 ~ 79틱
execute if score #pt rdm matches 78 if function rlk:boss/raiden/p/drum2/r/2 run return 0
execute if score #pt rdm matches 72 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 78.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 72 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 73..77 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 78.. run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 73 at @s rotated as @s rotated ~ 0 positioned ^2.84 ^3.15 ^1.82 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/drum2/k/74
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/drum2/k/75
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/drum2/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/drum2/k/77
execute if score #pt rdm matches 78 as @e[type=minecraft:text_display,tag=rlk_rd_t78] run data modify entity @s {} merge from entity @s data.a
