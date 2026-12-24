# A13 pattern tick 105.
function rlk:boss/scarlet/g/cut/lock {s:112}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^-0.313 ^2.87 ^-0.136 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b99] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4533f,0.7985f,-0.1198f],left_rotation:[-0.5579f,-0.6605f,0.3815f,0.3269f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_91]
execute at @s rotated as @s rotated ~ 0 positioned ^-0.595 ^0.776 ^-0.201 run function rlk:boss/scarlet/core/sw/rib
