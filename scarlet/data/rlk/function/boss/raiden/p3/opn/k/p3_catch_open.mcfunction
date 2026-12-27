# p3_catch_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 33 at @s rotated as @s rotated ~ 0 positioned ^-5.06 ^0 ^-0.61 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 33 at @s rotated as @s rotated ~ 0 positioned ^-5.06 ^1.02 ^-0.61 run function rlk:boss/raiden/fx/snd/pull
