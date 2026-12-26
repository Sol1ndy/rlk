# 패턴 2 되돌려 베기: 72 ~ 79틱
execute if score #pt rdm matches 79 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 79 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/back/met/3
execute if score #pt rdm matches 79 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches ..76 run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/back/k/73
execute at @s if score #pt rdm matches 74 run function rlk:boss/raiden/p/back/k/74
execute at @s if score #pt rdm matches 75 run function rlk:boss/raiden/p/back/k/75
execute at @s if score #pt rdm matches 76 run function rlk:boss/raiden/p/back/k/76
execute at @s if score #pt rdm matches 77 run function rlk:boss/raiden/p/back/k/77
execute at @s if score #pt rdm matches 78 run function rlk:boss/raiden/p/back/k/78
execute at @s if score #pt rdm matches 79 run function rlk:boss/raiden/p/back/k/79
