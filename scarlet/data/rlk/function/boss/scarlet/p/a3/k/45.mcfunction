# A3 pattern tick 45
execute at @s run function rlk:boss/scarlet/fx/snd/a3_h3
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3985f,1.6542f,0.3826f],left_rotation:[0f,-0.6088f,-0.7934f,0f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_41] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_42,tag=rlk_hr_trkqu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_44,tag=rlk_hr_trkft] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.6639f,0.9816f,0.2816f],left_rotation:[-0.3979f,0.1951f,0.6111f,0.6559f],scale:[0.4098f,0.5f,2.922f],right_rotation:[0f,0.0379f,0f,0.9993f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5917f,1.0302f,0.2708f],left_rotation:[-0.4279f,0.235f,0.5739f,0.6575f],scale:[0.3795f,0.5f,2.6844f],right_rotation:[0f,0.0398f,0f,0.9992f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5232f,1.0945f,0.2705f],left_rotation:[-0.4572f,0.2792f,0.5358f,0.6526f],scale:[0.346f,0.5f,2.4416f],right_rotation:[0f,0.0356f,0f,0.9994f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3_45,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4694f,1.1717f,0.2767f],left_rotation:[-0.4817f,0.3318f,0.5067f,0.6333f],scale:[0.3285f,0.5f,2.2286f],right_rotation:[0f,0.0264f,0f,0.9997f]}}
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:41,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:41,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
