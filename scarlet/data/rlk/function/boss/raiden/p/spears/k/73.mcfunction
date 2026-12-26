# 패턴 18 번개 창 다섯, 내려찍기: 73틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t73] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^0 ^5.37 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^-0.05 ^5.37 run function rlk:boss/raiden/fx/snd/stuck
