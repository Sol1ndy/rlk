# 패턴 2 두 번, 쉼, 두 번: 32 ~ 39틱
execute if score #pt rdm matches 34 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 34 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/duo/met/3
execute if score #pt rdm matches 35 run scoreboard players set #left rdm 3
execute if score #pt rdm matches 39 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 39 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/duo/met/4
execute if score #pt rdm matches 39 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/opn/duo
execute if score #pt rdm matches 34..35 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 32 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 35 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 36..37 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/duo/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/duo/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/duo/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/duo/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/duo/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/duo/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/duo/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/duo/k/39
