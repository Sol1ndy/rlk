# 패턴 16 빠르게 네 번 베기: 8 ~ 15틱
execute if score #pt rdm matches ..11 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..11 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 12.. run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 9 run function rlk:boss/raiden/p/cuts/k/9
execute at @s if score #pt rdm matches 12 run function rlk:boss/raiden/p/cuts/k/12
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/cuts/k/13
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/cuts/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/cuts/k/15
