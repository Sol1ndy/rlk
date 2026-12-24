# A13 pattern tick 141.
execute at @s run function rlk:boss/scarlet/fx/snd/g_step
function rlk:boss/scarlet/g/cut/aim {s:151}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.761f,1.1208f,-0.1873f],left_rotation:[-0.5234f,0.7416f,-0.1392f,0.3958f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_127]
execute at @s rotated as @s rotated ~ 0 positioned ^0.882 ^1.155 ^-0.294 run function rlk:boss/scarlet/core/sw/rib
