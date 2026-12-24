# Q pattern tick 16
function rlk:boss/scarlet/p/q/lunge
execute at @s run function rlk:boss/scarlet/fx/snd/g_dash
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.9 ~ run function rlk:boss/scarlet/fx/p/silk_dash {c:1}
execute at @s rotated as @s rotated ~ 0 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:16,c:3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4859f,1.1254f,-0.0144f],left_rotation:[0.3408f,-0.8879f,0.1107f,-0.2885f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_q0_16,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3108f,1.0261f,0.1136f],left_rotation:[0.601f,0.7233f,0.1878f,0.2836f],scale:[0.3663f,0.5f,1.9825f],right_rotation:[0f,0.0864f,0f,0.9963f]}}
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
execute at @s rotated as @s rotated ~ 0 positioned ^0.707 ^0.88 ^-0.425 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_q","rlk_hr_trt"]}
tag @e[type=minecraft:item_display,tag=rlk_hr_trg] remove rlk_hr_trg
execute at @s rotated as @s rotated ~ 0 positioned ^0.707 ^0.88 ^-0.425 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_q","rlk_hr_tri","rlk_hr_trg","rlk_hr_tr_qr0r16"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.46f,0.46f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_v0"}}}
