# 자루로 받았다(@s = 몸): 그림과 소리뿐이고 피해는 그대로 들어간다
scoreboard players set #gd rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.35 ^0.6 run function rlk:boss/raiden/fx/snd/guard
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^1.35 ^0.6 run function rlk:boss/raiden/fx/p/sparks {n:6}
