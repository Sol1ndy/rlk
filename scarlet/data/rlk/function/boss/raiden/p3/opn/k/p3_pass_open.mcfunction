# p3_pass_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-1.32 ^3.71 ^2.78 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^-4.98 ^0 ^-0.41 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^-4.98 ^0.08 ^-0.41 run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-4.99 ^0 ^-0.4 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-4.99 ^0.1 ^-0.4 run function rlk:boss/raiden/fx/snd/pull
