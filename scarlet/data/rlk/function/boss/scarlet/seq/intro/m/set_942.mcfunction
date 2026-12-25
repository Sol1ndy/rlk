# The set at tick 942 (@s = the body).
function rlk:view/moon/ready {x:888.891d,y:220.001d,z:-31.949d,s:1.4444}
execute positioned 888.891 220.001 -31.949 rotated 9.87 0.96 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 220.001 -31.949 rotated 9.87 0.96 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_100,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02618f,0.99966f]}}
