# 패턴 8 막고 한 번씩: 8 ~ 15틱
function rlk:mboss/mv/turn {max:13}
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/block/k/8
execute if score #pt rdm matches 15 run function rlk:boss/raiden/core/dist
