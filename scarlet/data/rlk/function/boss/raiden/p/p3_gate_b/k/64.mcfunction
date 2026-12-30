# 패턴 49 소용돌이로 던진 칼 (반대로): 64틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t65] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t65] rdm 6
execute as @e[type=minecraft:text_display,tag=rlk_rd_t64] run data modify entity @s {} merge from entity @s data.a
