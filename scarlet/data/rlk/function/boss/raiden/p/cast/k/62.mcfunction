# 패턴 7 번개 창 세 자루, 파고들기: 62틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t63] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t63] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t62] run data modify entity @s {} merge from entity @s data.a
