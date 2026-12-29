# 패턴 3 연속 찌르기: 32 ~ 39틱
execute if score #pt rdm matches 33 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 33 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/3
execute if score #pt rdm matches 34 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 33.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 34.. run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/stab/k/32
execute if score #pt rdm matches 33 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 37 at @s rotated as @s rotated ~ 0 positioned ^0.43 ^0 ^0.04 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/stab/k/39
