# The set at tick 449 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g449]
function rlk:view/moon/ready {x:888.891d,y:221.001d,z:-31.949d,s:1.6667}
execute positioned 888.891 221.001 -31.949 rotated -20.51 2.31 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 221.001 -31.949 rotated -20.51 2.31 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s449] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_84,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
