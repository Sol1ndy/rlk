# 패턴 7 끌고 달려오기: 8 ~ 15틱
function rlk:mboss/mv/turn {max:13}
function rlk:boss/raiden/core/go/run
execute at @s if score #pt rdm matches 8 run function rlk:boss/raiden/p/drag/k/8
execute if score #pt rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^-0.89 ^0 ^-2.33 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^-1 ^0 ^-2.34 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^-1.14 ^0 ^-2.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 15 at @s rotated as @s rotated ~ 0 positioned ^-1.18 ^0.08 ^-2.25 run function rlk:boss/raiden/fx/snd/scrape
