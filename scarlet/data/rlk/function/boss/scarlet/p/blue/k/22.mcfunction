# BLUE pattern tick 22
execute at @s run function rlk:boss/scarlet/fx/snd/a2_hit
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.0775f,0.9644f,1.2375f],left_rotation:[-0.0067f,-0.0067f,0.7071f,-0.7071f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_19] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_fanr_b4"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_20] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b2"}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_21] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_quadu_b2"}}
execute if score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:1}
execute unless score #ph hr matches 1 at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ 201.62 ~ run function rlk:boss/scarlet/fx/p/light {r:30,c:3}
execute at @s rotated as @s rotated ~ 0 positioned ^ ^ ^1.5 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
execute at @s rotated as @s rotated ~ 0 positioned ^0.077 ^0.961 ^1.402 run function rlk:boss/scarlet/core/sw/rib
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 202 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["rlk_hr_tr","rlk_room","rlk_mb_aux","rlk_hr_p","rlk_hr_p_blue","rlk_hr_tri","rlk_hr_trn","rlk_hr_tr_bluew0w"],billboard:"fixed",item_display:"none",brightness:{sky:15,block:15},view_range:2f,shadow_radius:0f,teleport_duration:0,interpolation_duration:0,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.46f,0.46f,0f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_wave_b0"}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] rotated as @e[type=minecraft:marker,tag=rlk_hr_a9s,limit=1] positioned ~ 202 ~ run tp @e[type=minecraft:item_display,tag=rlk_hr_trn] ~ ~ ~ ~ ~
execute as @e[type=minecraft:item_display,tag=rlk_hr_trn] store result entity @s transformation.scale[2] float 0.5 run scoreboard players get #blue_n hr
tag @e[type=minecraft:item_display,tag=rlk_hr_trn] remove rlk_hr_trn
