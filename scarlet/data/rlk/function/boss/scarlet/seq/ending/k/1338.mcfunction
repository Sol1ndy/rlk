# ending: the timeline at #sq 1338 (@s = the body).
execute positioned ~ ~1.1 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/petals_wind
execute at @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] positioned ^0 ^1.5 ^2.5 run playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 0.4 0.6 0.13
