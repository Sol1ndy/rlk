# 패턴 8 바닥을 달리는 번개: 24 ~ 31틱
execute if score #pt rdm matches 26 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 26 run scoreboard players set #left rdm 4
execute if score #pt rdm matches ..27 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 26..29 run function rlk:boss/raiden/p/wave/in
execute if score #pt rdm matches 24 run function rlk:boss/raiden/core/dist
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/wave/k/25
execute at @s if score #pt rdm matches 26 run function rlk:boss/raiden/p/wave/k/26
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/wave/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/wave/k/28
execute at @s if score #pt rdm matches 29 run function rlk:boss/raiden/p/wave/k/29
execute at @s if score #pt rdm matches 30 run function rlk:boss/raiden/p/wave/k/30
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/wave/k/31
