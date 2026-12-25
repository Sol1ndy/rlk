# The set at tick 1181 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1181]
function rlk:view/moon/ready {x:903.329d,y:211.913d,z:-18.802d,s:1.1667}
execute positioned 903.329 211.913 -18.802 rotated -10.8 9.23 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 903.329 211.913 -18.802 rotated -10.8 9.23 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:lens_half
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1181] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_139,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.00864f,0.99996f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_140,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.00191f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_141,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.01089f,0.99994f]}}
