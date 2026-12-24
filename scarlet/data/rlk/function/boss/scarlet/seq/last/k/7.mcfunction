# last: the timeline at #sq 7 (@s = the body).
posteffect add @a[tag=player,limit=1] rlk:last_back
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_sh_k,limit=1] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/scarlet/sh/cut","minecraft:custom_model_data":{colors:[132355,16408019]}}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^1.2 ^11.7 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_apart
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.23 ^1.51 ^10.97 run playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 0.7 1 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.23 ^1.51 ^10.97 run playsound minecraft:block.amethyst_cluster.break hostile @a[tag=player] ~ ~ ~ 0.8 1 0.27
