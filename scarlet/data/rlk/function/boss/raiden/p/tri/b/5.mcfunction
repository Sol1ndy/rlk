# 패턴 1 빠르게 세 번 베기: 40 ~ 42틱
execute if score #pt rdm matches 40 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 42 run function rlk:boss/raiden/core/pat/end
