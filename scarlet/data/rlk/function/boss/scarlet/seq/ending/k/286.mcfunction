# ending: the timeline at #sq 286 (@s = the body).
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:clash_air4
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run playsound minecraft:block.anvil.land hostile @a[tag=player] ~ ~ ~ 1.6 1.6 0.4
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run playsound minecraft:entity.zombie.attack_iron_door hostile @a[tag=player] ~ ~ ~ 0.6 0.9 0.2
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 0.8 1.2 0.27
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run playsound minecraft:entity.ravager.step hostile @a[tag=player] ~ ~ ~ 0.7 0.7 0.23
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run playsound minecraft:block.note_block.basedrum hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run function rlk:boss/scarlet/fx/p/clash_spark
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^7.75 ^3.5 run function rlk:boss/scarlet/fx/snd/air_white
