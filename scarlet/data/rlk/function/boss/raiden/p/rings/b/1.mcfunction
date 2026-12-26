# 패턴 21 퍼지는 번개 두 겹: 8 ~ 15틱
execute if score #pt rdm matches ..12 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..10 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 11 run function rlk:boss/raiden/p2/glide/keep2
execute if score #pt rdm matches 12 run function rlk:boss/raiden/p2/glide/keep1
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/rings/k/8
execute if score #pt rdm matches 13 run scoreboard players set #gv rdm 0
