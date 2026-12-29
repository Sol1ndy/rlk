# 패턴 32 다섯 손으로 일곱 번: 68틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t68] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0.55 ^1.99 ^0.47 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.55 ^1.99 ^0.47 run function rlk:boss/raiden/fx/snd/p3/pass
