# 패턴 42 물레 (다섯 번): 55틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t56] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t56] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t55] run data modify entity @s {} merge from entity @s data.a
