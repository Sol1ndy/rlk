# last: the timeline at #sq 80 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:last_ask
kill @e[type=minecraft:text_display,tag=rlk_hr_gl]
kill @e[type=minecraft:item_display,tag=rlk_hr_fx_c]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^1.5 run function rlk:field/reeds/grow
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-1 ^0 ^1.5 run function rlk:field/reeds/cut_5
summon minecraft:item_display 876.604 202.000 10.837 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_lt","rlk_hr_lt_ask"],Rotation:[-78.0f,0f],brightness:{sky:15,block:15},view_range:4f,interpolation_duration:0,item_display:"none",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rlk:mboss/hr_kit/rod","minecraft:custom_model_data":{colors:[14683548]}}},transformation:{translation:[0f,0f,0f],left_rotation:[0.00000f,1.00000f,0.00000f,0.00000f],scale:[0.3f,0.3f,10.65f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_lt_ask] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],left_rotation:[0.00000f,1.00000f,0.00000f,0.00000f],scale:[0.055f,0.055f,10.65f],right_rotation:[0f,0f,0f,1f]}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.02 ^1.05 ^0.95 run playsound minecraft:entity.player.attack.strong hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.02 ^1.05 ^0.95 run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.7 0.5 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.02 ^1.05 ^0.95 run playsound minecraft:block.bell.resonate hostile @a[tag=player] ~ ~ ~ 0.5 0.6 0.17
