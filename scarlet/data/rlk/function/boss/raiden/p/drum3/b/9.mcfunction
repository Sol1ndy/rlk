# 패턴 13 북 3: 72 ~ 79틱
execute if score #pt rdm matches 79 if function rlk:boss/raiden/p/drum3/r/2 run return 0
execute if score #pt rdm matches ..73 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 79 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..73 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 74..78 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 79 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 72 run function rlk:boss/raiden/rig2/volt/v_g/off
execute if score #pt rdm matches 74 at @s rotated as @s rotated ~ 0 positioned ^2.79 ^2.93 ^1.91 run function rlk:boss/raiden/fx/snd/p2/swing_h
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/drum3/k/75
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/drum3/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/drum3/k/77
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/drum3/k/78
execute if score #pt rdm matches 79 as @e[type=minecraft:text_display,tag=rlk_rd_t79] run data modify entity @s {} merge from entity @s data.a
