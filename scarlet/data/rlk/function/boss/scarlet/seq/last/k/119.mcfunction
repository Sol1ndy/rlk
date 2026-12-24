# last: the timeline at #sq 119 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.31 ^1.03 ^3.44 run playsound minecraft:item.trident.throw hostile @a[tag=player] ~ ~ ~ 0.4 1.1 0.13
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8907f,0.9798f,-0.2939f],left_rotation:[-0.05185f,-0.10683f,0.27805f,0.95320f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8907f,0.9798f,-0.2939f],left_rotation:[0.05185f,0.10683f,-0.27805f,-0.95320f]}}
