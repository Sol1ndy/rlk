# The stage of the ending: always the same spot of the field (@s = the body).
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
summon minecraft:marker 875.5 201 10.5 {Tags:["rlk_room","rlk_mb_aux","rlk_hr_stage"]}
execute as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] at @s run tp @s ~ ~ ~ -78 0
