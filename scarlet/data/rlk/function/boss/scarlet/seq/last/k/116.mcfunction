# last: the timeline at #sq 116 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.33 ^1.03 ^3.47 run playsound minecraft:item.trident.throw hostile @a[tag=player] ~ ~ ~ 0.8 0.8 0.27
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.4207f,2.1480f,-0.2986f],left_rotation:[0.10471f,0.02185f,-0.99423f,-0.00792f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.4207f,2.1480f,-0.2986f],left_rotation:[-0.10471f,-0.02185f,0.99423f,0.00792f]}}
