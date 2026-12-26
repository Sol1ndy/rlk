# 패턴 20 두 손으로 덮치기, 내려찍기: 24 ~ 31틱
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 25.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 24 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 25.. run function rlk:boss/raiden/p2/glide/keep
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/clap/k/24
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/clap/k/28
