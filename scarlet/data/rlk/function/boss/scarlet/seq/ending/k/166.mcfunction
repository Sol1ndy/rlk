# ending: the timeline at #sq 166 (@s = the body).
function rlk:mboss/mv/stop
function rlk:boss/scarlet/seq/ending/m/far
execute rotated as @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] run rotate @s ~180 0
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/scarlet/rig/follow_now
function rlk:boss/scarlet/seq/ending/m/close
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^0 rotated ~ 0 run summon minecraft:block_display ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_clod","rlk_hr_clodp0"],block_state:{Name:"minecraft:polished_blackstone"},brightness:{sky:6,block:0},view_range:2f,transformation:{translation:[-4.6150f,-0.1000f,3.8500f],left_rotation:[0.0262f,0.0000f,0.0000f,0.9997f],scale:[0.1300f,7.0000f,0.1300f],right_rotation:[0f,0f,0f,1f]}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^0 rotated ~ 0 run summon minecraft:block_display ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_clod","rlk_hr_clodp1"],block_state:{Name:"minecraft:polished_blackstone"},brightness:{sky:6,block:0},view_range:2f,transformation:{translation:[-4.2550f,-0.1000f,7.5000f],left_rotation:[-0.0349f,0.0000f,0.0000f,0.9994f],scale:[0.1100f,7.0000f,0.1100f],right_rotation:[0f,0f,0f,1f]}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^0 rotated ~ 0 run summon minecraft:block_display ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_hr_clod","rlk_hr_clodp2"],block_state:{Name:"minecraft:polished_blackstone"},brightness:{sky:6,block:0},view_range:2f,transformation:{translation:[-3.9400f,-0.1000f,8.1000f],left_rotation:[0.0175f,0.0000f,0.0000f,0.9998f],scale:[0.0800f,7.0000f,0.0800f],right_rotation:[0f,0f,0f,1f]}}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0 ^0 ^0 rotated ~ 0 run tp @e[type=minecraft:block_display,tag=rlk_hr_clod] ~ ~ ~ ~ 0
