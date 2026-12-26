# 패턴 15 북 5: 56 ~ 63틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..60 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 61.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 58 run function rlk:boss/raiden/p/drum5/k/58
