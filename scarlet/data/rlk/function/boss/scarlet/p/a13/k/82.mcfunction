# A13 pattern tick 82.
function rlk:boss/scarlet/g/cut/lock {s:89}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^0.233 ^2.979 ^-0.072 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b76] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.7466f,1.2008f,-0.116f],left_rotation:[-0.5446f,0.6992f,-0.0866f,0.4551f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_68]
execute at @s rotated as @s rotated ~ 0 positioned ^0.867 ^1.263 ^-0.21 run function rlk:boss/scarlet/core/sw/rib
