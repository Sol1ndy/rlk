# A3 pattern tick 45
execute at @s run function rlk:boss/scarlet/fx/snd/a3_h3
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3985f,1.6542f,0.3826f],left_rotation:[0f,-0.6088f,-0.7934f,0f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_41] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_41] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trf] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trq] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3341f,1.1369f,0.2272f],left_rotation:[-0.2929f,0.2763f,0.6281f,0.6658f],scale:[0.4364f,0.34f,2.0812f],right_rotation:[0f,0.0002f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3555f,1.1499f,0.2368f],left_rotation:[-0.3562f,0.336f,0.5982f,0.6343f],scale:[0.4347f,0.34f,2.0732f],right_rotation:[0f,-0.0047f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3768f,1.1964f,0.2594f],left_rotation:[-0.4162f,0.3924f,0.5626f,0.597f],scale:[0.4292f,0.34f,2.0477f],right_rotation:[0f,-0.0096f,0f,1f]}}
