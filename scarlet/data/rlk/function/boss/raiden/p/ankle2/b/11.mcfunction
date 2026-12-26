# 패턴 62 발목 베기 (두 번): 88 ~ 92틱
execute if score #pt rdm matches 91 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 92 run function rlk:boss/raiden/core/pat/end
