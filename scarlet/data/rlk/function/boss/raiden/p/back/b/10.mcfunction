# 패턴 2 되돌려 베기: 80 ~ 87틱
execute if score #pt rdm matches 83 run scoreboard players set #left rdm 8
execute if score #pt rdm matches ..85 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 83..85 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 86.. run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/back/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/back/k/81
execute at @s if score #pt rdm matches 82 run function rlk:boss/raiden/p/back/k/82
execute at @s if score #pt rdm matches 85 run function rlk:boss/raiden/p/back/k/85
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/back/k/87
