# 패턴 14 북 4: 48 ~ 55틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..52 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 53.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/drum4/k/50
