# D4 pattern tick 47
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^0.177 ^3.054 ^0.153 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6705f,0.8608f,0.0576f],left_rotation:[-0.5896f,0.6382f,-0.3903f,0.3044f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_41]
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_42] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_trsr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_43,tag=rlk_hr_trst] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fant_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_44] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_45] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_46] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_46] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_47,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1795f,0.9382f,0.3535f],left_rotation:[0.1547f,0.8147f,0.0026f,0.5589f],scale:[0.8434f,0.34f,2.0927f],right_rotation:[0f,-0.034f,0f,0.9994f]}}
