# 패턴 32 다섯 손으로 일곱 번: 20틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t20] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0.05 ^1.34 ^0.91 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.05 ^1.34 ^0.91 run function rlk:boss/raiden/fx/snd/p3/pass
