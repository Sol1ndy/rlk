# 패턴 16 빠르게 네 번 베기: 64 ~ 71틱
execute if score #pt rdm matches ..70 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..70 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 71 run function rlk:boss/raiden/p2/end
