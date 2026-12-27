# 패턴 43 엇박 두 번 (이르게): 49틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t50] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t50] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t49] run data modify entity @s {} merge from entity @s data.a
