# 패턴 2 두 번, 쉼, 두 번: 24 ~ 31틱
execute if score #pt rdm matches 29 run scoreboard players set #left rdm 4
execute if score #pt rdm matches ..28 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..27 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 29.. run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 24 at @s rotated as @s rotated ~ 0 positioned ^-0.45 ^0 ^-0.11 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/duo/k/26
execute if score #pt rdm matches 27 at @s rotated as @s rotated ~ 0 positioned ^-0.05 ^0 ^0.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 28 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/duo/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/duo/k/31
