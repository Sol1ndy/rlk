# 패턴 62 발목 베기 (두 번): 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.36 ^0 ^-0.11 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:8}
