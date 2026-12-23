# HCUT pattern tick 12
function rlk:boss/scarlet/rig/anchor/blade_tip
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/glint {c:5}
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_hcutb5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4985f,0.5507f,-0.1777f],left_rotation:[-0.5934f,0.6433f,-0.3846f,0.2934f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
