# p3_seal_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-3.7 ^0 ^-1.03 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-3.7 ^-0.02 ^-1.03 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0.3 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:8}
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0.3 run function rlk:boss/raiden/fx/snd/thud
execute if score #ot rdm matches 34 run function rlk:boss/raiden/p3/opn/wait
execute if score #ot rdm matches 64 at @s rotated as @s rotated ~ 0 positioned ^-2.25 ^0 ^-3.43 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 64 at @s rotated as @s rotated ~ 0 positioned ^-2.25 ^0.17 ^-3.43 run function rlk:boss/raiden/fx/snd/pull
