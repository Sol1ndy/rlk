# 패턴 3 연속 찌르기: 16 ~ 23틱
execute if score #pt rdm matches 16 run scoreboard players set #left rdm 3
execute if score #pt rdm matches 20 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 20 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/2
execute if score #pt rdm matches 21 run scoreboard players set #left rdm 3
execute if score #pt rdm matches ..17 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 20..22 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..17 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 18 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 21..22 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 23 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/stab/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/stab/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/stab/k/19
execute if score #pt rdm matches 20 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/stab/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/stab/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/stab/k/23
