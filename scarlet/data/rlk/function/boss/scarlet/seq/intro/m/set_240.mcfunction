# The set at tick 240 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g240]
function rlk:view/moon/ready {x:888.891d,y:221.001d,z:-31.949d,s:1.6667}
execute positioned 888.891 221.001 -31.949 rotated 8.37 4.98 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 221.001 -31.949 rotated 8.37 4.98 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:lens_half
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s240] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_1,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[0.1202f,0.291f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_2,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.3543f,0.3114f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_3,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.0527f,0.1197f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_4,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[0.1094f,0.1706f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_5,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[0.1613f,0.1115f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_6,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.2988f,0.5593f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_7,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.2838f,0.1717f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_8,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.1127f,0.2068f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_9,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[0.3958f,0.1129f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_10,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.1068f,0.4411f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_11,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[0.1772f,0.3818f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_12,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:90,transformation:{translation:[-0.382f,0.4561f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_75,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.04422f,0.99902f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_76,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.05973f,0.99821f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_77,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.08242f,0.9966f]}}
