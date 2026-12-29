# 패턴 14 북 4: 72 ~ 79틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..76 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 77.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/drum4/k/74
