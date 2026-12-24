# The set at tick 320 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g320]
function rlk:view/moon/set {x:902.333d,y:213.299d,z:15.732d,s:0.7222}
execute positioned 902.333 213.299 15.732 rotated 144.84 9.84 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 902.333 213.299 15.732 rotated 144.84 9.84 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s320] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_81,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_82,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_83,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02332f,0.99973f]}}
