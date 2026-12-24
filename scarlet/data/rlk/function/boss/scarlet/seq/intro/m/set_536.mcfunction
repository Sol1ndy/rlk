# The set at tick 536 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g536]
function rlk:view/moon/set {x:888.891d,y:218.500d,z:-31.949d,s:1.6667}
execute positioned 888.891 218.500 -31.949 rotated -10.21 0.39 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 218.500 -31.949 rotated -10.21 0.39 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
posteffect add @a[tag=player] rlk:cs0_close
posteffect remove @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_98,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.01851f,0.99983f]}}
