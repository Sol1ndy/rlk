# 패턴 31 다섯 손으로 다섯 번: 30틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t30] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-2.6 ^1.34 ^0.8 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s rotated as @s rotated ~ 0 positioned ^-2.6 ^1.34 ^0.8 run function rlk:boss/scarlet/fx/snd/parry_cue
execute at @s rotated as @s rotated ~ 0 positioned ^0.4 ^1.61 ^0.89 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.4 ^1.61 ^0.89 run function rlk:boss/raiden/fx/snd/p3/pass
