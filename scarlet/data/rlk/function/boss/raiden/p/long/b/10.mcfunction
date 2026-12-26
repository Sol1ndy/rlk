# 패턴 3 길어지는 찌르기: 80 ~ 87틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..84 run function rlk:boss/raiden/core/go/draw
execute if score #pt rdm matches 84 at @s rotated as @s rotated ~ 0 positioned ^-0.53 ^0 ^-0.42 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/long/k/87
