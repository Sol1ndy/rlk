# 패턴 4 파고들어 세 번, 옆에서 한 번: 40 ~ 47틱
execute if score #pt rdm matches 42 run scoreboard players set #left rdm 5
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 42..46 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 40 run function rlk:boss/raiden/rig/volt/low
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/flash/k/45
execute if score #pt rdm matches 46 at @s rotated as @s rotated ~ 0 positioned ^-0.19 ^0 ^-0.31 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 47 run function rlk:boss/raiden/core/dist
