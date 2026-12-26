# 패턴 8 막고 한 번씩: 96 ~ 103틱
execute if score #pt rdm matches 96 as @e[type=minecraft:text_display,tag=rlk_rd_t96] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 97 at @s rotated as @s rotated ~ 0 positioned ^1.47 ^0 ^3.37 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #pt rdm matches 102 at @s rotated as @s rotated ~ 0 positioned ^1.67 ^0 ^3.36 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
