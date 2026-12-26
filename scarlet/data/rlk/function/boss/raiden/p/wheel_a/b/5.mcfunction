# 패턴 4 물레: 40 ~ 47틱
execute if score #pt rdm matches 43 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 43.. run function rlk:boss/raiden/core/go/in
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/wheel_a/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/wheel_a/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/wheel_a/k/42
execute if score #pt rdm matches 44 at @s rotated as @s rotated ~ 0 positioned ^-0.36 ^0 ^0.54 positioned ~ 201 ~ rotated ~168 ~ run function rlk:boss/raiden/fx/p/scrape
