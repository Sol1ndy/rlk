# A10 pattern tick 14
function rlk:boss/scarlet/p/a10/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute at @s rotated as @s rotated ~ 0 positioned ^0.562 ^1.536 ^0.374 run function rlk:boss/scarlet/fx/p/a10_star {n:0}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.356f,1.8671f,0.097f],left_rotation:[-0.8102f,0.1367f,-0.2092f,0.5302f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
