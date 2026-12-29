# 패턴 14 북 4: 75틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.05 ^4.13 ^0.89 run function rlk:boss/raiden/fx/snd/p2/clack
execute at @s rotated as @s rotated ~ 0 positioned ^-0.05 ^4.13 ^0.89 run function rlk:boss/raiden/fx/p/burst {r:7}
scoreboard players set #mbQkN mb 35
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -55
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
