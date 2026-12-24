# last: the timeline at #sq 50 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.067 ^0 ^7.467 run function rlk:mboss/mv/glide {t:1}
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_p0] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,1.2f,8.28f],left_rotation:[0.33807f,0.00000f,0.90797f,0.25882f],scale:[1.827f,1f,1.827f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_p1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,2f,6.93f],left_rotation:[-0.30311f,0.00000f,-0.81406f,0.50000f],scale:[1.491f,1f,1.491f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_p2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,2.8f,5.957f],left_rotation:[0.34867f,0.00000f,0.93642f,0.08716f],scale:[0.973f,1f,0.973f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:block_display,tag=rlk_hr_lt_ground]
kill @e[type=minecraft:item_display,tag=rlk_hr_lt_heart]
function rlk:boss/scarlet/rig/look/form/normal
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.3 ^10 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_ring
kill @e[type=minecraft:item_display,tag=rlk_hr_sh_7]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.6 ^11.95 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] 887.971 201.000 13.151 102.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.379 ^1.6 ^11.379 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_1,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_1,limit=1] 887.588 201.000 11.081 57.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.379 ^1.6 ^11.379 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] 886.779 201.000 14.885 147.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.95 ^1.6 ^10 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_3,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_3,limit=1] 885.853 201.000 9.889 12.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.95 ^1.6 ^10 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_4,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_4,limit=1] 884.710 201.000 15.269 -168.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.379 ^1.6 ^8.621 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_5,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_5,limit=1] 883.784 201.000 10.273 -33.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1.379 ^1.6 ^8.621 rotated ~ 0 run function rlk:boss/scarlet/fx/p/cut_petals
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/fly","minecraft:custom_model_data":{colors:[14886235,16512507]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] 882.975 201.000 14.077 -123.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^5.1 ^10.63 run playsound minecraft:entity.generic.explode hostile @a[tag=player] ~ ~ ~ 0.5 1.5 0.17
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^5.1 ^10.63 run playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 0.9 0.9 0.3
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^5.1 ^10.63 run playsound minecraft:block.cherry_leaves.break hostile @a[tag=player] ~ ~ ~ 0.8 1 0.27
