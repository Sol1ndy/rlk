# 패턴 3 연속 찌르기: 40 ~ 47틱
execute if score #pt rdm matches 42 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 42 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/4
execute if score #pt rdm matches 44 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 42.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 40 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 44.. run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/stab/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/stab/k/41
execute if score #pt rdm matches 42 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/stab/k/43
execute if score #pt rdm matches 47 at @s rotated as @s rotated ~ 0 positioned ^-0.46 ^0 ^-0.46 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
