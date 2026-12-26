# 패턴 12 북 2: 56틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t56] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^2.84 ^3.22 ^1.72 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^2.84 ^3.22 ^1.72 run function rlk:boss/scarlet/fx/snd/parry_cue
