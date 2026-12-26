# 패턴 7 끌고 달려오기: 24 ~ 31틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/run
execute if score #pt rdm matches 24 at @s rotated as @s rotated ~ 0 positioned ^-0.89 ^0 ^-2.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 26 at @s rotated as @s rotated ~ 0 positioned ^-1 ^0 ^-2.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 28 at @s rotated as @s rotated ~ 0 positioned ^-1.14 ^0 ^-2.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 29 at @s rotated as @s rotated ~ 0 positioned ^-1.18 ^0.08 ^-2.25 run function rlk:boss/raiden/fx/snd/scrape
execute if score #pt rdm matches 30 at @s rotated as @s rotated ~ 0 positioned ^-1.17 ^0 ^-2.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
