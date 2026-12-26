# walk_b: 발이 닿는 틱마다 이는 물결(@s = 몸)
execute if score @s rdRigT matches 6 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^-0.45 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s rdRigT matches 13 at @s rotated as @s rotated ~ 0 positioned ^0.12 ^0 ^-0.3 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
