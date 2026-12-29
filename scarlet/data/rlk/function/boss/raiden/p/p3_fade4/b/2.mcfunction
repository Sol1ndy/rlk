# 패턴 54 사라지는 박자 4: 16 ~ 23틱
execute if score #pt rdm matches 21 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 21 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_fade4/met/1
execute if score #pt rdm matches 21 if score #res rdm matches 2..3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 21 unless score #res rdm matches 3 unless score #res rdm matches 5 run scoreboard players set #wt rdm 6
execute if score #pt rdm matches 21 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 23 run scoreboard players set #left rdm 6
execute if score #pt rdm matches 21.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..19 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 23 run function rlk:boss/raiden/core/rim/in
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_fade4/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/p3_fade4/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/p3_fade4/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_fade4/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/p3_fade4/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/p3_fade4/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/p3_fade4/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/p3_fade4/k/23
