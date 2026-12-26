# 패턴 7 끌고 달려오기: 48 ~ 55틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/run
execute if score #pt rdm matches 48 at @s rotated as @s rotated ~ 0 positioned ^-1.12 ^0 ^-2.21 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute at @s if score #pt rdm matches 50 run function rlk:boss/raiden/p/drag/k/50
execute if score #pt rdm matches 52 at @s rotated as @s rotated ~ 0 positioned ^-0.89 ^0 ^-2.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 54 at @s rotated as @s rotated ~ 0 positioned ^-1 ^0 ^-2.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
