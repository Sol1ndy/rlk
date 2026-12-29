# 패턴 15 북 5: 50틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^4.03 ^0.88 run function rlk:boss/raiden/fx/snd/p2/clack
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^4.03 ^0.88 run function rlk:boss/raiden/fx/p/burst {r:7}
scoreboard players set #mbQkN mb 35
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
