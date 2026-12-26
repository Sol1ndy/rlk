# turn_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-0.82 ^3.32 ^0.94 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 6 at @s rotated as @s rotated ~ 0 positioned ^-0.4 ^0 ^-0.53 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^0.07 ^0 ^-0.02 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-3.04 ^0 ^-2.21 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-3.04 ^0.05 ^-2.21 run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 24 at @s rotated as @s rotated ~ 0 positioned ^-2.96 ^0 ^-2.15 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 24 at @s rotated as @s rotated ~ 0 positioned ^-2.96 ^0.12 ^-2.15 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 28 at @s rotated as @s rotated ~ 0 positioned ^-0.29 ^0.9 ^0.1 run function rlk:boss/raiden/fx/snd/catch
execute if score #ot rdm matches 31 at @s rotated as @s rotated ~ 0 positioned ^0.15 ^0 ^0.26 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 35 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
