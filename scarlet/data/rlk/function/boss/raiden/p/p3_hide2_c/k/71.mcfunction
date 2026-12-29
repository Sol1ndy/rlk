# 패턴 47 엇박 두 번 (늦게): 71틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t72] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t72] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t71] run data modify entity @s {} merge from entity @s data.a
