# A13 pattern tick 145.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.9077f,1.1039f,-0.2652f],left_rotation:[-0.5268f,0.7272f,-0.1332f,0.4194f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^1.032 ^1.145 ^-0.366 run function rlk:boss/scarlet/core/sw/rib
function rlk:boss/scarlet/rig/look/form/ghost
