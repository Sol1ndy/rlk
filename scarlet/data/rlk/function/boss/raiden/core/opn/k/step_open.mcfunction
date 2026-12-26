# step_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 9 at @s rotated as @s rotated ~ 0 positioned ^-0.31 ^0 ^-0.46 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:6}
execute if score #ot rdm matches 17 at @s rotated as @s rotated ~ 0 positioned ^0.25 ^0 ^-0.63 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 25 at @s rotated as @s rotated ~ 0 positioned ^-2.71 ^0 ^-0.49 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 25 at @s rotated as @s rotated ~ 0 positioned ^-2.71 ^0.07 ^-0.49 run function rlk:boss/raiden/fx/snd/lay
execute if score #ot rdm matches 31 at @s rotated as @s rotated ~ 0 positioned ^-2.56 ^0 ^-0.55 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 31 at @s rotated as @s rotated ~ 0 positioned ^-2.56 ^0.31 ^-0.55 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 34 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
