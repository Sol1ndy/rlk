# 패턴 43 엇박 두 번 (이르게): 44틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t45] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t45] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t44] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.92 ^1.58 ^0.67 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^-0.92 ^1.58 ^0.67 run function rlk:boss/raiden/fx/snd/p3/pass
function rlk:boss/raiden/rig3/volt/v_h/high
