# 패턴 1 큰 걸음 베기: 8 ~ 15틱
execute if score #pt rdm matches 11 run scoreboard players set #left rdm 10
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 11.. run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 10 run function rlk:boss/raiden/core/dist
