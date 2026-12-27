# 패턴 53 사라지는 박자 3: 24 ~ 31틱
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..28 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 30.. run function rlk:boss/raiden/fade/free
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_fade3/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_fade3/k/30
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/dist
