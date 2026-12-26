# 패턴 2 두 번, 쉼, 두 번: 40 ~ 47틱
execute if score #pt rdm matches 42 run function rlk:boss/raiden/rig/volt/off
execute if score #pt rdm matches 45 at @s rotated as @s rotated ~ 0 positioned ^-0.34 ^0 ^1 positioned ~ 201 ~ rotated ~-178 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #pt rdm matches 47 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.29 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
