# 패턴 51 사라지는 박자 1: 48 ~ 55틱
execute if score #pt rdm matches 48 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 48 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_fade1/met/4
execute if score #pt rdm matches 48 if score #res rdm matches 2..3 run scoreboard players add #rok rdm 1
execute if score #pt rdm matches 48 unless score #res rdm matches 3 unless score #res rdm matches 5 run scoreboard players set #wt rdm 6
execute if score #pt rdm matches 48 run scoreboard players set #parF cb 0
execute if score #pt rdm matches 50 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..51 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 50..51 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 52.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/p3_fade1/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/p3_fade1/k/49
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/p3_fade1/k/50
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/p3_fade1/k/53
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/p3_fade1/k/54
execute at @s if score #pt rdm matches 55 run function rlk:boss/raiden/p/p3_fade1/k/55
