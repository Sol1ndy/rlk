# last: the timeline at #sq 24 (@s = the body).
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] 890.759 201.000 13.743 102.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_1,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_1,limit=1] 889.978 201.000 9.529 57.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross2","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] 888.331 201.000 17.276 147.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_3,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_3,limit=1] 886.446 201.000 7.101 12.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_4,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_4,limit=1] 884.117 201.000 18.057 -168.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_5,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross2","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_5,limit=1] 882.231 201.000 7.883 -33.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] 880.585 201.000 15.629 -123.0 0
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_7,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_7,limit=1] 879.804 201.000 11.415 -78.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.77 ^2.18 ^4.97 run playsound minecraft:entity.breeze.inhale hostile @a[tag=player] ~ ~ ~ 0.5 0.8 0.17
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.77 ^2.18 ^4.97 run playsound minecraft:item.armor.equip_leather hostile @a[tag=player] ~ ~ ~ 0.5 0.7 0.17
