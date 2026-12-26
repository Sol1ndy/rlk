# 패턴 43 물레 (셋째 뒤에 쉼): 8 ~ 15틱
execute if score #pt rdm matches 13 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 8 run function rlk:boss/raiden/core/go/in
execute if score #pt rdm matches 13.. run function rlk:boss/raiden/core/go/in
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/wheel_c/k/8
execute if score #pt rdm matches 12 run function rlk:boss/raiden/core/dist
