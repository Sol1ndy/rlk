# 패턴 12 북 2: 32 ~ 39틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..35 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 36.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/drum2/k/33
