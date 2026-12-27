# 패턴 46 엇박 두 번: 58틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t59] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t59] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t58] run data modify entity @s {} merge from entity @s data.a
