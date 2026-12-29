# 패턴 15 북 5: 62틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^4.03 ^0.88 run function rlk:boss/raiden/fx/snd/p2/clack
execute at @s rotated as @s rotated ~ 0 positioned ^-0.16 ^4.03 ^0.88 run function rlk:boss/raiden/fx/p/burst {r:7}
scoreboard players set #mbQkN mb 35
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -92
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
