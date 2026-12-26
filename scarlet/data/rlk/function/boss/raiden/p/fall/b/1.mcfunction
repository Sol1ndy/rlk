# 패턴 5 쓰러지는 창: 8 ~ 15틱
execute if score #pt rdm matches 12 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 12.. run function rlk:boss/raiden/core/go/in
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/fall/k/8
execute if score #pt rdm matches 11 run function rlk:boss/raiden/core/dist
