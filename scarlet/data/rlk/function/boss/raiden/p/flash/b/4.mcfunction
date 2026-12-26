# 패턴 4 파고들어 세 번, 옆에서 한 번: 32 ~ 39틱
execute if score #pt rdm matches 34 run scoreboard players set #left rdm 5
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 34..38 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 32 run function rlk:boss/raiden/rig/volt/low
execute if score #pt rdm matches 33 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/flash/k/37
execute if score #pt rdm matches 38 at @s rotated as @s rotated ~ 0 positioned ^-0.19 ^0 ^-0.31 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/dist
