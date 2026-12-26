# 패턴 3 연속 찌르기: 32 ~ 39틱
execute if score #pt rdm matches 32 run scoreboard players set #left rdm 5
execute if score #pt rdm matches 39 run scoreboard players set #left rdm 3
execute if score #pt rdm matches ..37 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..36 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 34 at @s rotated as @s rotated ~ 0 positioned ^-0.46 ^0 ^-0.46 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/stab/k/35
execute if score #pt rdm matches 36 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.07 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 37 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/stab/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/stab/k/39
