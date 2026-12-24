# Q pattern tick 22
function rlk:boss/scarlet/rig/look/form/fade3
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_16]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadr_v4"}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1b22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7278f,1.6779f,-0.0511f],left_rotation:[-0.4159f,0.6529f,0.3948f,0.4948f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_22,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3573f,0.9505f,0.1993f],left_rotation:[0.5702f,0.6583f,0.4915f,0.0015f],scale:[0.8393f,0.5f,2.1297f],right_rotation:[0f,-0.0515f,0f,0.9987f]}}
execute if score #q_hit hr matches 1 as @e[type=minecraft:item_display,tag=rlk_hr_tr_q1_22,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5719f,1.2416f,0.0369f],left_rotation:[-0.4658f,-0.6487f,-0.5882f,0.1276f],scale:[0.7566f,0.5f,1.9449f],right_rotation:[0f,-0.0768f,0f,0.997f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_qr0r16] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
