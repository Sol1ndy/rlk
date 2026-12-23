# MX pattern tick 9
function rlk:boss/scarlet/p/mx/lockp
execute at @s facing entity @e[type=minecraft:marker,tag=rlk_hr_lock,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_mxb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.866f,0.7065f,-0.4045f],left_rotation:[0.2308f,-0.8204f,0.2615f,-0.4532f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
