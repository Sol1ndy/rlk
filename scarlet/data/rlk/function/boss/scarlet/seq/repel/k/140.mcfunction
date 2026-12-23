# repel: the timeline at #sq 140 (@s = the body).
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.25 ^0 ^3.55 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:crimson_roots replace minecraft:light[level=1] strict
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^3 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:crimson_roots replace minecraft:light[level=1] strict
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4 run fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:crimson_roots replace minecraft:light[level=1] strict
function rlk:boss/scarlet/seq/repel/fin
