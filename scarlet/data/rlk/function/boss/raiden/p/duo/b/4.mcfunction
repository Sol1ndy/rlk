# 패턴 2 두 번, 쉼, 두 번: 32 ~ 39틱
execute if score #pt rdm matches 35 run scoreboard players set #left rdm 5
execute if score #pt rdm matches ..35 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..33 run function rlk:boss/raiden/core/rim/in
execute if score #pt rdm matches 35 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 36.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/duo/k/33
execute if score #pt rdm matches 34 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/duo/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/duo/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/duo/k/39
