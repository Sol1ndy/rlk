# 패턴 52 사라지는 박자 2: 41틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t41] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.01 ^1.59 ^0.55 run function rlk:boss/raiden/fx/p3/pass
function rlk:boss/raiden/rig3/volt/v_b/low
