# 패턴 34 던지고 따라가기: 33틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t33] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.82 ^0 ^3.6 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
