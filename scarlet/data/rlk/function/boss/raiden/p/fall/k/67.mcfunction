# 패턴 5 쓰러지는 창: 67틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t67] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^0 ^2.83 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^0.08 ^2.83 run function rlk:boss/raiden/fx/snd/stuck
