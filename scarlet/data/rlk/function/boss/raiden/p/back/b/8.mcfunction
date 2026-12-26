# 패턴 2 되돌려 베기: 64 ~ 71틱
execute if score #pt rdm matches 70 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..68 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 70.. run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 68 at @s rotated as @s rotated ~ 0 positioned ^-0.31 ^0 ^-0.49 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #pt rdm matches 69 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 71 run function rlk:boss/raiden/p/back/k/71
