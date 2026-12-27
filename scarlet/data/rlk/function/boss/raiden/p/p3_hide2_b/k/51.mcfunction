# 패턴 46 엇박 두 번: 51틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t52] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t52] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t51] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0.92 ^1.62 ^0.68 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.92 ^1.62 ^0.68 run function rlk:boss/raiden/fx/snd/p3/pass
