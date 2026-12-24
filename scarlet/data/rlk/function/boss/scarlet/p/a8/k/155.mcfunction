# A8 pattern tick 155.
function rlk:boss/scarlet/g/cut/aim {s:163}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b154] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8374f,1.2749f,-0.2401f],left_rotation:[-0.5536f,0.7065f,-0.0449f,0.4387f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_141]
execute at @s rotated as @s rotated ~ 0 positioned ^0.948 ^1.345 ^-0.341 run function rlk:boss/scarlet/core/sw/rib
function rlk:boss/scarlet/rig/look/form/fade2
