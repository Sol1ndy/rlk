# 패턴 4 파고들어 세 번, 옆에서 한 번: 16틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t17] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t17] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t16] run data modify entity @s {} merge from entity @s data.a
