# 패턴 11 북 1: 32 ~ 39틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..34 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 35.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/drum1/k/32
