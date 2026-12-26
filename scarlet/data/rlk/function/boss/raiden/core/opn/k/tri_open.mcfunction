# tri_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-0.46 ^3.28 ^1.59 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^-0.1 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 12 at @s rotated as @s rotated ~ 0 positioned ^-0.66 ^0 ^-0.02 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 13 at @s rotated as @s rotated ~ 0 positioned ^-3.9 ^0 ^-0.48 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 13 at @s rotated as @s rotated ~ 0 positioned ^-3.9 ^0.05 ^-0.48 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 25 at @s rotated as @s rotated ~ 0 positioned ^-3.69 ^0 ^-0.47 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 25 at @s rotated as @s rotated ~ 0 positioned ^-3.69 ^0.16 ^-0.47 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 29 at @s rotated as @s rotated ~ 0 positioned ^-0.29 ^0.82 ^0.06 run function rlk:boss/raiden/fx/snd/catch
execute if score #ot rdm matches 31 at @s rotated as @s rotated ~ 0 positioned ^-0.2 ^0 ^-0.31 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 35 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
