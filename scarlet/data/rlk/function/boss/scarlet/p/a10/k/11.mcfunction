# A10 pattern tick 11
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4121f,1.822f,0.1868f],left_rotation:[-0.8035f,0.1345f,-0.1982f,0.5451f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_5]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a10r0r2] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p1"}}
