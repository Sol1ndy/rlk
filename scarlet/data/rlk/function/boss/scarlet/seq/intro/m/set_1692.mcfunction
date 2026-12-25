# The set at tick 1692 (@s = the body).
function rlk:view/moon/ready {x:890.516d,y:210.001d,z:-18.317d,s:1.3333}
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_153,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_154,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00433f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_155,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00109f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_156,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.00406f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_157,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.0021f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_158,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00353f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_169,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.98481f,0.17365f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_169,limit=1] run tp @s 881.622 202.696 13.380 365.99 3.2
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_170,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.70711f,0.70711f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_170,limit=1] run tp @s 882.447 203.215 13.496 365.99 3.2
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_171,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.99619f,-0.08716f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_171,limit=1] run tp @s 883.459 203.060 13.593 365.99 3.2
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_172,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0.5f,0.86603f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_172,limit=1] run tp @s 884.381 202.540 13.661 365.99 3.2
