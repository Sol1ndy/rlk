# 패턴 42 물레 (다섯 번): 24 ~ 31틱
execute if score #pt rdm matches 29 run scoreboard players set #left rdm 8
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 29.. run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 28 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 29 at @s rotated as @s rotated ~ 0 positioned ^-0.28 ^0 ^0.57 positioned ~ 201 ~ rotated ~163 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/wheel_b/k/31
