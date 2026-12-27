# 패턴 47 엇박 두 번 (늦게): 60틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t60] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.19 ^1.4 ^1.13 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^-0.19 ^1.4 ^1.13 run function rlk:boss/raiden/fx/snd/p3/pass
