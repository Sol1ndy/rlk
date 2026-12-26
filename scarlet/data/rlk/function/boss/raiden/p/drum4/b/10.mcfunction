# 패턴 14 북 4: 80 ~ 87틱
execute if score #pt rdm matches 80 if function rlk:boss/raiden/p/drum4/r/3 run return 0
execute if score #pt rdm matches ..82 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..82 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 83.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/drum4/k/80
execute at @s if score #pt rdm matches 83 run function rlk:boss/raiden/p/drum4/k/83
execute at @s if score #pt rdm matches 84 run function rlk:boss/raiden/p/drum4/k/84
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/drum4/k/85
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/drum4/k/86
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/drum4/k/87
