# 패턴 51 사라지는 박자 1: 22틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t22] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-3.01 ^1.85 ^0.19 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^-3.01 ^1.85 ^0.19 run function rlk:boss/scarlet/fx/snd/parry_cue
execute at @s rotated as @s rotated ~ 0 positioned ^-0.09 ^1.35 ^0.82 run function rlk:boss/raiden/fx/p3/pass
