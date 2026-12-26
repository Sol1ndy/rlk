# 패턴 8 막고 한 번씩: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 5 at @s rotated as @s rotated ~ 0 positioned ^-0.25 ^0 ^-0.48 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.03 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
