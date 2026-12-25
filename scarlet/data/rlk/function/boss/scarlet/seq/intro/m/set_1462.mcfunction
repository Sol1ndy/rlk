# The set at tick 1462 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1462]
function rlk:view/moon/ready {x:885.928d,y:210.001d,z:-20.236d,s:2.4444}
execute positioned 885.928 210.001 -20.236 rotated 1.52 8.63 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 885.928 210.001 -20.236 rotated 1.52 8.63 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {brightness:{sky:15,block:8}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:9,block:0}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1462] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_39,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.0539f,0.1373f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_40,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[-0.0082f,0.2555f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_41,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[-0.3251f,0.1325f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_42,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.1855f,0.1563f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_43,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.2887f,0.2125f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_44,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[-0.1852f,0.3434f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_45,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.1137f,0.3112f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_46,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.1972f,0.1906f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_47,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.1996f,0.186f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_48,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[-0.2813f,0.2417f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_49,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.0747f,0.3842f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_50,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:232,transformation:{translation:[0.333f,0.2616f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_153,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00309f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_154,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00345f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_155,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.00222f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_156,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,-0.004f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_157,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00122f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_158,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:10,transformation:{left_rotation:[0f,0f,0.00431f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_161,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01207f,0.99993f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_162,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00864f,0.99996f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_165,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_166,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.03004f,0.99955f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_167,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00974f,0.99995f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_168,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03488f,0.99939f]}}
