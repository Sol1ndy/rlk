# 패턴 47 엇박 두 번 (늦게): 32 ~ 39틱
execute if score #pt rdm matches 35 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 35.. run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 34 run function rlk:boss/raiden/core/dist
