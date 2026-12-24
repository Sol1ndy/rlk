# last: the timeline at #sq 79 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.12 ^0 ^2.54 run function rlk:mboss/mv/glide {t:1}
execute positioned ~ ~1.1 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/blue_streak {n:1}
