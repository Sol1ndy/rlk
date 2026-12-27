# p3_rift_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 1 run function rlk:boss/raiden/p3/pull/mark
execute if score #ot rdm matches 4 run function rlk:boss/raiden/p3/pull/out
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0.3 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/thud {r:12}
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0.3 run function rlk:boss/raiden/fx/snd/thud
