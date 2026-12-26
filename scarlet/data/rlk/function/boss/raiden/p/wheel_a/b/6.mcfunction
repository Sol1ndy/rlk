# 패턴 4 물레: 48 ~ 55틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 51 at @s rotated as @s rotated ~ 0 positioned ^-0.17 ^0 ^-0.17 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #pt rdm matches 52 at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^1.4 ^-0.08 run function rlk:boss/raiden/fx/snd/turn
execute if score #pt rdm matches 55 run function rlk:boss/raiden/core/dist
