# last: the timeline at #sq 110 (@s = the body).
execute positioned ~ ~0.05 ~ rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:7}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.37 ^1.03 ^3.52 run playsound minecraft:block.grass.step hostile @a[tag=player] ~ ~ ~ 0.6 0.6 0.2
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.9884f,1.1406f,-0.1137f],left_rotation:[0.67420f,-0.29611f,-0.49650f,-0.45963f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.9884f,1.1406f,-0.1137f],left_rotation:[-0.67420f,0.29611f,0.49650f,0.45963f]}}
