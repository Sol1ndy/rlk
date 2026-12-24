# A9 pattern tick 11
function rlk:view/post/fov {v:0.22}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3802f,0.7188f,-0.0154f],left_rotation:[-0.6131f,-0.6398f,0.3523f,0.301f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_7] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
