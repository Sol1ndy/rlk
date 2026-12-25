# The set at tick 1134 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1134]
function rlk:view/moon/ready {x:890.025d,y:213.600d,z:-20.702d,s:1.2056}
execute positioned 890.025 213.600 -20.702 rotated 11.67 14.25 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 890.025 213.600 -20.702 rotated 11.67 14.25 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:lens_near
posteffect remove @a[tag=player] rlk:cs0_close
posteffect add @a[tag=player] rlk:lens_half
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {brightness:{sky:0,block:1}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:0,block:1}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1134] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_25,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.0926f,0.1554f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_26,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.123f,0.4193f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_27,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.3342f,0.5358f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_28,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[0.12f,0.2512f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_29,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.1048f,0.201f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_30,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.0549f,0.394f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_31,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[0.2678f,0.1122f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_32,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.4391f,0.3199f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_33,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.3251f,0.2023f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_34,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[0.2751f,0.2234f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_35,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[0.2775f,0.3029f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_36,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.2311f,0.2023f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_37,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.3527f,0.1233f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_38,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:47,transformation:{translation:[-0.0941f,0.2447f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_122,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_123,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01585f,0.99987f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_124,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03447f,0.99941f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_125,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.03447f,0.99941f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_128,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.0311f,0.99952f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_129,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_130,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00546f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_131,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.01585f,0.99987f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_134,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.0074f,0.99997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_135,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.00164f,1f]}}
