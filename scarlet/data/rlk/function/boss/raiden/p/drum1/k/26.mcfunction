# 패턴 11 북 1: 26틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.09 ^4.37 ^-0.94 run function rlk:boss/raiden/fx/snd/p2/don {p:1}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.09 ^4.37 ^-0.94 run function rlk:boss/raiden/fx/p2/beat
scoreboard players set #mbQkN mb 35
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
