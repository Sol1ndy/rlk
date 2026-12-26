# 패턴 3 길어지는 찌르기: 24 ~ 31틱
execute if score #pt rdm matches 31 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 31 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/long/k/31
