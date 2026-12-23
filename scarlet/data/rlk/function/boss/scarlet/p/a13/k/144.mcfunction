# A13 pattern tick 144.
execute at @s run function rlk:boss/scarlet/fx/snd/g_step
function rlk:boss/scarlet/g/cut/lock {s:151}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^0.266 ^2.952 ^-0.007 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b138] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.832f,1.106f,-0.2239f],left_rotation:[-0.5239f,0.7357f,-0.1392f,0.406f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.955 ^1.142 ^-0.328 run function rlk:boss/scarlet/core/sw/rib
