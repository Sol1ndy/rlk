# last: the timeline at #sq 96 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.1 ^0 ^2 run function rlk:mboss/mv/glide {t:1}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.8000f,1.2773f,-1.3915f],left_rotation:[0.66182f,-0.30432f,-0.45551f,-0.51175f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.8000f,1.2773f,-1.3915f],left_rotation:[-0.66182f,0.30432f,0.45551f,0.51175f]}}
