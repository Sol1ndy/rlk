# 패턴 43 엇박 두 번 (이르게): 16 ~ 23틱
execute if score #pt rdm matches 17 run scoreboard players set #left rdm 5
execute if score #pt rdm matches 23 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 23 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_hide2_a/met/2
execute if score #pt rdm matches ..17 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 23 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 18..21 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_hide2_a/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_hide2_a/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_hide2_a/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_hide2_a/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/p3_hide2_a/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/p3_hide2_a/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/p3_hide2_a/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/p3_hide2_a/k/23
