# 패턴 2 두 번, 쉼, 두 번: 56 ~ 63틱
execute if score #pt rdm matches 56 at @s rotated as @s rotated ~ 0 positioned ^-0.34 ^0 ^1 positioned ~ 201 ~ rotated ~-178 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 58 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.29 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 61 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 63 run function rlk:boss/raiden/core/pat/end
