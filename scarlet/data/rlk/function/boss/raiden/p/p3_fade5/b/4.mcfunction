# 패턴 55 사라지는 박자 5: 32 ~ 39틱
function rlk:mboss/mv/turn {max:6}
execute if score #pt rdm matches 32 run function rlk:boss/raiden/fade/free
execute if score #pt rdm matches 39 run function rlk:boss/raiden/fade/free
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_fade5/k/38
