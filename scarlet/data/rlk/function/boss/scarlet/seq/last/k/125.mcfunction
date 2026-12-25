# last: the timeline at #sq 125 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_full
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:air_red
function rlk:view/moon/set {x:916.18d,y:218.94d,z:13.82d,s:2.054}
execute positioned 916.18 218.94 13.82 rotated 109.85 9.69 as @e[type=minecraft:text_display,tag=rlk_fc_moon,distance=..1] run tp @s ~ ~ ~ ~ ~
execute positioned 916.18 218.94 13.82 rotated 109.85 9.69 as @e[type=minecraft:text_display,tag=rlk_fc_halo,distance=..1] run tp @s ^ ^ ^-0.2 ~ ~
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^-0.9 ^1.9 ^3.6 run function rlk:boss/scarlet/fx/p/petals_drift
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[1.9924f,1.1200f,-0.1388f],left_rotation:[-0.09601f,0.02362f,0.94377f,-0.31547f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[1.9924f,1.1200f,-0.1388f],left_rotation:[0.09601f,-0.02362f,-0.94377f,0.31547f]}}
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {view_range:0f}
