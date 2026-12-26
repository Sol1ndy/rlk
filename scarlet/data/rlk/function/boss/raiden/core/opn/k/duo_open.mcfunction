# duo_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^1.42 ^2.22 ^-1.05 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 6 at @s rotated as @s rotated ~ 0 positioned ^0.39 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-0.12 ^0 ^0.12 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^3.66 ^0 ^-0.67 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^3.66 ^0.08 ^-0.67 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 25 at @s rotated as @s rotated ~ 0 positioned ^3.68 ^0 ^-0.38 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 25 at @s rotated as @s rotated ~ 0 positioned ^3.68 ^0.15 ^-0.38 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 31 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.3 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 35 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
