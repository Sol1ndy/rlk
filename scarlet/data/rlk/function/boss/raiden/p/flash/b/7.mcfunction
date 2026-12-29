# 패턴 4 파고들어 세 번, 옆에서 한 번: 56 ~ 63틱
execute if score #pt rdm matches 56 run function rlk:boss/raiden/rig/volt/off
execute if score #pt rdm matches 62 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #pt rdm matches 63 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
