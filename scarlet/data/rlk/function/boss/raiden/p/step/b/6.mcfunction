# 패턴 1 큰 걸음 베기: 48 ~ 55틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..54 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 49 at @s rotated as @s rotated ~ 0 positioned ^0.27 ^0 ^-0.43 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 54 at @s rotated as @s rotated ~ 0 positioned ^-0.21 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
