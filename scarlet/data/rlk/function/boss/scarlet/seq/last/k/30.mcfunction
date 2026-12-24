# last: the timeline at #sq 30 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:last_rush
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^2.2 ^14.85 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_0,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^3.429 ^2.2 ^13.429 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_1,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-3.429 ^2.2 ^13.429 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross2","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^4.85 ^2.2 ^10 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_3,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-4.85 ^2.2 ^10 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_4,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^3.429 ^2.2 ^6.571 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_5,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross2","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-3.429 ^2.2 ^6.571 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^2.2 ^5.15 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_cue
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_7,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cross4","minecraft:custom_model_data":{colors:[1283,16315899]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^11.5 ^10.92 run playsound minecraft:block.note_block.iron_xylophone hostile @a[tag=player] ~ ~ ~ 0.7 0.9 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^11.5 ^10.92 run playsound minecraft:block.note_block.iron_xylophone hostile @a[tag=player] ~ ~ ~ 0.7 1.35 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^11.5 ^10.92 run playsound minecraft:block.note_block.iron_xylophone hostile @a[tag=player] ~ ~ ~ 0.7 1.8 0.23
