# 패턴 7 번개 창 세 자루, 파고들기: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 5
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..5 run function rlk:boss/raiden/p/cast/keep
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/cast/k/2
execute if score #pt rdm matches 4 at @s rotated as @s rotated ~ 0 positioned ^-0.58 ^0 ^0.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute at @s if score #pt rdm matches 5 run function rlk:boss/raiden/p/cast/k/5
execute if score #pt rdm matches 7 run function rlk:boss/raiden/proj/lance/form/1
