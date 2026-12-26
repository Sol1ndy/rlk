# 패턴 7 끌고 달려오기: 16 ~ 23틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/run
execute if score #pt rdm matches 16 at @s rotated as @s rotated ~ 0 positioned ^-1.17 ^0 ^-2.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 18 at @s rotated as @s rotated ~ 0 positioned ^-1.14 ^0 ^-2.22 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^-1.12 ^0 ^-2.21 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/drag/k/22
