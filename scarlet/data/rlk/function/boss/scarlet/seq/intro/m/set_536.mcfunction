# The set at tick 536 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g536]
function rlk:view/moon/set {x:888.891d,y:218.500d,z:-31.949d,s:1.6667}
execute positioned 888.891 218.500 -31.949 rotated -10.21 0.39 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 218.500 -31.949 rotated -10.21 0.39 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s536] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_93,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
