# 패턴 12 북 2: 48 ~ 55틱
execute if score #pt rdm matches 54 if function rlk:boss/raiden/p/drum2/r/1 run return 0
execute if score #pt rdm matches 48 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 54.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 48 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 49..53 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 54.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/drum2/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/drum2/k/50
execute at @s if score #pt rdm matches 51 run function rlk:boss/raiden/p/drum2/k/51
execute at @s if score #pt rdm matches 52 run function rlk:boss/raiden/p/drum2/k/52
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/drum2/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/drum2/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/drum2/k/55
