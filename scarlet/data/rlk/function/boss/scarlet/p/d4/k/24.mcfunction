# D4 pattern tick 24
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.19f,0.9727f,0.4442f],left_rotation:[-0.3793f,-0.2381f,0.8927f,-0.0499f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_21]
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_22] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_2"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_23] remove rlk_hr_trr
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_23] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_d4_24,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.2134f,1.2441f,0.0715f],left_rotation:[0.2645f,-0.3141f,-0.0091f,0.9118f],scale:[0.5235f,0.34f,2.1672f],right_rotation:[0f,0.0178f,0f,0.9998f]}}
