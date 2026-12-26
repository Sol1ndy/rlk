# 패턴 1 큰 걸음 베기: 40 ~ 47틱
execute if score #pt rdm matches 45 run scoreboard players set #left rdm 10
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 45.. run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 44 run function rlk:boss/raiden/core/dist
