# The set at tick 1694 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1694]
function rlk:view/moon/ready {x:890.516d,y:210.001d,z:-18.317d,s:1.3333}
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 890.516 210.001 -18.317 rotated -13.56 12.31 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:lens_near
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_wide
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:item_display,tag=rlk_hr_part] run data merge entity @s {brightness:{sky:3,block:0}}
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:3,block:0}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1694] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_184,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_185,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.0041f,0.99999f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_186,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02332f,0.99973f]}}
