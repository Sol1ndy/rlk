# BLUE pattern tick 15
function rlk:boss/scarlet/p/blue/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute at @s positioned ~ 201 ~ unless entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1,distance=..7] rotated as @s rotated ~ 0 positioned ^ ^ ^7 run tp @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] ~ ~ ~
function rlk:boss/scarlet/rig/outline {c:3524852,t:8,s:96}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_blueb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6189f,1.2658f,-0.6663f],left_rotation:[-0.1665f,0.0707f,-0.6872f,0.7036f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_blue_9]
