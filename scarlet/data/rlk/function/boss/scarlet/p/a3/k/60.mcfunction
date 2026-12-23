# A3 pattern tick 60
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.9709f,0.9264f,-0.0192f],left_rotation:[-0.661f,-0.2953f,-0.4696f,-0.5054f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_55] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p6"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_56,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_57] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_57] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_58] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_58] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_59] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_59] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_60,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4523f,1.0997f,0.2111f],left_rotation:[0.1776f,0.5789f,-0.1266f,0.7857f],scale:[0.2536f,0.34f,2.1f],right_rotation:[0f,0.0028f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_60,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4677f,1.117f,0.1534f],left_rotation:[0.1958f,0.611f,-0.1055f,0.7597f],scale:[0.2548f,0.34f,2.1f],right_rotation:[0f,0.0004f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_60,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4857f,1.1298f,0.0963f],left_rotation:[0.2127f,0.6418f,-0.0834f,0.7321f],scale:[0.2548f,0.34f,2.1f],right_rotation:[0f,-0.002f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_60,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5064f,1.1382f,0.0391f],left_rotation:[0.2281f,0.671f,-0.0602f,0.7029f],scale:[0.2536f,0.34f,2.1001f],right_rotation:[0f,-0.0043f,0f,1f]}}
