# 패턴 51 사라지는 박자 1: 31틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t31] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^2.58 ^1.74 ^0.74 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^2.58 ^1.74 ^0.74 run function rlk:boss/scarlet/fx/snd/parry_cue
