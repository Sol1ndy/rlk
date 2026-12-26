# 패턴 8 막고 한 번씩: 40 ~ 47틱
function rlk:mboss/mv/turn {max:13}
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/block/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/block/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/block/k/42
execute if score #pt rdm matches 47 at @s rotated as @s rotated ~ 0 positioned ^3.59 ^0 ^-0.59 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
