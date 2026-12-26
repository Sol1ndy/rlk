# 패턴 8 막고 한 번씩: 56 ~ 63틱
execute if score #pt rdm matches 59 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..59 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 59 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 60.. run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 58 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/block/k/59
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/block/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/block/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/block/k/63
