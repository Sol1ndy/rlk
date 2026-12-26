# p2_burst 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 28 run function rlk:boss/raiden/drum/click
execute if score #ot rdm matches 37 at @s rotated as @s rotated ~ 0 positioned ^-3.75 ^0 ^3.38 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 37 at @s rotated as @s rotated ~ 0 positioned ^-3.75 ^0.28 ^3.38 run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 39 at @s rotated as @s rotated ~ 0 positioned ^-2.54 ^0 ^3.39 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 39 at @s rotated as @s rotated ~ 0 positioned ^-2.54 ^0.3 ^3.39 run function rlk:boss/raiden/fx/snd/pull
