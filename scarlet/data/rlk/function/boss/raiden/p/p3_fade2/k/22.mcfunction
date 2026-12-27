# 패턴 52 사라지는 박자 2: 22틱
function rlk:boss/raiden/core/dist
execute as @e[type=minecraft:text_display,tag=rlk_rd_t22] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.09 ^1.35 ^0.82 run function rlk:boss/raiden/fx/p3/pass
