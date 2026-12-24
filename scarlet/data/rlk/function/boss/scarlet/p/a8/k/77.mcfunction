# A8 pattern tick 77.
function rlk:boss/scarlet/g/cut/aim {s:88}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b75] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4551f,0.7951f,-0.1359f],left_rotation:[-0.5579f,-0.6605f,0.3815f,0.3269f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_63]
execute at @s rotated as @s rotated ~ 0 positioned ^-0.597 ^0.772 ^-0.218 run function rlk:boss/scarlet/core/sw/rib
