# The set at tick 1246 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1246]
summon minecraft:text_display 881.287 229.252 8.915 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_in","rlk_hr_in_g1264","rlk_hr_in_182"],Rotation:[-5.91f,59.62f],teleport_duration:0,background:0,text_opacity:26b,shadow:0b,see_through:0b,line_width:1000,view_range:3f,brightness:{sky:15,block:15},text:{text:"\ue212",font:"rlk:intro",color:"white",shadow_color:0},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[60f,40f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1246] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_181,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.5f,0f,0f],scale:[9.18f,5.4f,1f]}}
