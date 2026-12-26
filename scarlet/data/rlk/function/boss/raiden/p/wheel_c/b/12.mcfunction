# 패턴 43 물레 (셋째 뒤에 쉼): 96 ~ 103틱
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/wheel_c/k/96
execute if score #pt rdm matches 97 as @e[type=minecraft:text_display,tag=rlk_rd_t97] run data modify entity @s {} merge from entity @s data.a
execute if score #pt rdm matches 98 at @s rotated as @s rotated ~ 0 positioned ^0.11 ^0 ^2.89 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
