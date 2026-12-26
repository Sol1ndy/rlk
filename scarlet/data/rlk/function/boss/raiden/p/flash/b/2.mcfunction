# 패턴 4 파고들어 세 번, 옆에서 한 번: 16 ~ 23틱
execute if score #pt rdm matches 16 run scoreboard players set #left rdm 3
execute if score #pt rdm matches 20 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 20 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/flash/met/2
execute if score #pt rdm matches 21 run scoreboard players set #left rdm 3
execute if score #pt rdm matches 16 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 20..21 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 16 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 17..18 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 21 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 22.. run function rlk:boss/raiden/core/rim/lunge
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/flash/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/flash/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/flash/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/flash/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/flash/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/flash/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/flash/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/flash/k/23
