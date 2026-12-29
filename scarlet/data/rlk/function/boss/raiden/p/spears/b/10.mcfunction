# 패턴 18 번개 창 다섯, 내려찍기: 80 ~ 87틱
execute if score #pt rdm matches ..85 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..85 run function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 86.. run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 80 run function rlk:boss/raiden/rig2/volt/v_g/low
execute at @s if score #pt rdm matches 83 run function rlk:boss/raiden/p/spears/k/83
execute at @s if score #pt rdm matches 86 run function rlk:boss/raiden/p/spears/k/86
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/spears/k/87
