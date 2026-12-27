# 패턴 51 사라지는 박자 1: 30틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t31] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t31] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t30] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.89 ^1.72 ^0.42 run function rlk:boss/raiden/fx/p3/pass
function rlk:boss/raiden/rig3/volt/v_h/high
