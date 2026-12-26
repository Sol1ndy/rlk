# 패턴 2 두 번, 쉼, 두 번: 48 ~ 52틱
execute if score #pt rdm matches 50 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 52 run function rlk:boss/raiden/core/pat/end
