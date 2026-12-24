# A13 pattern tick 139.
function rlk:mboss/mv/face
execute at @s rotated as @s rotated ~ 0 if entity @e[tag=rlk_body,limit=1,distance=..10] positioned ~ ~0.8 ~ run function rlk:boss/scarlet/fx/p/ghost_trail {len:65}
execute at @s rotated as @s rotated ~ 0 unless entity @e[tag=rlk_body,limit=1,distance=..10] positioned ~ ~0.8 ~ run function rlk:boss/scarlet/fx/p/ghost_trail {len:105}
execute unless function rlk:boss/scarlet/g/st/ok run function rlk:boss/scarlet/g/st/side
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run function rlk:mboss/mv/glide {t:8}
execute at @s run function rlk:boss/scarlet/fx/snd/g_step
function rlk:boss/scarlet/g/cut/aim {s:151}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7914f,1.0505f,-0.2033f],left_rotation:[-0.5238f,0.7427f,-0.1378f,0.3938f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_125]
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
execute at @s rotated as @s rotated ~ 0 positioned ^0.917 ^1.135 ^-0.313 run summon minecraft:marker ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a13","rlk_hr_trt"]}
tag @e[type=minecraft:item_display,tag=rlk_hr_trg] remove rlk_hr_trg
execute at @s rotated as @s rotated ~ 0 positioned ^0.917 ^1.135 ^-0.313 run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_a13","rlk_hr_tri","rlk_hr_trg","rlk_hr_tr_a13r4r139"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.46f,0.46f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_rib_p0"}}}
function rlk:boss/scarlet/rig/look/form/ghost_far
