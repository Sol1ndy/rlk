# run: 발이 닿는 틱마다 이는 물결(@s = 몸)
execute if score @s rdRigT matches 4 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.39 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:8}
execute if score @s rdRigT matches 4 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.39 run function rlk:boss/raiden/fx/snd/foot
execute if score @s rdRigT matches 14 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.39 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:8}
execute if score @s rdRigT matches 14 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.39 run function rlk:boss/raiden/fx/snd/foot
execute if score @s rdRigT matches 9 at @s rotated as @s rotated ~ 0 positioned ^0.1 ^0 ^0.42 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute if score @s rdRigT matches 9 at @s rotated as @s rotated ~ 0 positioned ^0.1 ^0 ^0.42 run function rlk:boss/raiden/fx/snd/foot
