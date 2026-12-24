# A13 pattern tick 154.
function rlk:boss/scarlet/g/cut/aim {s:170}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5929f,1.0205f,0.1902f],left_rotation:[-0.8883f,0.1687f,0.3816f,0.1918f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_148] remove rlk_hr_trr
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_149] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_149,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_149,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_150] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_150,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_150,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_151] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_151,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_151,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_152] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_152,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_152,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_153] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_153,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_153,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_154,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.4195f,0.8787f,0.3867f],left_rotation:[-0.6374f,-0.6706f,0.1197f,0.3602f],scale:[0.7356f,0.5f,1.8859f],right_rotation:[0f,0.0123f,0f,0.9999f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a13","rlk_hr_trr","rlk_hr_tro","rlk_hr_trl","rlk_hr_trlf","rlk_hr_tr_a13_156","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.5365f,1.0542f,0.1746f],left_rotation:[-0.4712f,-0.6475f,-0.13f,0.5847f],scale:[0f,0.5f,1.5878f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_0","minecraft:custom_model_data":{colors:[16762098]}}}}
scoreboard players set #sw_o hr 1
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13r4r139]
