# ending: the timeline at #sq 300 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^8 ^3.45 run function rlk:boss/scarlet/fx/p/clash_spark
execute unless score #sq_cx hr matches 1 run posteffect add @a[tag=player,limit=1] rlk:clash_lock
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^8 ^3.45 run function rlk:boss/scarlet/fx/p/clash_spark
