# ULT pattern tick 26
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/ult_web {t:22}
function rlk:boss/scarlet/fx/hud/ovl {g:"web",in:2,hold:16,out:2}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8602f,1.0806f,-0.0474f],left_rotation:[-0.5503f,-0.6551f,-0.444f,-0.2661f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_21] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_21] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v7"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_22] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_24] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_25] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_26,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2244f,0.8816f,0.3109f],left_rotation:[0.0384f,0.8334f,0.1839f,0.5197f],scale:[0.4475f,0.34f,2.3442f],right_rotation:[0f,-0.0015f,0f,1f]}}
