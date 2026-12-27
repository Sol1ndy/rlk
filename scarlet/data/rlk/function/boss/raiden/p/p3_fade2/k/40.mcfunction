# 패턴 52 사라지는 박자 2: 40틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t41] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t41] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t40] run data modify entity @s {} merge from entity @s data.a
