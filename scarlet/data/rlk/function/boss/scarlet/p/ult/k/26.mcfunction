# ULT pattern tick 26
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/ult_web {t:22}
function rlk:boss/scarlet/fx/hud/ovl {g:"web",in:2,hold:16,out:2}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ultb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8602f,1.0806f,-0.0474f],left_rotation:[-0.5503f,-0.6551f,-0.444f,-0.2661f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_21,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_21,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v6"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_22,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_22,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_23,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_23,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_24,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_24,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_25,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_v1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_25,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_v1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_26,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.22f,0.89f,0.3152f],left_rotation:[0.0398f,0.8212f,0.1804f,0.5398f],scale:[0.2278f,0.5f,2.3926f],right_rotation:[0f,0.0108f,0f,0.9999f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_ult_26,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2263f,0.8908f,0.3125f],left_rotation:[0.0378f,0.8441f,0.1867f,0.5012f],scale:[0.2245f,0.5f,2.3561f],right_rotation:[0f,0.0026f,0f,1f]}}
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/ghost
