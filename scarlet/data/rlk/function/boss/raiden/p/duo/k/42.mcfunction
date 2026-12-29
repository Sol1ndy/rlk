# 패턴 2 두 번, 쉼, 두 번: 42틱
execute at @s rotated as @s rotated ~ 0 positioned ^2.59 ^0 ^2.16 positioned ~ 201 ~ rotated ~-152 ~ run function rlk:boss/raiden/fx/p/scrape
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t43] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t43] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
