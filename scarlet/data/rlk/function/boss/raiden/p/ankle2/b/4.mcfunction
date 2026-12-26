# 패턴 62 발목 쓸기 (두 번): 32 ~ 39틱
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/ankle2/k/32
execute if score #pt rdm matches 39 at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
