# p3_throw_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-3.02 ^1.72 ^2.5 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 9 at @s rotated as @s rotated ~ 0 positioned ^-5.83 ^0 ^-0.75 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 9 at @s rotated as @s rotated ~ 0 positioned ^-5.83 ^-0.06 ^-0.75 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 35 at @s rotated as @s rotated ~ 0 positioned ^-5.88 ^0 ^-0.77 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 35 at @s rotated as @s rotated ~ 0 positioned ^-5.88 ^0.57 ^-0.77 run function rlk:boss/raiden/fx/snd/pull
