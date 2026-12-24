# TRI pattern tick 61
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/fx/p/moon_cres {c:3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5986f,0.8308f,0.4729f],left_rotation:[-0.3975f,-0.5431f,-0.134f,-0.7274f],scale:[0.44f,0.44f,1.8244f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_58] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_59] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_tri_60] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:empty"}}
