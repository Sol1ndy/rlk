# flash_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-2.03 ^2.04 ^1.29 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 4 at @s rotated as @s rotated ~ 0 positioned ^0.1 ^0 ^0.18 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 8 at @s rotated as @s rotated ~ 0 positioned ^-0.63 ^0 ^-0.24 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^-4.06 ^0 ^-1.04 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^-4.06 ^0.08 ^-1.04 run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-4.06 ^0 ^-1.11 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-4.06 ^0.1 ^-1.11 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 30 at @s rotated as @s rotated ~ 0 positioned ^-0.33 ^0.98 ^0.34 run function rlk:boss/raiden/fx/snd/catch
execute if score #ot rdm matches 31 at @s rotated as @s rotated ~ 0 positioned ^-0.2 ^0 ^-0.28 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 35 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
