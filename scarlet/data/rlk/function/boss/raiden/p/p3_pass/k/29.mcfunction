# 패턴 31 다섯 손으로 다섯 번: 29틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t30] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t30] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t29] run data modify entity @s {} merge from entity @s data.a
function rlk:boss/raiden/rig3/volt/v_h/high
