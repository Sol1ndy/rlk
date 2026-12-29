# 패턴 32 다섯 손으로 일곱 번: 76틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t76] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.93 ^0 ^3.55 positioned ~ 201 ~ rotated ~111 ~ run function rlk:boss/raiden/fx/p/scrape
