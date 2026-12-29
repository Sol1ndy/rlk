# 패턴 11 북 1: 40 ~ 47틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..46 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 47 run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/drum1/k/44
