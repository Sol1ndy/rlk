# 패턴 7 번개 창 세 자루, 파고들기: 40 ~ 47틱
execute if score #pt rdm matches 42 run scoreboard players set #left rdm 5
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 42..46 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 40 run function rlk:boss/raiden/rig/volt/low
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/cast/k/45
execute if score #pt rdm matches 46 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0 ^-0.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 47 run function rlk:boss/raiden/core/dist
