# 패턴 2 두 번, 쉼, 두 번: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..6 run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/duo/k/2
execute if score #pt rdm matches 6 at @s rotated as @s rotated ~ 0 positioned ^-0.25 ^0 ^0.16 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 7 run function rlk:boss/raiden/p/duo/k/7
