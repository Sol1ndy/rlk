# 패턴 8 바닥을 달리는 번개: 16 ~ 23틱
execute if score #pt rdm matches 19 run scoreboard players set #to rdm 0
execute if score #pt rdm matches 19 run scoreboard players set #left rdm 5
execute if score #pt rdm matches 17.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 19.. run function rlk:boss/raiden/p/wave/keep
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/wave/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/wave/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/wave/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/wave/k/19
execute if score #pt rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-0.14 ^0 ^0.36 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 23 at @s rotated as @s rotated ~ 0 positioned ^0.44 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
