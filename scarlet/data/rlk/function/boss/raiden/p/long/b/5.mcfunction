# 패턴 3 길어지는 찌르기: 40 ~ 47틱
execute if score #pt rdm matches 44 run scoreboard players set #left rdm 7
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 44.. run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 43 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/long/k/45
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/long/k/47
