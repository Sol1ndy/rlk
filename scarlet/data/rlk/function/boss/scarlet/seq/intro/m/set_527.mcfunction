# The set at tick 527 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g527]
function rlk:view/moon/ready {x:901.587d,y:213.198d,z:16.884d,s:0.7222}
execute positioned 901.587 213.198 16.884 rotated 148.36 9.59 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 901.587 213.198 16.884 rotated 148.36 9.59 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s527] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_88,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_89,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_90,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02332f,0.99973f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_94,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_95,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
