# 패턴 33 칼과 빈손: 19틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t19] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^0.04 ^1.41 ^0.64 run function rlk:boss/raiden/fx/p3/pass
execute at @s rotated as @s rotated ~ 0 positioned ^0.04 ^1.41 ^0.64 run function rlk:boss/raiden/fx/snd/p3/pass
function rlk:boss/raiden/rig3/volt/v_b/low
