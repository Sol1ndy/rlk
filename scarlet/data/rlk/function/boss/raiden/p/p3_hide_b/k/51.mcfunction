# 패턴 41 엇박: 51틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t52] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t52] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t51] run data modify entity @s {} merge from entity @s data.a
