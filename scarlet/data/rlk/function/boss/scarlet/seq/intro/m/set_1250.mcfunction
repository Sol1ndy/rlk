# The set at tick 1250 (@s = the body).
summon minecraft:text_display 883.038 202.581 20.862 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1261","rlk_hr_in_184"],Rotation:[-4.78f,60.19f],teleport_duration:2,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue20f",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,-0.42262f,0.90631f],scale:[0.16f,0.16f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1250] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_177,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_178,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02585f,0.99967f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_179,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01189f,0.99993f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_183,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.77715f,0.62932f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_183,limit=1] run tp @s 881.473 202.385 20.668 -5.91 59.62
