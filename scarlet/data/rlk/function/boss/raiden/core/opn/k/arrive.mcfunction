# arrive 의 소리와 물(@s = 몸, #ot = 클립의 틱)
execute if score #ot rdm matches 4 at @s rotated as @s rotated ~ 0 positioned ^0.15 ^0 ^0.27 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute if score #ot rdm matches 4 at @s rotated as @s rotated ~ 0 positioned ^-0.32 ^0 ^-0.35 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:10}
execute if score #ot rdm matches 9 run function rlk:boss/raiden/rig/volt/off
execute if score #ot rdm matches 11 at @s rotated as @s rotated ~ 0 positioned ^-0.18 ^0 ^-0.29 positioned ~ 201 ~ run function rlk:boss/raiden/fx/p/foot {r:4}
