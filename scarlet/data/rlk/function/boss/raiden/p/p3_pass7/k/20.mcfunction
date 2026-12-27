# 패턴 32 다섯 손으로 일곱 번: 20틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t20] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^3 ^1.84 ^0.29 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^3 ^1.84 ^0.29 run function rlk:boss/scarlet/fx/snd/parry_cue
execute at @s rotated as @s rotated ~ 0 positioned ^0.09 ^1.33 ^0.92 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.09 ^1.33 ^0.92 run function rlk:boss/raiden/fx/snd/p3/pass
