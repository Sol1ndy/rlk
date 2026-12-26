# 패턴 7 끌고 달려오기: 32 ~ 39틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/run
execute if score #pt rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^-1.14 ^0 ^-2.22 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 34 at @s rotated as @s rotated ~ 0 positioned ^-1.12 ^0 ^-2.21 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/drag/k/36
execute if score #pt rdm matches 38 at @s rotated as @s rotated ~ 0 positioned ^-0.89 ^0 ^-2.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
