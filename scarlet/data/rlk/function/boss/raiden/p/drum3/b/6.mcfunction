# 패턴 13 북 3: 48 ~ 55틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..50 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 51.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/drum3/k/48
