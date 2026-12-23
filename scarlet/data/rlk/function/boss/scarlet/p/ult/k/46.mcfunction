# ULT pattern tick 46
scoreboard players set #gau hr 0
function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:3,out:6}
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/ult_burst
execute at @s rotated as @s rotated ~ 0 positioned ~ ~0.1 ~ run function rlk:boss/scarlet/fx/p/burst_radial {r:60}
execute at @s run function rlk:boss/scarlet/fx/snd/ult_cut2
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4839f,0.7272f,0.2622f],left_rotation:[-0.5862f,0.4912f,0.3954f,-0.5087f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_42] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_42] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_43] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_44] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_45] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1177f,0.8136f,0.2976f],left_rotation:[0.0215f,-0.4722f,0.0847f,0.8771f],scale:[0.4505f,0.34f,1.9029f],right_rotation:[0f,-0.0017f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1203f,0.8117f,0.2988f],left_rotation:[0.0231f,-0.5658f,0.094f,0.8189f],scale:[0.4502f,0.34f,1.9017f],right_rotation:[0f,0.0028f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.1518f,0.8073f,0.3069f],left_rotation:[0.0249f,-0.6523f,0.1026f,0.7506f],scale:[0.4463f,0.34f,1.8856f],right_rotation:[0f,0.0073f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_46,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[-0.2122f,0.799f,0.3089f],left_rotation:[0.0267f,-0.7308f,0.1104f,0.6731f],scale:[0.439f,0.34f,1.8555f],right_rotation:[0f,0.0116f,0f,0.9999f]}}
summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_mb_part","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_ult","rlk_hr_trr","rlk_hr_tro","rlk_hr_trf","rlk_hr_trsu","rlk_hr_tr_ult_48","rlk_hr_tr_i0"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:1,transformation:{translation:[-0.3537f,0.7369f,0.2208f],left_rotation:[-0.0348f,-0.9048f,0.1764f,0.3859f],scale:[0f,0.34f,1.7534f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}}
scoreboard players set #sw_o hr 1
