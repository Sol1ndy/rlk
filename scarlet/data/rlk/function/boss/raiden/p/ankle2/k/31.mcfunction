# 패턴 62 발목 쓸기 (두 번): 31틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t32] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t32] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t31] run data modify entity @s {} merge from entity @s data.a
