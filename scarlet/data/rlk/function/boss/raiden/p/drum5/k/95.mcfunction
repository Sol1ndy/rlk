# 패턴 15 북 5: 95틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.08 ^3.88 ^-0.95 run function rlk:boss/raiden/fx/snd/p2/don {p:5}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.08 ^3.88 ^-0.95 run function rlk:boss/raiden/fx/p2/beat
scoreboard players set #mbQkN mb 35
execute if score #qk opt matches 16.. run scoreboard players set #mbQkN mb -55
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
