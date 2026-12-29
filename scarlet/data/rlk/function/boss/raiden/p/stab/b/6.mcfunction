# 패턴 3 연속 찌르기: 48 ~ 55틱
execute if score #pt rdm matches 53 run scoreboard players set #left rdm 3
execute if score #pt rdm matches ..51 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..50 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 53.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/stab/k/49
execute if score #pt rdm matches 50 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.07 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 51 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/stab/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/stab/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/stab/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/stab/k/55
