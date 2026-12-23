# RINGS pattern tick 27
function rlk:mboss/mv/turn {max:10}
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ unless entity @s[distance=..2.4] run function rlk:mboss/mv/step {d:0.3}
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^-0.08 ^3.005 ^0.242 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5238f,0.997f,0.1539f],left_rotation:[-0.6094f,-0.5542f,0.3821f,0.4189f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16771496]}}}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_19]
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_20] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_21] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_21] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_22] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_22] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_23] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_24] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_25] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_26] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_rings0_26] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_rings0_29","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.2604f,1.0297f,0.2514f],left_rotation:[0.029f,-0.7875f,-0.0116f,0.6156f],scale:[0f,0.34f,1.7598f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_rings0_29","rlk_hr_tr_i1"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1824f,1.0291f,0.2709f],left_rotation:[0.0346f,-0.7872f,-0.016f,0.6155f],scale:[0f,0.34f,1.8403f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_rings","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_rings0_29","rlk_hr_tr_i2"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.1156f,1.0283f,0.2876f],left_rotation:[0.0404f,-0.787f,-0.0205f,0.6153f],scale:[0f,0.34f,1.9091f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p0"}}}
scoreboard players set #sw_o hr 1
