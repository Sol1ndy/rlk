# TRI pattern tick 40
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6872f,1.088f,0.1354f],left_rotation:[-0.0705f,-0.8059f,-0.0512f,-0.5855f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_35]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_36] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_38] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_39] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_40,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.34f,1.1122f,0.3136f],left_rotation:[0.4497f,0.5313f,0.2157f,0.6848f],scale:[0.4493f,0.34f,1.9424f],right_rotation:[0f,0.0032f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_40,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2976f,1.1119f,0.2868f],left_rotation:[0.3689f,0.6374f,0.2035f,0.6451f],scale:[0.4563f,0.34f,1.9793f],right_rotation:[0f,-0.0017f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_40,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3089f,1.1051f,0.2732f],left_rotation:[0.2842f,0.7322f,0.1845f,0.5908f],scale:[0.4556f,0.34f,1.9798f],right_rotation:[0f,-0.0068f,0f,1f]}}
