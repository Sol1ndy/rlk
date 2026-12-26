# 패턴 8 막고 한 번씩: 95틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t96] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t96] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t95] run data modify entity @s {} merge from entity @s data.a
