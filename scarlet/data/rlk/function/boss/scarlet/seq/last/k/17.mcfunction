# last: the timeline at #sq 17 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:last_back
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_2,limit=1] 888.331 201.000 17.276 147.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-3.96 ^0.05 ^13.96 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_rise
summon minecraft:item_display 886.446 199.100 7.101 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sh","rlk_hr_sh_3"],Rotation:[12.0f,0f],item_display:"none",brightness:{sky:15,block:15},view_range:3f,teleport_duration:3,item:{id:"minecraft:stick",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/wrap","minecraft:custom_model_data":{colors:[1283,16276947]}}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.82 ^2.24 ^4.78 run playsound minecraft:entity.illusioner.mirror_move hostile @a[tag=player] ~ ~ ~ 0.35 1.6 0.12
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.82 ^2.24 ^4.78 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.6 1.1 0.2
