# p3_ring 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 1 at @s rotated as @s rotated ~ 0 positioned ^3.73 ^0 ^0.51 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 1 at @s rotated as @s rotated ~ 0 positioned ^3.73 ^0.34 ^0.51 run function rlk:boss/raiden/fx/snd/pull
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^3.27 ^0 ^0.58 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:5}
execute if score #ot rdm matches 7 at @s rotated as @s rotated ~ 0 positioned ^3.27 ^-0.45 ^0.58 run function rlk:boss/raiden/fx/snd/scrape
execute if score #ot rdm matches 8 run function rlk:boss/raiden/clock/ring/0
execute if score #ot rdm matches 10 run function rlk:boss/raiden/clock/ring/1
execute if score #ot rdm matches 12 run function rlk:boss/raiden/clock/ring/2
execute if score #ot rdm matches 14 run function rlk:boss/raiden/clock/ring/3
execute if score #ot rdm matches 16 run function rlk:boss/raiden/clock/ring/4
execute if score #ot rdm matches 18 run function rlk:boss/raiden/clock/ring/5
execute if score #ot rdm matches 20 run function rlk:boss/raiden/clock/ring/6
execute if score #ot rdm matches 22 run function rlk:boss/raiden/clock/ring/7
execute if score #ot rdm matches 24 run function rlk:boss/raiden/clock/ring/8
execute if score #ot rdm matches 26 run function rlk:boss/raiden/clock/ring/9
execute if score #ot rdm matches 28 run function rlk:boss/raiden/clock/ring/10
execute if score #ot rdm matches 30 run function rlk:boss/raiden/clock/ring/11
