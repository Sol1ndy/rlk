# 패턴 34 던지고 따라가기: 63틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t64] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t64] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t63] run data modify entity @s {} merge from entity @s data.a
