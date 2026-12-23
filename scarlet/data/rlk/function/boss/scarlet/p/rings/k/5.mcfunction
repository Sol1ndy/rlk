# RINGS pattern tick 5
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5266f,1.0286f,0.1106f],left_rotation:[-0.6186f,-0.5802f,0.3425f,0.4042f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
