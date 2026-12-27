# p3_empty_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 6 at @s rotated as @s rotated ~ 0 positioned ^-4.26 ^0 ^3.22 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 6 at @s rotated as @s rotated ~ 0 positioned ^-4.26 ^-0.1 ^3.22 run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^-4.46 ^0 ^2.82 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 32 at @s rotated as @s rotated ~ 0 positioned ^-4.46 ^0.05 ^2.82 run function rlk:boss/raiden/fx/snd/pull
