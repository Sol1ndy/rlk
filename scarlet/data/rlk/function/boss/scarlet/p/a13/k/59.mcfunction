# A13 pattern tick 59.
function rlk:boss/scarlet/g/cut/lock {s:66}
execute at @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] positioned ^1.163 ^2.05 ^-0.674 run function rlk:boss/scarlet/fx/p/glint {c:2}
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_gst,limit=1] run tp @s ~ ~ ~ ~ 0
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a13b15] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.8904f,1.4829f,-0.1811f],left_rotation:[-0.4624f,0.728f,0.1531f,0.4825f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_45]
