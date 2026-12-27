# 패턴 47 엇박 두 번 (늦게): 40 ~ 47틱
execute if score #pt rdm matches 42 run scoreboard players set #left rdm 8
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..41 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 42.. run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/dist
