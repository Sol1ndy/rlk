# 패턴 31 다섯 손으로 다섯 번: 19틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t20] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t20] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t19] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.37 ^1.53 ^0.62 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^-0.37 ^1.53 ^0.62 run function rlk:boss/raiden/fx/snd/p3/pass
