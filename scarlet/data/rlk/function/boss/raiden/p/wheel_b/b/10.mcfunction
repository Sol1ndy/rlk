# 패턴 42 물레 (다섯 번): 80 ~ 87틱
execute if score #pt rdm matches 81 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 81 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/wheel_b/met/4
execute if score #pt rdm matches 85 run scoreboard players set #left rdm 8
execute if score #pt rdm matches 81.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 85.. run function rlk:boss/raiden/core/go/last
execute at @s if score #pt rdm matches 80 run function rlk:boss/raiden/p/wheel_b/k/80
execute at @s if score #pt rdm matches 81 run function rlk:boss/raiden/p/wheel_b/k/81
execute at @s if score #pt rdm matches 82 run function rlk:boss/raiden/p/wheel_b/k/82
execute at @s if score #pt rdm matches 83 run function rlk:boss/raiden/p/wheel_b/k/83
execute at @s if score #pt rdm matches 84 run function rlk:boss/raiden/p/wheel_b/k/84
execute if score #pt rdm matches 85 at @s rotated as @s rotated ~ 0 positioned ^-0.28 ^0 ^1.14 positioned ~ 201 ~ rotated ~168 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 87 run function rlk:boss/raiden/p/wheel_b/k/87
