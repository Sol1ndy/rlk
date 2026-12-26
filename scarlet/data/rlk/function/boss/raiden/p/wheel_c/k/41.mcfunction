# 패턴 43 물레 (셋째 뒤에 쉼): 41틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t42] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t42] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t41] run data modify entity @s {} merge from entity @s data.a
