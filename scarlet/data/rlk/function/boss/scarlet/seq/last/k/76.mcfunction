# last: the timeline at #sq 76 (@s = the body).
execute positioned ~ ~0.05 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:8}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.41 ^0.99 ^2.35 run playsound minecraft:entity.breeze.inhale hostile @a[tag=player] ~ ~ ~ 0.7 1.2 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.41 ^0.99 ^2.35 run playsound minecraft:entity.warden.heartbeat hostile @a[tag=player] ~ ~ ~ 0.9 1 0.3
