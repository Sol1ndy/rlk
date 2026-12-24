# A13 pattern tick 140.
function rlk:boss/scarlet/g/cut/aim {s:151}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7863f,0.9999f,-0.2011f],left_rotation:[-0.5236f,0.7423f,-0.1383f,0.3946f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_126]
execute at @s rotated as @s rotated ~ 0 positioned ^0.907 ^1.034 ^-0.308 run function rlk:boss/scarlet/core/sw/rib
