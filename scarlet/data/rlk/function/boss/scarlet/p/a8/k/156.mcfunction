# A8 pattern tick 156.
function rlk:boss/scarlet/g/cut/lock {s:163}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^0.266 ^2.959 ^-0.006 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a8b154] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8777f,1.3329f,-0.2701f],left_rotation:[-0.551f,0.7044f,-0.0584f,0.4438f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a8_142]
execute at @s rotated as @s rotated ~ 0 positioned ^0.991 ^1.4 ^-0.369 run function rlk:boss/scarlet/core/sw/rib
function rlk:boss/scarlet/rig/look/form/ghost
