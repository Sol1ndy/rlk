# 패턴 12 북 2: 90틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t90] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-3.15 ^3.19 ^2.35 run function rlk:boss/raiden/fx/snd/p2/swing_h
