# last: the timeline at #sq 46 (@s = the body).
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_7,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cut","minecraft:custom_model_data":{colors:[16317947,16317947]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^5.1 ^10.63 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.8 2 0.27
