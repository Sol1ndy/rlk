# 패턴 2 되돌려 베기: 81틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t82] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t82] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t81] run data modify entity @s {} merge from entity @s data.a
