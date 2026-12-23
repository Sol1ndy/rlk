# RINGS pattern tick 6
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5276f,1.0051f,0.1019f],left_rotation:[-0.6214f,-0.5827f,0.3374f,0.4005f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
