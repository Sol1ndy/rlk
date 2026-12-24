# A9 pattern tick 16
function rlk:boss/scarlet/fx/follow_on
function rlk:boss/scarlet/rig/anchor/hand_r
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/star4
function rlk:boss/scarlet/fx/follow_off
function rlk:boss/scarlet/rig/outline {c:15311103,t:8,s:95}
execute at @s run function rlk:boss/scarlet/fx/snd/a9_star
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3951f,0.6847f,-0.0489f],left_rotation:[-0.6214f,-0.6434f,0.3374f,0.2932f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/normal
