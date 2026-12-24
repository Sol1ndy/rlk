# last: the timeline at #sq 16 (@s = the body).
summon minecraft:item_display 888.331 199.100 17.276 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sh","rlk_hr_sh_2"],Rotation:[147.0f,0f],item_display:"none",brightness:{sky:15,block:15},view_range:3f,teleport_duration:3,item:{id:"minecraft:stick",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/vert","minecraft:custom_model_data":{colors:[1283,16276947]}}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.76 ^2.2 ^5.01 run playsound minecraft:entity.illusioner.mirror_move hostile @a[tag=player] ~ ~ ~ 0.35 1.6 0.12
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.76 ^2.2 ^5.01 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.6 1 0.2
