# 패턴 7 끌고 달려오기: 40 ~ 47틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/run
execute if score #pt rdm matches 40 at @s rotated as @s rotated ~ 0 positioned ^-1 ^0 ^-2.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 42 at @s rotated as @s rotated ~ 0 positioned ^-1.14 ^0 ^-2.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 43 at @s rotated as @s rotated ~ 0 positioned ^-1.18 ^0.08 ^-2.25 run function rlk:boss/raiden/fx/snd/scrape
execute if score #pt rdm matches 44 at @s rotated as @s rotated ~ 0 positioned ^-1.17 ^0 ^-2.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 46 at @s rotated as @s rotated ~ 0 positioned ^-1.14 ^0 ^-2.22 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
