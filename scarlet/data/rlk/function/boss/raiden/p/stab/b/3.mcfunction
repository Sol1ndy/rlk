# 패턴 3 연속 찌르기: 24 ~ 31틱
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 24 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/2
execute if score #pt rdm matches 25 run scoreboard players set #left rdm 7
execute if score #pt rdm matches ..30 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 25..30 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 28 at @s rotated as @s rotated ~ 0 positioned ^-0.54 ^0 ^-0.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/stab/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/stab/k/31
