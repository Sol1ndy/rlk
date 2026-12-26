# 패턴 20 두 손으로 덮치기, 내려찍기: 64 ~ 68틱
execute if score #pt rdm matches ..67 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..67 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 68 run function rlk:boss/raiden/p2/end
