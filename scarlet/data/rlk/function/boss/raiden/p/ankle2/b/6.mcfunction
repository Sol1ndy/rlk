# 패턴 62 발목 베기 (두 번): 48 ~ 55틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..53 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 51 at @s rotated as @s rotated ~ 0 positioned ^0.36 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #pt rdm matches 53 at @s rotated as @s rotated ~ 0 positioned ^-0.37 ^0 ^-0.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/ankle2/k/54
