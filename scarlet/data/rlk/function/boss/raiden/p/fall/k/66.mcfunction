# 패턴 5 쓰러지는 창: 66틱
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/wind
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t67] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t67] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t66] run data modify entity @s {} merge from entity @s data.a
