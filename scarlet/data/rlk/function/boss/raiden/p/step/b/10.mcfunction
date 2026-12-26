# 패턴 1 큰 걸음 베기: 80 ~ 87틱
execute if score #pt rdm matches 85 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..85 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..82 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 85 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 86.. run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 82 at @s rotated as @s rotated ~ 0 positioned ^0.2 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #pt rdm matches 84 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/step/k/85
