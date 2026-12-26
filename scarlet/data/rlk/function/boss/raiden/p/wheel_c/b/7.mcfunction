# 패턴 43 물레 (셋째 뒤에 쉼): 56 ~ 63틱
execute if score #pt rdm matches 57 run scoreboard players set #left rdm 8
execute if score #pt rdm matches ..59 run function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 57..59 run function rlk:boss/raiden/core/go/last
execute if score #pt rdm matches 60.. run function rlk:boss/raiden/core/go/lunge
execute at @s if score #pt rdm matches 56 run function rlk:boss/raiden/p/wheel_c/k/56
execute if score #pt rdm matches 57 at @s rotated as @s rotated ~ 0 positioned ^-0.28 ^0 ^1.04 positioned ~ 201 ~ rotated ~168 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 59 run function rlk:boss/raiden/p/wheel_c/k/59
execute at @s if score #pt rdm matches 60 run function rlk:boss/raiden/p/wheel_c/k/60
execute at @s if score #pt rdm matches 61 run function rlk:boss/raiden/p/wheel_c/k/61
execute at @s if score #pt rdm matches 62 run function rlk:boss/raiden/p/wheel_c/k/62
execute at @s if score #pt rdm matches 63 run function rlk:boss/raiden/p/wheel_c/k/63
