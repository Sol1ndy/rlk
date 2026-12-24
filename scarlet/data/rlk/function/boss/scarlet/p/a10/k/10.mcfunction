# A10 pattern tick 10
function rlk:boss/scarlet/fx/follow_on
function rlk:boss/scarlet/rig/anchor/head
execute at @e[type=minecraft:marker,tag=rlk_hr_anchor,limit=1] rotated as @s run function rlk:boss/scarlet/fx/p/yellow_tell {t:6}
function rlk:boss/scarlet/fx/follow_off
function rlk:boss/scarlet/rig/outline {c:16770416,t:10,s:94}
execute at @s run function rlk:boss/scarlet/fx/snd/yellow_chime
execute as @e[type=minecraft:item_display,tag=rlk_hr_tr_a10b5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4253f,1.8042f,0.2051f],left_rotation:[-0.8027f,0.1337f,-0.1961f,0.5471f],scale:[0.44f,0.44f,1.6f],right_rotation:[0f,0f,0f,1f]}}
execute if score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gold
execute unless score #ph hr matches 1 unless entity @s[tag=rlk_hr_ghost] run function rlk:boss/scarlet/rig/look/form/gold
tag @e[type=minecraft:item_display,tag=rlk_hr_tr_a10r0r2] remove rlk_hr_trg
kill @e[type=minecraft:marker,tag=rlk_hr_trt]
