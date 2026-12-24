# A13 pattern tick 142.
function rlk:boss/scarlet/g/cut/aim {s:151}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7578f,1.0763f,-0.1852f],left_rotation:[-0.5231f,0.7409f,-0.1402f,0.3973f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_128]
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_129]
execute at @s rotated as @s rotated ~ 0 positioned ^0.879 ^1.111 ^-0.292 run function rlk:boss/scarlet/core/sw/rib
