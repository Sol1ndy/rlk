# 패턴 43 엇박 두 번 (이르게): 26틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t27] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t27] rdm 5
execute as @e[type=minecraft:text_display,tag=rlk_rd_t26] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.46 ^1.85 ^0.73 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^-0.46 ^1.85 ^0.73 run function rlk:boss/raiden/fx/snd/p3/pass
