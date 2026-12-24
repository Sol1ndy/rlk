# NB pattern tick 23
function rlk:boss/scarlet/p/nb/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^0.432 ^3.349 ^0.448 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nbb7] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7145f,1.8208f,-0.0585f],left_rotation:[-0.3914f,0.63f,0.1444f,0.6551f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_18,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_18,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p5"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_19,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_19,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_20,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_20,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p3"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_21,tag=rlk_hr_trkfu] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_21,tag=rlk_hr_trkfuh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhu_p2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_22,tag=rlk_hr_trkfr] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_p1"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_22,tag=rlk_hr_trkfrh] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanhr_p1"}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.5068f,1.3963f,0.037f],left_rotation:[0.7566f,0.4275f,0.4776f,0.1288f],scale:[0.4056f,0.5f,2.5643f],right_rotation:[0f,0.0359f,0f,0.9994f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_tr_i1] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.4081f,1.4159f,0.0362f],left_rotation:[0.6943f,0.473f,0.5261f,0.1319f],scale:[0.3899f,0.5f,2.4738f],right_rotation:[0f,0.0396f,0f,0.9992f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_tr_i2] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3471f,1.4177f,0.0302f],left_rotation:[0.6264f,0.5144f,0.5708f,0.1313f],scale:[0.371f,0.5f,2.3568f],right_rotation:[0f,0.0369f,0f,0.9993f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_tr_i3] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3187f,1.4211f,0.0158f],left_rotation:[0.5538f,0.5515f,0.611f,0.1263f],scale:[0.3533f,0.5f,2.2418f],right_rotation:[0f,0.0262f,0f,0.9997f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_nb_23,tag=rlk_hr_tr_i4] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.3224f,1.4353f,0.0006f],left_rotation:[0.4768f,0.5846f,0.646f,0.1167f],scale:[0.341f,0.5f,2.1601f],right_rotation:[0f,0.0065f,0f,1f]}}
