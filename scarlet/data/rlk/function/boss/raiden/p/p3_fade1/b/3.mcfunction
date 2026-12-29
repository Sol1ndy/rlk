# 패턴 51 사라지는 박자 1: 24 ~ 31틱
execute if score #pt rdm matches 30 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 30 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_fade1/met/2
execute if score #pt rdm matches 30 if score #res rdm matches 2..3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 30 unless score #res rdm matches 3 unless score #res rdm matches 5 run scoreboard players set #wt rdm 6
execute if score #pt rdm matches 30 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 24 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 30.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 25..28 run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/p3_fade1/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/p3_fade1/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/p3_fade1/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_fade1/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_fade1/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/p3_fade1/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/p3_fade1/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_fade1/k/31
