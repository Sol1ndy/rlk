# A8 pattern tick 79.
function rlk:boss/scarlet/g/cut/aim {s:88}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b75] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4594f,0.7721f,-0.1506f],left_rotation:[-0.5579f,-0.6605f,0.3815f,0.3269f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_65]
execute at @s rotated as @s rotated ~ 0 positioned ^-0.601 ^0.749 ^-0.232 run function rlk:boss/scarlet/core/sw/rib
