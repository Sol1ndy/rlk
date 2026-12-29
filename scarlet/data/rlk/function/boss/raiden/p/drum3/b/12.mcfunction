# 패턴 13 북 3: 96 ~ 103틱
execute if score #pt rdm matches 103 if function rlk:boss/raiden/p/drum3/r/3 run return 0
execute if score #pt rdm matches ..99 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 103 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..99 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 100..102 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 103 run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/drum3/k/98
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/drum3/k/99
execute at @s if score #pt rdm matches 100 run function rlk:boss/raiden/p/drum3/k/100
execute at @s if score #pt rdm matches 101 run function rlk:boss/raiden/p/drum3/k/101
execute at @s if score #pt rdm matches 102 run function rlk:boss/raiden/p/drum3/k/102
execute at @s if score #pt rdm matches 103 run function rlk:boss/raiden/p/drum3/k/103
