# 패턴 54 사라지는 박자 4: 24 ~ 31틱
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..28 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 30.. run function rlk:boss/raiden/fade/free
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_fade4/k/29
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/dist
