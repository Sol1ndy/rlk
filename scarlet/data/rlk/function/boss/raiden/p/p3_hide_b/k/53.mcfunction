# 패턴 41 엇박: 53틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t54] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t54] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t53] run data modify entity @s {} merge from entity @s data.a
