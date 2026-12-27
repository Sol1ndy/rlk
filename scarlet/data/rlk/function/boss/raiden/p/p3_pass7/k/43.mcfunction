# 패턴 32 다섯 손으로 일곱 번: 43틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t44] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t44] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t43] run data modify entity @s {} merge from entity @s data.a
