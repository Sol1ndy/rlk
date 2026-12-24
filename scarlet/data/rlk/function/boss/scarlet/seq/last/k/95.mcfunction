# last: the timeline at #sq 95 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.12 ^0 ^1.98 run function rlk:mboss/mv/glide {t:1}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.0536f,1.2728f,-1.2320f],left_rotation:[0.60709f,-0.40825f,-0.48599f,-0.47810f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.0536f,1.2728f,-1.2320f],left_rotation:[-0.60709f,0.40825f,0.48599f,0.47810f]}}
