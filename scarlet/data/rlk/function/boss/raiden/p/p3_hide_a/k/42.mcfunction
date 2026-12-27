# 패턴 36 엇박 (이르게): 42틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t43] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t43] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t42] run data modify entity @s {} merge from entity @s data.a
