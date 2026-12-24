# A9 pattern tick 8
function rlk:view/post/fov {v:0.12}
function rlk:boss/scarlet/fx/follow_on
function rlk:boss/scarlet/rig/anchor/head
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/yellow_tell {t:6}
function rlk:boss/scarlet/fx/follow_off
function rlk:boss/scarlet/rig/outline {c:16770416,t:10,s:94}
execute at @s run function rlk:boss/scarlet/fx/snd/yellow_chime
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a9b6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.2912f,0.8283f,0.1166f],left_rotation:[-0.6093f,-0.6434f,0.3589f,0.2932f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
item modify entity @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_6] contents {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:mboss/hr_kit/sw_tip_1"}}
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a9_7] remove rlk_hr_trr
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gold
