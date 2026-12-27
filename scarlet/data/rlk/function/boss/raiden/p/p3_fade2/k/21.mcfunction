# 패턴 52 사라지는 박자 2: 21틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t22] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t22] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t21] run data modify entity @s {} merge from entity @s data.a
function rlk:boss/raiden/rig3/volt/v_h/high
