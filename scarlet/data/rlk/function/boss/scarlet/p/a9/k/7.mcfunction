# A9 pattern tick 7
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.2414f,0.9036f,0.272f],left_rotation:[-0.6409f,-0.6686f,0.2988f,0.2302f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_6] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_6] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_7,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2782f,0.9057f,0.1995f],left_rotation:[0.003f,-0.9901f,0.0577f,0.1283f],scale:[0.5608f,0.34f,1.552f],right_rotation:[0f,0.0143f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_7,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2477f,0.9057f,0.2653f],left_rotation:[0.0143f,-0.9554f,0.0525f,0.2902f],scale:[0.5738f,0.34f,1.5879f],right_rotation:[0f,0.0144f,0f,0.9999f]}}
