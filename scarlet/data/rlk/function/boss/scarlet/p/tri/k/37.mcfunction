# TRI pattern tick 37
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:50,a:80,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/tri
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2505f,1.1348f,0.7581f],left_rotation:[-0.0237f,-0.0068f,0.4844f,0.8745f],scale:[0.44f,0.44f,3.2133f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_35] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_36,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_36,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1139f,1.1561f,0.6087f],left_rotation:[-0.1041f,-0.4554f,-0.2645f,0.8437f],scale:[0.5618f,0.5f,3.0217f],right_rotation:[0f,-0.0473f,0f,0.9989f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1746f,1.1352f,0.5605f],left_rotation:[-0.0888f,-0.3835f,-0.256f,0.8829f],scale:[0.6175f,0.5f,3.2991f],right_rotation:[0f,-0.0278f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2179f,1.1232f,0.5129f],left_rotation:[-0.0734f,-0.3098f,-0.2453f,0.9157f],scale:[0.6482f,0.5f,3.4513f],right_rotation:[0f,-0.0039f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2444f,1.1185f,0.4726f],left_rotation:[-0.0569f,-0.2302f,-0.2329f,0.9431f],scale:[0.6577f,0.5f,3.5017f],right_rotation:[0f,0.003f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2572f,1.1188f,0.4454f],left_rotation:[-0.0398f,-0.1471f,-0.219f,0.9638f],scale:[0.6606f,0.5f,3.5173f],right_rotation:[0f,0.0015f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2608f,1.1214f,0.4355f],left_rotation:[-0.0226f,-0.0627f,-0.2034f,0.9768f],scale:[0.6616f,0.5f,3.5231f],right_rotation:[0f,-0.0001f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/pink
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
