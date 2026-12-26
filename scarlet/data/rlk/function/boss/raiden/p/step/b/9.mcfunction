# 패턴 1 큰 걸음 베기: 72 ~ 79틱
execute if score #pt rdm matches 73 run scoreboard players set #left rdm 10
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 73.. run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 72 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 77 at @s rotated as @s rotated ~ 0 positioned ^-0.27 ^0 ^-0.42 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
