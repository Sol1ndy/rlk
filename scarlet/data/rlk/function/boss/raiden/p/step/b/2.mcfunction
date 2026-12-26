# 패턴 1 큰 걸음 베기: 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/core/go/in
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/step/k/20
