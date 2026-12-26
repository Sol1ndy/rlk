# 패턴 42 물레 (다섯 번): 64 ~ 71틱
execute if score #pt rdm matches 67 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 67 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/wheel_b/met/3
execute if score #pt rdm matches 71 run scoreboard players set #left rdm 8
execute if score #pt rdm matches 67.. run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 64 run function rlk:boss/raiden/core/go/lunge
execute if score #pt rdm matches 71 run function rlk:boss/raiden/core/go/last
execute at @s if score #pt rdm matches 64 run function rlk:boss/raiden/p/wheel_b/k/64
execute at @s if score #pt rdm matches 65 run function rlk:boss/raiden/p/wheel_b/k/65
execute at @s if score #pt rdm matches 66 run function rlk:boss/raiden/p/wheel_b/k/66
execute at @s if score #pt rdm matches 67 run function rlk:boss/raiden/p/wheel_b/k/67
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/wheel_b/k/68
execute at @s if score #pt rdm matches 69 run function rlk:boss/raiden/p/wheel_b/k/69
execute at @s if score #pt rdm matches 70 run function rlk:boss/raiden/p/wheel_b/k/70
execute if score #pt rdm matches 71 at @s rotated as @s rotated ~ 0 positioned ^-0.28 ^0 ^1.22 positioned ~ 201 ~ rotated ~167 ~ run function rlk:boss/raiden/fx/p/scrape
