# 패턴 8 바닥을 달리는 번개: 8 ~ 15틱
execute if score #pt rdm matches 10 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 10 run scoreboard players set #left rdm 6
execute if score #pt rdm matches ..13 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 10.. run function rlk:boss/raiden/p/wave/in
execute if score #pt rdm matches 8 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 9 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-2.7 ^0 ^-1.13 positioned ~ 201 ~ rotated ~23 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/wave/k/13
execute at @s if score #pt rdm matches 14 run function rlk:boss/raiden/p/wave/k/14
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/wave/k/15
