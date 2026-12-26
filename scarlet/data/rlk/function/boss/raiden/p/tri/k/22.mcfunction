# 패턴 1 빠르게 세 번 베기: 22틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t23] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t23] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t22] run data modify entity @s {} merge from entity @s data.a
