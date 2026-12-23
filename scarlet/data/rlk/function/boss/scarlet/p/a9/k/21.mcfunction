# A9 pattern tick 21
function rlk:boss/scarlet/p/a9/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute at @s positioned ~ 201 ~ unless entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1,distance=..9] rotated as @s rotated ~ 0 positioned ^ ^ ^9 run tp @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] ~ ~ ~
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4125f,0.6609f,-0.0777f],left_rotation:[-0.6324f,-0.6492f,0.3164f,0.2804f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
