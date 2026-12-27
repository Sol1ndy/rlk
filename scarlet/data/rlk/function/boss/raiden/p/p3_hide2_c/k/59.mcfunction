# 패턴 47 엇박 두 번 (늦게): 59틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t60] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t60] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t59] run data modify entity @s {} merge from entity @s data.a
