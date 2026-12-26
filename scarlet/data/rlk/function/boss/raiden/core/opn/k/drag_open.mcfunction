# drag_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^1.05 ^0 ^3.64 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^1.05 ^-0.17 ^3.64 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^0.5 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^1.04 ^-0.16 ^3.59 run function rlk:boss/raiden/fx/snd/creak
execute if score #ot rdm matches 22 at @s rotated as @s rotated ~ 0 positioned ^1.01 ^-0.13 ^3.5 run function rlk:boss/raiden/fx/snd/creak
execute if score #ot rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^1.06 ^0 ^3.38 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^1.06 ^0.37 ^3.38 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 37 at @s rotated as @s rotated ~ 0 positioned ^-0.17 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 41 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
