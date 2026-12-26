# block_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^1.6 ^0 ^2.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^1.6 ^0.01 ^2.2 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 8 at @s rotated as @s rotated ~ 0 positioned ^0.45 ^0 ^0.37 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 17 at @s rotated as @s rotated ~ 0 positioned ^-0.04 ^0 ^0.17 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 26 at @s rotated as @s rotated ~ 0 positioned ^1.59 ^0 ^2.29 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 26 at @s rotated as @s rotated ~ 0 positioned ^1.59 ^0.1 ^2.29 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 36 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
