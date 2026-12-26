# 패턴 10 흘려내고 옆에서: 8 ~ 15틱
execute if score #pt rdm matches 10 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 15 run scoreboard players set #left rdm 5
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 10..13 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 15 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 8 run function rlk:boss/raiden/rig/volt/low
execute if score #pt rdm matches 9 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-0.43 ^0 ^-0.26 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/turn/k/13
execute if score #pt rdm matches 14 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/turn/k/15
