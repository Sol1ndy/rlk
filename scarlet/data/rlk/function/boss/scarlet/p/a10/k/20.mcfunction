# A10 pattern tick 20
function rlk:boss/scarlet/core/near {d:1.6,t:2}
execute at @s run function rlk:boss/scarlet/fx/snd/a10_dive
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:15}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.1951f,1.3915f,0.8349f],left_rotation:[-0.2754f,0.0419f,0.012f,0.9604f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
