# 패턴 12 북 2: 48 ~ 55틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..51 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 52.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/drum2/k/49
