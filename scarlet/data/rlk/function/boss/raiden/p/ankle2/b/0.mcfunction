# 패턴 62 발목 쓸기 (두 번): 1 ~ 7틱
execute if score #pt rdm matches 1 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..6 run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 2 run function rlk:boss/raiden/p/ankle2/k/2
execute at @s if score #pt rdm matches 4 run function rlk:boss/raiden/p/ankle2/k/4
execute if score #pt rdm matches 7 run function rlk:boss/raiden/core/dist
