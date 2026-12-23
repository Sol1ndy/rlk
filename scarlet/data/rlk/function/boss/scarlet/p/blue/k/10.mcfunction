# BLUE pattern tick 10
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6726f,1.3032f,-0.5669f],left_rotation:[-0.2214f,0.0831f,-0.6715f,0.7022f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_9] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_9] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_10,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.8061f,1.4635f,-0.3154f],left_rotation:[-0.0648f,0.4515f,0.3889f,0.8005f],scale:[0.4681f,0.34f,1.4738f],right_rotation:[0f,-0.0545f,0f,0.9985f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_10,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.687f,1.3357f,-0.5039f],left_rotation:[-0.0423f,0.321f,0.357f,0.8762f],scale:[0.5051f,0.34f,1.5908f],right_rotation:[0f,-0.0525f,0f,0.9986f]}}
