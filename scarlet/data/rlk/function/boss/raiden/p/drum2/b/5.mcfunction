# 패턴 12 북 2: 40 ~ 47틱
function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..43 run function rlk:boss/raiden/p2/glide/come
execute if score #pt rdm matches 44.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/drum2/k/41
