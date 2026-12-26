# pass_open 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 1 run scoreboard players set #v rdm 25
execute if score #ot rdm matches 2 run scoreboard players set #v rdm 20
execute if score #ot rdm matches 3 run scoreboard players set #v rdm 16
execute if score #ot rdm matches 4 run scoreboard players set #v rdm 13
execute if score #ot rdm matches 5 run scoreboard players set #v rdm 10
execute if score #ot rdm matches 6 run scoreboard players set #v rdm 6
execute if score #ot rdm matches 1..6 run function rlk:boss/raiden/core/go/from
execute if score #ot rdm matches 1 at @s run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 1 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^0.12 ^0 ^-0.02 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 2 at @s rotated as @s rotated ~ 0 positioned ^-0.58 ^2.73 ^1.29 run function rlk:boss/raiden/fx/p/burst {r:9}
execute if score #ot rdm matches 3 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #ot rdm matches 4 at @s run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 5 at @s rotated as @s rotated ~ 0 positioned ^0 ^0 ^0 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/scrape
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^-0.72 ^0 ^-0.54 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^-1.11 ^0 ^0.12 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stamp
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^-1.11 ^0 ^0.12 run function rlk:boss/raiden/fx/snd/stamp
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^-0.39 ^0 ^0.2 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^-0.99 ^0.88 ^0.09 run function rlk:boss/raiden/fx/snd/catch
execute if score #ot rdm matches 42 at @s rotated as @s rotated ~ 0 positioned ^-0.2 ^0 ^-0.29 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
execute if score #ot rdm matches 42 at @s rotated as @s rotated ~ 0 positioned ^-0.45 ^0.84 ^0.27 run function rlk:boss/raiden/fx/snd/catch
execute if score #ot rdm matches 45 at @s rotated as @s rotated ~ 0 positioned ^0.17 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
