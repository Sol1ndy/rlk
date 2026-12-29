# 패턴 47 엇박 두 번 (늦게): 61틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t62] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t62] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t61] run data modify entity @s {} merge from entity @s data.a
function rlk:boss/raiden/rig3/volt/v_h/high
