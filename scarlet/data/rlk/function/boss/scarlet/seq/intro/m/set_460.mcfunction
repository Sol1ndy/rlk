# The set at tick 460 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g460]
function rlk:view/moon/set {x:897.191d,y:214.207d,z:-9.080d,s:0.7444}
execute positioned 897.191 214.207 -9.080 rotated 21.09 22.5 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 897.191 214.207 -9.080 rotated 21.09 22.5 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
posteffect remove @a[tag=player] rlk:cs0_close
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s460] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_13,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.2598f,0.3209f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_14,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.1202f,0.1732f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_15,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.1808f,0.0787f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_16,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.1562f,0.2398f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_17,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.1338f,0.1775f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_18,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.3923f,0.3233f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_19,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[0.1825f,0.2965f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_20,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[-0.0207f,0.3732f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_21,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[0.1827f,0.1031f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_22,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[0.2046f,0.3435f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_23,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[0.14f,0.4225f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_24,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:76,transformation:{translation:[0.0875f,0.2286f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_89,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.05973f,0.99821f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_90,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03015f,0.99955f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_91,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.09424f,0.99555f]}}
