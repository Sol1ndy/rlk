# p3_last 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^0.05 ^2.53 ^-1.1 run function rlk:boss/raiden/fx/p3/stick
execute if score #ot rdm matches 10 at @s rotated as @s rotated ~ 0 positioned ^0.05 ^2.53 ^-1.1 run function rlk:boss/raiden/fx/snd/p3/stick
execute if score #ot rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^0 ^2.5 ^-1.03 run function rlk:boss/raiden/fx/p3/split
execute if score #ot rdm matches 14 at @s rotated as @s rotated ~ 0 positioned ^0 ^2.5 ^-1.03 run function rlk:boss/raiden/fx/snd/p3/split
execute if score #ot rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^1.36 ^0 ^-0.77 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/stuck
execute if score #ot rdm matches 19 at @s rotated as @s rotated ~ 0 positioned ^1.36 ^-0.32 ^-0.77 run function rlk:boss/raiden/fx/snd/stuck
execute if score #ot rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^0.2 ^0 ^-0.8 positioned ~ 201 ~ run function rlk:boss/raiden/fx/out/splash {r:12}
execute if score #ot rdm matches 20 at @s rotated as @s rotated ~ 0 positioned ^0.2 ^0 ^-0.8 run function rlk:boss/raiden/fx/snd/out/crash
execute if score #ot rdm matches 21 at @s rotated as @s rotated ~ 0 positioned ^-1.9 ^0 ^-1.5 positioned ~ 201 ~ run function rlk:boss/raiden/fx/out/splash {r:14}
execute if score #ot rdm matches 24 run function rlk:boss/raiden/fade/empty
