# 패턴 3 연속 찌르기: 48 ~ 55틱
execute if score #pt rdm matches 48 run function rlk:boss/raiden/rig/volt/off
execute if score #pt rdm matches 51 at @s rotated as @s rotated ~ 0 positioned ^0.16 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute at @s if score #pt rdm matches 54 run function rlk:boss/raiden/p/stab/k/54
