# 패턴 13 북 3: 80 ~ 87틱
execute if score #pt rdm matches 81 if function rlk:boss/raiden/p/drum3/r/4 run return 0
execute if score #pt rdm matches 81..83 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 80 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 81..83 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 84.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/drum3/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/drum3/k/81
execute at @s if score #pt rdm matches 84 run function rlk:boss/raiden/p/drum3/k/84
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/drum3/k/85
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/drum3/k/86
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/drum3/k/87
