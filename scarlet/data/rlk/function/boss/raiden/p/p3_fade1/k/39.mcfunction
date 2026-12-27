# 패턴 51 사라지는 박자 1: 39틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t40] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t40] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t39] run data modify entity @s {} merge from entity @s data.a
function rlk:boss/raiden/rig3/volt/v_h/high
