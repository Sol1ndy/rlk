# 패턴 32 다섯 손으로 일곱 번: 50틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t50] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.06 ^1.43 ^0.6 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^-0.06 ^1.43 ^0.6 run function rlk:boss/raiden/fx/snd/p3/pass
