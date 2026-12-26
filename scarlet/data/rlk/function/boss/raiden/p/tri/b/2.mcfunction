# 패턴 1 빠르게 세 번 베기: 16 ~ 23틱
execute if score #pt rdm matches 16 run scoreboard players set #left rdm 4
execute if score #pt rdm matches 21 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 21 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/tri/met/2
execute if score #pt rdm matches 22 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..17 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 21.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..17 run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 18..19 run function rlk:boss/raiden/core/rim/lunge
execute if score #pt rdm matches 22.. run function rlk:boss/raiden/core/rim/last
execute if score #pt rdm matches 16 as @e[type=minecraft:text_display,tag=rlk_rd_t16] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/tri/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/tri/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/tri/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/tri/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/tri/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/tri/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/tri/k/23
