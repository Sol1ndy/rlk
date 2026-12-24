# A13 pattern tick 70.
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~-60 0 positioned ^ ^ ^3.6 positioned ~ 201 ~ run function rlk:boss/scarlet/g/bolt
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.04f,2.4561f,-0.1902f],left_rotation:[-0.5129f,-0.4867f,0.5129f,0.4867f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_65,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_65,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_66,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_66,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_67,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_67,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_68] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_69] remove rlk_hr_trr
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_70,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.46f,2.1928f,-0.402f],left_rotation:[-0.3036f,-0.6386f,0.3036f,0.6386f],scale:[0.6758f,0.5f,2.1f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13r1r62]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13r1r64] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p2"}}
