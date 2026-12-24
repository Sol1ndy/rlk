# last: the timeline at #sq 112 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1 ^1.9 ^0.6 run function rlk:boss/scarlet/fx/p/petals_drift
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.3023f,1.1125f,-0.3113f],left_rotation:[0.64910f,-0.33307f,-0.48253f,-0.48468f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-2.3023f,1.1125f,-0.3113f],left_rotation:[-0.64910f,0.33307f,0.48253f,0.48468f]}}
