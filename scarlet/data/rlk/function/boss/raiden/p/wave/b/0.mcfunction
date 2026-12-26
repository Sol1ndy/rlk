# 패턴 8 바닥을 달리는 번개: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:18}
function rlk:boss/raiden/p/wave/keep
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/wave/k/2
execute at @s if score #pt rdm matches 4 run function rlk:boss/raiden/p/wave/k/4
