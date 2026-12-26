# 패턴 8 막고 한 번씩: 16 ~ 23틱
execute if score #pt rdm matches 16 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..21 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^0.2 ^0 ^0.32 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-0.21 ^0 ^-0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^0.52 ^0.91 ^0.81 run function rlk:boss/raiden/fx/snd/shove
