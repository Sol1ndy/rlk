# 패턴 38 붙잡힌 칼: 17틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t17] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.93 ^0 ^3.61 positioned ~ 201 ~ rotated ~115 ~ run function rlk:boss/raiden/fx/p/scrape
