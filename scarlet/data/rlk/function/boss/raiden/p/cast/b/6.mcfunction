# 패턴 7 번개 창 세 자루, 파고들기: 48 ~ 55틱
execute if score #pt rdm matches 51 run scoreboard players set #left rdm 5
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 51.. run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 49 run function rlk:boss/raiden/rig/volt/low
execute if score #pt rdm matches 50 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/cast/k/54
execute if score #pt rdm matches 55 at @s rotated as @s rotated ~ 0 positioned ^-0.56 ^0 ^-0.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
