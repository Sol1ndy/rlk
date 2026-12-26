# 패턴 10 흘려내고 옆에서: 27틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t28] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t28] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t27] run data modify entity @s {} merge from entity @s data.a
