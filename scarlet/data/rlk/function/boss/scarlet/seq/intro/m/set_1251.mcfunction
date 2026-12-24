# The set at tick 1251 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
summon minecraft:text_display 882.609 202.103 20.063 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1261","rlk_hr_in_190"],Rotation:[-5.34f,59.91f],teleport_duration:2,background:0,text_opacity:-2b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue20f",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0.81915f,0.57358f],scale:[0.16f,0.16f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,-0.06976f,0.99756f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_189,limit=1] run tp @s 883.435 202.482 20.618 -6.47 59.34
