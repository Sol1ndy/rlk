# 패턴 20 두 손으로 덮치기, 내려찍기: 8 ~ 15틱
execute if score #pt rdm matches ..14 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..14 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 15 run function rlk:boss/raiden/p2/glide/lock
execute at @s if score #pt rdm matches 12 run function rlk:boss/raiden/p/clap/k/12
