# 패턴 42 엇박 (늦게): 61틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t62] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t62] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t61] run data modify entity @s {} merge from entity @s data.a
