# A13 pattern tick 22.
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8871f,1.1935f,-0.2687f],left_rotation:[-0.5446f,0.6992f,-0.0866f,0.4551f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^1.008 ^1.255 ^-0.363 run function rlk:boss/scarlet/core/sw/rib
function rlk:boss/scarlet/rig/look/form/ghost
