# 패턴 36 엇박 (이르게): 44틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t45] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t45] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t44] run data modify entity @s {} merge from entity @s data.a
