# A10 pattern tick 8
function rlk:view/post/fov {v:0.33}
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4362f,1.7646f,0.223f],left_rotation:[-0.8015f,0.1324f,-0.1928f,0.5503f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute at @s rotated as @s rotated ~ 0 positioned ^0.511 ^1.902 ^0.17 run function rlk:boss/scarlet/core/sw/rib
