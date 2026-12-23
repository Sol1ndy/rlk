# A1 pattern tick 7
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^-0.366 ^3.008 ^-0.038 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a1b4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.5579f,1.0658f,0.0793f],left_rotation:[-0.6937f,-0.5435f,0.1369f,0.4523f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
