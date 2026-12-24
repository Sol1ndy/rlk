# ending: the timeline at #sq 62 (@s = the body).
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:clash_a
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.14 ^1.64 ^2.3 run function rlk:boss/scarlet/fx/snd/air_clash
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.14 ^1.64 ^2.3 run function rlk:boss/scarlet/fx/snd/blade_tick
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.14 ^1.64 ^2.3 run function rlk:boss/scarlet/fx/p/clash_spark
