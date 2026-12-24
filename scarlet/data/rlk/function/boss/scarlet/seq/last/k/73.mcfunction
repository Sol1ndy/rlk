# last: the timeline at #sq 73 (@s = the body).
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~90 0
execute positioned ~ ~0 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_blue
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.41 ^0.99 ^2.35 run playsound minecraft:block.beacon.activate hostile @a[tag=player] ~ ~ ~ 0.6 1.8 0.2
