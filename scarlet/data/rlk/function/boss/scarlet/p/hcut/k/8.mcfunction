# HCUT pattern tick 8
function rlk:boss/scarlet/rig/anchor/blade_tip
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/glint {c:5}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.5113f,0.5911f,-0.1485f],left_rotation:[-0.5954f,0.6347f,-0.3814f,0.3116f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/pink
