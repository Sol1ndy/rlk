# 패턴 5 쓰러지는 창: 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^-0.24 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:9}
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/fall/k/22
