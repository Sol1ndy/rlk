# TRI pattern tick 41
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^0.059 ^3.091 ^0.191 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6646f,1.3207f,0.013f],left_rotation:[-0.3853f,0.7303f,0.089f,0.5571f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_band","minecraft:custom_model_data":{colors:[16762098]}}}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_36] remove rlk_hr_trr
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_37] remove rlk_hr_trr
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_38] remove rlk_hr_trr
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_41,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3356f,1.0874f,0.2183f],left_rotation:[0.5016f,0.6345f,0.4373f,0.3932f],scale:[0.6628f,0.5f,1.95f],right_rotation:[0f,-0.0084f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_41,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3644f,1.0977f,0.1705f],left_rotation:[0.3291f,0.7489f,0.4539f,0.3532f],scale:[0.6735f,0.5f,1.9515f],right_rotation:[0f,-0.0198f,0f,0.9998f]}}
