# 패턴 6 발목 베기: 8 ~ 15틱
execute if score #pt rdm matches 12 run scoreboard players set #left rdm 9
function rlk:mboss/mv/turn {max:13}
execute if score #pt rdm matches 12.. run function rlk:boss/raiden/core/go/last
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/ankle1/k/8
execute if score #pt rdm matches 11 run function rlk:boss/raiden/core/dist
execute if score #pt rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^-2.57 ^0 ^2.17 positioned ~ 201 ~ rotated ~122 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^-3.37 ^0 ^1.39 positioned ~ 201 ~ rotated ~148 ~ run function rlk:boss/raiden/fx/p/scrape
