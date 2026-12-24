# A8 pattern tick 208.
function rlk:mboss/mv/turn {max:10}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b203] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4805f,0.6817f,-0.2265f],left_rotation:[0.0925f,-0.8936f,-0.2164f,-0.3822f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_194]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_204] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8r5r202] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p1"}}
