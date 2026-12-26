# 패턴 1 큰 걸음 베기: 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..6 run function rlk:boss/raiden/core/go/in
execute at @s if score #pt rdm matches 6 run function rlk:boss/raiden/p/step/k/6
