# 패턴 55 사라지는 박자 5: 57틱
execute as @e[type=minecraft:text_display,tag=rlk_rd_t57] run data modify entity @s {} merge from entity @s data.a
execute at @s rotated as @s rotated ~ 0 positioned ^-0.08 ^0 ^3.72 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
