# The set at tick 652 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g652]
function rlk:view/moon/set {x:888.891d,y:220.001d,z:-31.949d,s:1.4444}
execute positioned 888.891 220.001 -31.949 rotated 9.84 1.41 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 220.001 -31.949 rotated 9.84 1.41 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
posteffect add @a[tag=player] rlk:cs0
posteffect remove @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_109,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_110,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02468f,0.9997f]}}
