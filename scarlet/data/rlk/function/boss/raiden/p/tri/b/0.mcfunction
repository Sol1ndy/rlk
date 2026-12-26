# 패턴 1 빠르게 세 번 베기: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..6 run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/tri/k/2
execute if score #pt rdm matches 6 at @s rotated as @s rotated ~ 0 positioned ^-0.29 ^0 ^0.12 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 7 run function rlk:boss/raiden/p/tri/k/7
