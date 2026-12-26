# 패턴 43 물레 (셋째 뒤에 쉼): 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..21 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-0.17 ^0 ^-0.39 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #pt rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^-0.29 ^1.37 ^0.18 run function rlk:boss/raiden/fx/snd/turn
