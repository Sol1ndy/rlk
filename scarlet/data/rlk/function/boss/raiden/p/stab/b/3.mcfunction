# 패턴 3 연속 찌르기: 24 ~ 31틱
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 25 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/3
execute if score #pt rdm matches 26 run scoreboard players set #left rdm 3
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 30 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/stab/met/4
execute if score #pt rdm matches 25..27 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 30.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 26..27 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 28 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/stab/k/24
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/stab/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/stab/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/stab/k/29
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/stab/k/31
