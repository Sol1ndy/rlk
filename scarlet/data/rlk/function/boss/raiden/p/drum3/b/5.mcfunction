# 패턴 13 북 3: 40 ~ 47틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..42 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 43.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/drum3/k/40
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/drum3/k/46
