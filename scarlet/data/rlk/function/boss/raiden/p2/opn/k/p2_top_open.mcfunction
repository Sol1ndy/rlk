# p2_top_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-1.71 ^4.69 ^3.42 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^-7.09 ^0 ^1.48 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^-7.09 ^-0.05 ^1.48 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 43 at @s rotated as @s rotated ~ 0 positioned ^-1.03 ^0 ^3.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 43 at @s rotated as @s rotated ~ 0 positioned ^-1.03 ^0.26 ^3.28 run function rlk:boss/raiden/fx/snd/pull
