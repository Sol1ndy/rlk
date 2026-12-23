# TRI pattern tick 7
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^0.174 ^3.011 ^-0.208 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5256f,0.7715f,-0.1174f],left_rotation:[-0.098f,0.098f,0.0097f,0.9903f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
