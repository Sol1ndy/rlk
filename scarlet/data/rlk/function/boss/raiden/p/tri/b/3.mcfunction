# 패턴 1 빠르게 세 번 베기: 24 ~ 31틱
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 24 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/tri/met/2
execute if score #pt rdm matches 25 run scoreboard players set #left rdm 10
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 25.. run function rlk:boss/raiden/core/rim/last
execute at @s if score #pt rdm matches 24 run function rlk:boss/raiden/p/tri/k/24
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/tri/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/tri/k/26
execute if score #pt rdm matches 27 as @e[type=minecraft:text_display,tag=rlk_rd_t27] run data modify entity @s {} merge from entity @s data.a
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/tri/k/28
