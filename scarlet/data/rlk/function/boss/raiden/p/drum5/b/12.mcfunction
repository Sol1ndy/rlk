# 패턴 15 북 5: 96 ~ 103틱
execute if score #pt rdm matches 102 if function rlk:boss/raiden/p/drum5/r/1 run return 0
execute if score #pt rdm matches 96 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 102.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 96 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 97..101 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 102.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 96 run function rlk:boss/raiden/p/drum5/k/96
execute at @s if score #pt rdm matches 97 run function rlk:boss/raiden/p/drum5/k/97
execute at @s if score #pt rdm matches 98 run function rlk:boss/raiden/p/drum5/k/98
execute at @s if score #pt rdm matches 99 run function rlk:boss/raiden/p/drum5/k/99
execute at @s if score #pt rdm matches 100 run function rlk:boss/raiden/p/drum5/k/100
execute at @s if score #pt rdm matches 101 run function rlk:boss/raiden/p/drum5/k/101
execute at @s if score #pt rdm matches 102 run function rlk:boss/raiden/p/drum5/k/102
execute at @s if score #pt rdm matches 103 run function rlk:boss/raiden/p/drum5/k/103
