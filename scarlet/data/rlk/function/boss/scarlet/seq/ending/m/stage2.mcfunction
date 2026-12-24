# E9 ST2: the stage origin facing the moon (@s = the body).
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_stage2"]}
execute as @e[type=minecraft:marker,tag=rlk_hr_stage2,limit=1] at @s facing 889.0 201 -34.0 run tp @s ~ ~ ~ ~ 0
