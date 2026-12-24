# RINGS pattern tick 46
execute if score #ph hr matches 7 run function rlk:mboss/mv/turn {max:10}
execute if score #ph hr matches 7 at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4961f,0.9285f,0.2054f],left_rotation:[-0.7396f,-0.272f,0.5797f,0.2074f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_39] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_39,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_39,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_40,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_40,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_41,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_41,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_42,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_42,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_43,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_43,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_44,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_44,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_45,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_45,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1082f,0.9372f,0.2887f],left_rotation:[-0.0174f,-0.6015f,0.1489f,0.7847f],scale:[0.388f,0.5f,2.1997f],right_rotation:[0f,-0.0267f,0f,0.9996f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1288f,0.9844f,0.2857f],left_rotation:[0.0849f,-0.6577f,0.0397f,0.7474f],scale:[0.3675f,0.5f,2.0879f],right_rotation:[0f,-0.0264f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1856f,0.977f,0.2921f],left_rotation:[0.1809f,-0.6979f,-0.0719f,0.6892f],scale:[0.3437f,0.5f,1.9494f],right_rotation:[0f,-0.018f,0f,0.9998f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_46,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2822f,0.9547f,0.2791f],left_rotation:[0.2693f,-0.7203f,-0.1855f,0.6118f],scale:[0.3217f,0.5f,1.8189f],right_rotation:[0f,0.0006f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
