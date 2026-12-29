# 패턴 32 다섯 손으로 일곱 번: 30틱
function rlk:boss/raiden/core/dist
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t31] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t31] rdm 4
execute as @e[type=minecraft:text_display,tag=rlk_rd_t30] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0.83 ^1.76 ^0.44 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.83 ^1.76 ^0.44 run function rlk:boss/raiden/fx/snd/p3/pass
