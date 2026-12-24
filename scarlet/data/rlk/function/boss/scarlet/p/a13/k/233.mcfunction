# A13 pattern tick 233.
function rlk:mboss/mv/turn {max:10}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b225] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4573f,0.6965f,-0.2841f],left_rotation:[0.1077f,-0.888f,-0.2663f,-0.359f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_219]
