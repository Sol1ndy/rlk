# side_r 의 한 틱(@s = 몸): 걸음, 발이 닿는 틱마다 이는 물결
execute at @s rotated as @s rotated ~ 0 positioned ^-0.1 ^ ^ if function rlk:mboss/mv/ok run tp @s ~ ~ ~
execute if score @s rdRigT matches 17 at @s rotated as @s rotated ~ 0 positioned ^0.05 ^0 ^0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s rdRigT matches 6 at @s rotated as @s rotated ~ 0 positioned ^-0.44 ^0 ^-0.25 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s rdRigT matches 10 at @s rotated as @s rotated ~ 0 positioned ^0.05 ^0 ^0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score @s rdRigT matches 13 at @s rotated as @s rotated ~ 0 positioned ^-0.44 ^0 ^-0.25 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
