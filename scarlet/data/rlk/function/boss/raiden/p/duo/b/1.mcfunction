# 패턴 2 두 번, 쉼, 두 번: 8 ~ 15틱
execute if score #pt rdm matches 9 run scoreboard players set #left rdm 5
execute if score #pt rdm matches 15 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 15 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/duo/met/1
execute if score #pt rdm matches ..9 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 15 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 9 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 10..13 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 8 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 10 run function rlk:boss/raiden/p/duo/k/10
execute at @s if score #pt rdm matches 11 run function rlk:boss/raiden/p/duo/k/11
execute at @s if score #pt rdm matches 12 run function rlk:boss/raiden/p/duo/k/12
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/duo/k/13
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/duo/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/duo/k/15
