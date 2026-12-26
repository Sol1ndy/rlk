# 패턴 5 쓰러지는 창: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.32 ^0 ^0.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:8}
