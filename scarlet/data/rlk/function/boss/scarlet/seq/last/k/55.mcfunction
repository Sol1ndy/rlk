# last: the timeline at #sq 55 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.2 ^0 ^5.1 run function rlk:mboss/mv/glide {t:1}
execute positioned ~ ~0.05 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:9}
