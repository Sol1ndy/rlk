# 패턴 2 되돌려 베기: 39틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t40] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t40] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t39] run data modify entity @s {} merge from entity @s data.a
