# The set at tick 786 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g786]
function rlk:view/moon/ready {x:888.891d,y:218.500d,z:-31.949d,s:1.6667}
execute positioned 888.891 218.500 -31.949 rotated -9.93 -0.49 as @e[type=minecraft:text_display,tag=rlk_fc_moon2] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 218.500 -31.949 rotated -9.93 -0.49 as @e[type=minecraft:text_display,tag=rlk_fc_halo2] run tp @s ^ ^ ^-0.2 ~ ~
function rlk:view/moon/swap
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run function rlk:boss/scarlet/rig/m/bright
execute as @e[type=minecraft:item_display,tag=rlk_hr_hat] run data merge entity @s {brightness:{sky:9,block:0}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s786] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_100,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
