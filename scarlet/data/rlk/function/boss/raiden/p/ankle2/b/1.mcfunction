# 패턴 62 발목 쓸기 (두 번): 8 ~ 15틱
execute if score #pt rdm matches 9 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..11 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 9..11 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 12..14 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 8 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/ankle2/k/13
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/ankle2/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/ankle2/k/15
