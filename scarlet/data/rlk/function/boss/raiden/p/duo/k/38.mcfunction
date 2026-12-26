# 패턴 2 두 번, 쉼, 두 번: 38틱
execute rotated ~ 0 run tp @e[type=minecraft:text_display,tag=rlk_rd_t39] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:text_display,tag=rlk_rd_t39] rdm 7
execute as @e[type=minecraft:text_display,tag=rlk_rd_t38] run data modify entity @s {} merge from entity @s data.a
scoreboard players set #btRun tmp 0
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^1.29 ^2.28 run function rlk:boss/raiden/fx/snd/zap_big
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^0.95 ^2.28 run function rlk:boss/raiden/fx/p/arc {r:7}
execute at @s rotated as @s rotated ~ 0 positioned ^0.39 ^1.29 ^2.28 run function rlk:boss/raiden/fx/p/cut {a:-57}
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^1.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/wind
