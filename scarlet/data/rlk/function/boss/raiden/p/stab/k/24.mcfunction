# 패턴 3 연속 찌르기: 24틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t24] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^1.44 ^2.48 run function rlk:boss/raiden/fx/snd/zap
execute at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^0.95 ^2.48 run function rlk:boss/raiden/fx/p/arc {r:7}
