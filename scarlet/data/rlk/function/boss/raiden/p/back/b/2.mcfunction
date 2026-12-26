# 패턴 2 되돌려 베기: 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^0.23 ^0 ^-0.1 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #pt rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^-2.94 ^1.43 ^-2.27 run function rlk:boss/raiden/fx/snd/draw
