# 패턴 3 연속 찌르기: 16 ~ 23틱
execute if score #pt rdm matches 16 run scoreboard players set #left rdm 7
execute if score #pt rdm matches ..21 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..21 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 22 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^0.43 ^0 ^0.05 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/stab/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/stab/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/stab/k/23
