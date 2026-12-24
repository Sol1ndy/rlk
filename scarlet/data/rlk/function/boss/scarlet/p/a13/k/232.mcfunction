# A13 pattern tick 232.
function rlk:mboss/mv/turn {max:10}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b225] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4622f,0.6874f,-0.2648f],left_rotation:[0.1058f,-0.8882f,-0.2569f,-0.366f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_218]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_226]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13r5r224] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p2"}}
