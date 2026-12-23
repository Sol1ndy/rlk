# A3S pattern tick 32
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5437f,0.8736f,0.679f],left_rotation:[-0.5733f,0.2651f,0.4836f,-0.606f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_27] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_27] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_28] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_29] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_30] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_31] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3s_32,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.0142f,1.1594f,0.5518f],left_rotation:[0.2312f,-0.5539f,0.0723f,0.7966f],scale:[0.4164f,0.34f,2.2152f],right_rotation:[0f,0.0083f,0f,1f]}}
