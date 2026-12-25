# last: the timeline at #sq 64 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_full
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:air_red
kill @e[type=minecraft:item_display,tag=rlk_hr_lt_by]
function rlk:view/moon/set {x:846.89d,y:213.38d,z:1.96d,s:3.492}
execute positioned 846.89 213.38 1.96 rotated -66.06 10.66 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 846.89 213.38 1.96 rotated -66.06 10.66 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.17 ^1.36 ^0.32 rotated ~ 0 run function rlk:boss/scarlet/fx/p/last_twirl
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.8604f,1.2558f,-0.8601f],left_rotation:[-0.04194f,0.76583f,0.63866f,0.06208f]}}
