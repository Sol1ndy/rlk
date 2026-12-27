# 패턴 44 오프닝의 검기: 68틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t69] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t69] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t68] run data modify entity @s {} merge from entity @s data.a
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/wave_run
