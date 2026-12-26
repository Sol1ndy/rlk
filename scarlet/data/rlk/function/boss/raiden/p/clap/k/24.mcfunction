# 패턴 20 두 손으로 덮치기, 내려찍기: 24틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t24] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.32 ^4 run function rlk:boss/raiden/fx/p2/clap
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.32 ^4 run function rlk:boss/raiden/fx/snd/p2/clap
