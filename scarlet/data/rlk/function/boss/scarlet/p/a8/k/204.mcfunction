# A8 pattern tick 204.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b203] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1665f,1.9232f,0.202f],left_rotation:[-0.5158f,0.3236f,0.2189f,0.7624f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_194,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_194,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_198]
