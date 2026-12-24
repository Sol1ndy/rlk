# last: the timeline at #sq 12 (@s = the body).
summon minecraft:item_display 890.759 199.100 13.743 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sh","rlk_hr_sh_0"],Rotation:[102.0f,0f],item_display:"none",brightness:{sky:15,block:15},view_range:3f,teleport_duration:3,item:{id:"minecraft:stick",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/leap","minecraft:custom_model_data":{colors:[1283,16276947]}}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.26 ^1.9 ^7.02 run playsound minecraft:entity.illusioner.mirror_move hostile @a[tag=player] ~ ~ ~ 0.35 1.6 0.12
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.26 ^1.9 ^7.02 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.6 0.8 0.2
