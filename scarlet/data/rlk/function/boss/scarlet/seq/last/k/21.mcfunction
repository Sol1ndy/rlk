# last: the timeline at #sq 21 (@s = the body).
tp @e[type=minecraft:item_display,tag=rlk_hr_sh_6,limit=1] 880.585 200.900 15.629 -123.0 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-3.96 ^0.05 ^6.04 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_rise
summon minecraft:item_display 879.804 198.980 11.415 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_sh","rlk_hr_sh_7"],Rotation:[-78.0f,0f],item_display:"none",brightness:{sky:15,block:15},view_range:3f,teleport_duration:3,item:{id:"minecraft:stick",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/air","minecraft:custom_model_data":{colors:[1283,16276947]}}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.8 ^2.22 ^4.86 run playsound minecraft:entity.illusioner.mirror_move hostile @a[tag=player] ~ ~ ~ 0.35 1.6 0.12
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.8 ^2.22 ^4.86 run playsound minecraft:block.amethyst_block.chime hostile @a[tag=player] ~ ~ ~ 0.6 1.7 0.2
