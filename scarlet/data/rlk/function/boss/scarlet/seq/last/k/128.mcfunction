# last: the timeline at #sq 128 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0.99 ^3.75 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_draw
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.16 ^1.37 ^4.26 run playsound minecraft:item.trident.return hostile @a[tag=player] ~ ~ ~ 0.8 1.4 0.27
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.16 ^1.37 ^4.26 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.8 1.2 0.27
