# 패턴 2 되돌려 베기: 56 ~ 63틱
execute if score #pt rdm matches 56 run scoreboard players set #left rdm 13
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 62 at @s rotated as @s rotated ~ 0 positioned ^0.24 ^0 ^-0.1 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
