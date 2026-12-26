# 패턴 18 번개 창 다섯, 내려찍기: 1 ~ 7틱
execute if score #pt rdm matches ..2 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 6.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 1 run function rlk:boss/raiden/p2/glide/hold
execute if score #pt rdm matches 7 run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/spears/k/2
