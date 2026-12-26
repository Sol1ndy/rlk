# 패턴 18 번개 창 다섯, 내려찍기: 96 ~ 100틱
execute if score #pt rdm matches ..99 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..99 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 100 run function rlk:boss/raiden/p2/end
