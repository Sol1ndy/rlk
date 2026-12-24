# TRI pattern tick 47
scoreboard players set #hzEl mb 0
scoreboard players set #hzKB mb 0
scoreboard players set #hzNoParry mb 0
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:mboss/hz/sector {r:50,a:80,tell:1,dmg:31}
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzI = #hzLast mb run function rlk:boss/scarlet/core/hz_tag/tri
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2243f,1.1523f,0.9734f],left_rotation:[-0.0279f,0.0144f,-0.4842f,0.8744f],scale:[0.44f,0.44f,3.0107f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_41]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_46,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_46,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1769f,1.1037f,0.3448f],left_rotation:[-0.1066f,0.4908f,0.2682f,0.8221f],scale:[0.5382f,0.5f,3.2078f],right_rotation:[0f,0.0352f,0f,0.9994f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1443f,1.0986f,0.3258f],left_rotation:[-0.0921f,0.4267f,0.2618f,0.8608f],scale:[0.574f,0.5f,3.4106f],right_rotation:[0f,0.0233f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1332f,1.1024f,0.3194f],left_rotation:[-0.078f,0.3604f,0.2535f,0.8943f],scale:[0.5925f,0.5f,3.5128f],right_rotation:[0f,0.0079f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1397f,1.112f,0.3322f],left_rotation:[-0.0634f,0.2902f,0.2438f,0.9232f],scale:[0.5952f,0.5f,3.5286f],right_rotation:[0f,0.0025f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1578f,1.1237f,0.3688f],left_rotation:[-0.0485f,0.2166f,0.2326f,0.9469f],scale:[0.5917f,0.5f,3.5081f],right_rotation:[0f,0.0045f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i5] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1802f,1.134f,0.4315f],left_rotation:[-0.0337f,0.1415f,0.2199f,0.9646f],scale:[0.586f,0.5f,3.4748f],right_rotation:[0f,0.0064f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_47,tag=rlk_hr_tr_i6] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1992f,1.1396f,0.5202f],left_rotation:[-0.0191f,0.0654f,0.2058f,0.9762f],scale:[0.5783f,0.5f,3.4296f],right_rotation:[0f,0.0083f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost_cut
