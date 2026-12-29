# 패턴 55 사라지는 박자 5: 16 ~ 23틱
execute if score #pt rdm matches 21 run scoreboard players set #wt rdm 6
function rlk:mboss/mv/turn {max:6}
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/p3_fade5/k/20
execute if score #pt rdm matches 23 run function rlk:boss/raiden/fade/free
