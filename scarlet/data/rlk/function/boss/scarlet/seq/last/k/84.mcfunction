# last: the timeline at #sq 84 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:last_ask
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.12 ^0 ^2.5 run function rlk:mboss/mv/glide {t:1}
kill @e[type=minecraft:item_display,tag=rlk_hr_lt_ask]
summon minecraft:item_display 876.136 202.000 10.635 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_lt","rlk_hr_lt_free"],Rotation:[-78.0f,0f],brightness:{sky:15,block:15},view_range:4f,interpolation_duration:0,item_display:"none",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/qbeam","minecraft:custom_model_data":{colors:[16270796]}}},transformation:{translation:[0f,0f,0f],left_rotation:[0.00000f,0.00000f,0.00000f,1.00000f],scale:[0.24f,0.24f,0.5f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_free] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,0f,0f],left_rotation:[0.00000f,0.00000f,0.00000f,1.00000f],scale:[0.24f,0.24f,0.46f],right_rotation:[0f,0f,0f,1f]}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.02 ^1 ^0.65 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_squeeze
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.02 ^1.05 ^0.95 run playsound minecraft:block.grindstone.use hostile @a[tag=player] ~ ~ ~ 0.35 2 0.12
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.02 ^1.05 ^0.95 run playsound minecraft:block.chain.hit hostile @a[tag=player] ~ ~ ~ 0.4 1.6 0.13
