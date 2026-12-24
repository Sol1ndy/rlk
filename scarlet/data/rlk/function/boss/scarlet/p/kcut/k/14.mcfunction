# KCUT pattern tick 14
function rlk:boss/scarlet/rig/anchor/blade_mid
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/glint {c:3}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_kcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3175f,0.8044f,-0.0704f],left_rotation:[-0.7064f,0.4954f,-0.0311f,0.5045f],scale:[0.44f,0.44f,1.0618f],right_rotation:[0f,0f,0f,1f]}}
