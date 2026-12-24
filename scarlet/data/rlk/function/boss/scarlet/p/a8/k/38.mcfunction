# A8 pattern tick 38.
function rlk:boss/scarlet/g/cut/lock {s:45}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^-0.442 ^2.858 ^-0.154 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute unless function rlk:boss/scarlet/g/st/ok run function rlk:boss/scarlet/g/st/side
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run tp @s ~ ~ ~ ~ 0
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run function rlk:mboss/mv/glide {t:3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b18] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4599f,0.8027f,-0.0619f],left_rotation:[-0.4619f,-0.7018f,0.4007f,0.3654f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_28,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_28,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_31,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_31,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_33,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_33,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_34,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_34,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_35,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_35,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_36,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_36,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_37] remove rlk_hr_trr
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_38,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.0308f,0.8534f,0.0534f],left_rotation:[0.0616f,-0.6919f,0.0695f,0.716f],scale:[0.666f,0.5f,1.8465f],right_rotation:[0f,0.0368f,0f,0.9993f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_38,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2795f,0.8444f,0.0238f],left_rotation:[0.0561f,-0.8035f,0.0919f,0.5855f],scale:[0.6194f,0.5f,1.7221f],right_rotation:[0f,0.0478f,0f,0.9989f]}}
