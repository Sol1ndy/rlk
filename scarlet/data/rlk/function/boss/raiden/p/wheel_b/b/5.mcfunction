# 패턴 42 물레 (다섯 번): 40 ~ 47틱
execute if score #pt rdm matches 43 run scoreboard players set #left rdm 8
execute if score #pt rdm matches ..45 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 43..45 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 46.. run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/wheel_b/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/wheel_b/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/wheel_b/k/42
execute if score #pt rdm matches 43 at @s rotated as @s rotated ~ 0 positioned ^-0.28 ^0 ^1.04 positioned ~ 201 ~ rotated ~167 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/wheel_b/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/wheel_b/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/wheel_b/k/47
