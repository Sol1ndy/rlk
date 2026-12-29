# 패턴 15 북 5: 37틱
execute at @s rotated as @s rotated ~ 0 positioned ^-0.09 ^3.97 ^-0.96 run function rlk:boss/raiden/fx/snd/p2/don {p:5}
execute at @s rotated as @s rotated ~ 0 positioned ^-0.09 ^3.97 ^-0.96 run function rlk:boss/raiden/fx/p2/beat
scoreboard players set #mbQkN mb 35
scoreboard players operation #mbQkN mb += #qk opt
execute if score #mbQk mb matches 1 run scoreboard players operation #mbQkN mb += #qk opt
