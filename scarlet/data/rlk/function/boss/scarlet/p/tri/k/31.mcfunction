# TRI pattern tick 31
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^-0.962 ^1.932 ^0.118 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_trib4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3817f,1.2718f,0.2147f],left_rotation:[-0.5655f,-0.5035f,0.0056f,0.6532f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
