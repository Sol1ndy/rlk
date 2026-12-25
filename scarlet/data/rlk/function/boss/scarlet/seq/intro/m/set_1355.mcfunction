# The set at tick 1355 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1355]
function rlk:view/moon/ready {x:891.350d,y:211.676d,z:-31.366d,s:0.7222}
execute positioned 891.350 211.676 -31.366 rotated 27.56 -0.52 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 891.350 211.676 -31.366 rotated 27.56 -0.52 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:cs0_close
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1355] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_142,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_143,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02514f,0.99968f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_144,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.00571f,0.99998f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_145,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.01964f,0.99981f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_146,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02463f,0.9997f]}}
