# 패턴 54 사라지는 박자 4: 22틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t23] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t23] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t22] run data modify entity @s {} merge from entity @s data.a
