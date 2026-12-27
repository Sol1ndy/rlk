# 패턴 54 사라지는 박자 4: 32 ~ 39틱
execute if score #pt rdm matches 32 run scoreboard players set #left rdm 6
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..37 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 32 run function rlk:boss/raiden/fade/free
execute if score #pt rdm matches 39 run function rlk:boss/raiden/fade/free
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_fade4/k/38
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/dist
