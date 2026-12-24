# The set at tick 1226 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1226]
function rlk:view/moon/set {x:890.516d,y:210.001d,z:-18.317d,s:1.3333}
execute positioned 890.516 210.001 -18.317 rotated -18.28 5.62 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 890.516 210.001 -18.317 rotated -18.28 5.62 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_182,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_183,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_184,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02332f,0.99973f]}}
