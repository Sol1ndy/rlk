# A3S pattern tick 7
function rlk:boss/scarlet/fx/follow_on
execute at @s rotated as @s rotated ~ 0 positioned ^0.686 ^2.433 ^-0.466 run function rlk:boss/scarlet/fx/p/glint {c:2}
function rlk:boss/scarlet/fx/follow_off
execute at @s run function rlk:boss/scarlet/fx/snd/parry_cue
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a3sb4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6059f,1.5701f,-0.2385f],left_rotation:[-0.7966f,-0.0818f,-0.1106f,0.5886f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
