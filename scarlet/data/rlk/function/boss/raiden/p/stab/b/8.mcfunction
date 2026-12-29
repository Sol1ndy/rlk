# 패턴 3 연속 찌르기: 64 ~ 70틱
execute if score #pt rdm matches 65 at @s rotated as @s rotated ~ 0 positioned ^0.16 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 68 run function rlk:boss/raiden/p/stab/k/68
execute if score #pt rdm matches 70 run function rlk:boss/raiden/core/pat/end
