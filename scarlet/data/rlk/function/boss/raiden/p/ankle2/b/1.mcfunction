# 패턴 62 발목 베기 (두 번): 8 ~ 15틱
execute if score #pt rdm matches 12 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 12.. run function rlk:boss/raiden/core/go/last
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/ankle2/k/8
execute if score #pt rdm matches 11 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^3.03 ^0 ^1.44 positioned ~ 201 ~ rotated ~-141 ~ run function rlk:boss/raiden/fx/p/scrape
