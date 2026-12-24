# last: the timeline at #sq 14 (@s = the body).
summon minecraft:item_display 889.978 199.100 9.529 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sh","rlk_hr_sh_1"],Rotation:[57.0f,0f],item_display:"none",brightness:{sky:15,block:15},view_range:3f,teleport_duration:3,item:{id:"minecraft:stick",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/rise","minecraft:custom_model_data":{colors:[1283,16276947]}}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.57 ^2.09 ^5.75 run playsound minecraft:entity.illusioner.mirror_move hostile @a[tag=player] ~ ~ ~ 0.35 1.6 0.12
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.57 ^2.09 ^5.75 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.6 0.9 0.2
