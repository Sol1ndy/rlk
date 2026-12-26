# 패턴 9 발목 쓸기: 18틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t19] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t19] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t18] run data modify entity @s {} merge from entity @s data.a
