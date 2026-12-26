# 패턴 62 발목 베기 (두 번): 69틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t70] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t70] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t69] run data modify entity @s {} merge from entity @s data.a
