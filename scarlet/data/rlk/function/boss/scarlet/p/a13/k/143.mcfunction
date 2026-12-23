# A13 pattern tick 143.
function rlk:boss/scarlet/g/cut/aim {s:151}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7788f,1.0023f,-0.1956f],left_rotation:[-0.5228f,0.74f,-0.1414f,0.3989f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.901 ^1.037 ^-0.301 run function rlk:boss/scarlet/core/sw/rib
