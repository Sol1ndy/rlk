# 패턴 47 엇박 두 번 (늦게): 24 ~ 31틱
execute if score #pt rdm matches 25 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 25 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_c/met/2
execute if score #pt rdm matches 28 run scoreboard players set #left rdm 7
execute if score #pt rdm matches 25.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 28.. run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/p3_hide2_c/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/p3_hide2_c/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_hide2_c/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_hide2_c/k/27
