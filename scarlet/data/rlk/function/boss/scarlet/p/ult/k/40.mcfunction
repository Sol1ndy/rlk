# ULT pattern tick 40
function rlk:view/post/fov_off
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8445f,1.0804f,-0.0988f],left_rotation:[-0.6547f,0.5381f,-0.2671f,0.4587f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_ult","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_trkfu","rlk_hr_tr_ult_42","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0.444f,0.9461f,0.1178f],left_rotation:[0.081f,0.8422f,0.2297f,0.481f],scale:[0f,0.5f,2.0867f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}}
scoreboard players set #sw_o hr 1
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/pink
