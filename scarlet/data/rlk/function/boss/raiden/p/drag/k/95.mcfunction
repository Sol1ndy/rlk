# 패턴 7 끌고 달려오기: 95틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t96] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t96] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t95] run data modify entity @s {} merge from entity @s data.a
