# 패턴 8 막고 한 번씩: 80 ~ 87틱
execute if score #pt rdm matches 87 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 87 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 86 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/block/k/87
