# 패턴 62 발목 쓸기 (두 번): 16 ~ 23틱
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 19 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 17.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 19.. run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/ankle2/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/ankle2/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/ankle2/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/ankle2/k/19
