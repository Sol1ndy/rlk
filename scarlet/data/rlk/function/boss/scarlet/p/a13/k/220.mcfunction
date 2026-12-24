# A13 pattern tick 220.
execute at @s positioned ~ ~1.33 ~ run function rlk:mboss/mv/glide {t:2}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8135f,0.9504f,0.2165f],left_rotation:[-0.5944f,-0.4628f,-0.4045f,-0.5185f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_206]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_218,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_218,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_219,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_219,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p1"}}
