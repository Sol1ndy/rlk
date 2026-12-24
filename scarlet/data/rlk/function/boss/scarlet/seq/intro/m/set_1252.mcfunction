# The set at tick 1252 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
summon minecraft:text_display 883.404 202.144 20.054 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1261","rlk_hr_in_191"],Rotation:[-5.91f,59.62f],teleport_duration:2,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue20f",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.17365f,0.98481f],scale:[0.16f,0.16f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_185,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,text_opacity:26b,transformation:{scale:[18f,12f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_186,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,text_opacity:26b,transformation:{translation:[0.7f,0f,0f],scale:[10.88f,6.4f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.90631f,0.42262f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_188,limit=1] run tp @s 881.197 202.299 20.573 -7.03 59.06
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.9703f,0.24192f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_190,limit=1] run tp @s 882.432 201.952 19.837 -7.03 59.06
