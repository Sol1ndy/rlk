# 패턴 31 다섯 손으로 다섯 번: 52틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t53] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t53] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t52] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0.31 ^1.55 ^0.55 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.31 ^1.55 ^0.55 run function rlk:boss/raiden/fx/snd/p3/pass
function rlk:boss/raiden/rig3/volt/v_h/high
