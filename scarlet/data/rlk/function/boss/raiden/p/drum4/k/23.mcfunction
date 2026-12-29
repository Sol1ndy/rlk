# 패턴 14 북 4: 23틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.08 ^4.06 ^-0.98 run function rlk:boss/raiden/fx/snd/p2/don {p:4}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.08 ^4.06 ^-0.98 run function rlk:boss/raiden/fx/p2/beat
scoreboard players set #mbQkN mb 35
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -92
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
