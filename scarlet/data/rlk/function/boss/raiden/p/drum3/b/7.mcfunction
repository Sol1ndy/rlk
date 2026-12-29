# 패턴 13 북 3: 56 ~ 63틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..62 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 63 run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/drum3/k/60
