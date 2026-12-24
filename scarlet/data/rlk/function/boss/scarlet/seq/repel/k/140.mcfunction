# repel: the timeline at #sq 140 (@s = the body).
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^1.25 ^0 ^3.55 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^3 run function rlk:field/reeds/rise
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^4 run function rlk:field/reeds/rise
function rlk:boss/scarlet/seq/repel/fin
