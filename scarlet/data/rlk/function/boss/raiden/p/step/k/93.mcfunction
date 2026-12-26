# 패턴 1 큰 걸음 베기: 93틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t94] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t94] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t93] run data modify entity @s {} merge from entity @s data.a
