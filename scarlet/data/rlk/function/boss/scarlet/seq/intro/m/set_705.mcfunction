# The set at tick 705 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g705]
function rlk:view/moon/ready {x:897.176d,y:214.001d,z:-9.462d,s:0.7444}
execute positioned 897.176 214.001 -9.462 rotated 20.59 21.81 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 897.176 214.001 -9.462 rotated 20.59 21.81 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:cs0_close
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {brightness:{sky:15,block:8}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:4,block:0}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s705] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_13,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.2598f,0.3209f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_14,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.1202f,0.1732f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_15,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.1808f,0.0787f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_16,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.1562f,0.2398f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_17,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.1338f,0.1775f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_18,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.3923f,0.3233f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_19,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[0.1825f,0.2965f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_20,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[-0.0207f,0.3732f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_21,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[0.1827f,0.1031f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_22,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[0.2046f,0.3435f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_23,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[0.14f,0.4225f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_24,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:81,transformation:{translation:[0.0875f,0.2286f,0f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_96,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.05973f,0.99821f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_97,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.03015f,0.99955f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_98,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.09424f,0.99555f]}}
