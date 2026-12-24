# A10 pattern tick 5
function rlk:view/post/fov {v:0.24}
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.2896f,1.6578f,0.2316f],left_rotation:[-0.7867f,0.1372f,-0.1889f,0.5715f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10_5,tag=rlk_hr_tr_i0] run data merge entity @s {start_interpolation:0,transformation:{translation:[0.1735f,1.4406f,0.3021f],left_rotation:[-0.4087f,0.6354f,0.323f,0.57f],scale:[0.6642f,0.5f,1.7814f],right_rotation:[0f,-0.0382f,0f,0.9993f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.365 ^1.798 ^0.186 run function rlk:boss/scarlet/core/sw/rib
