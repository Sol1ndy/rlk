# The set at tick 872 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g872]
function rlk:view/moon/set {x:901.292d,y:213.643d,z:-19.878d,s:1.1667}
execute positioned 901.292 213.643 -19.878 rotated -15.89 14.06 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 901.292 213.643 -19.878 rotated -15.89 14.06 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
posteffect add @a[tag=player] rlk:cs0_close
posteffect remove @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_137,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,0.00864f,0.99996f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_138,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.00191f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_139,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:14,transformation:{left_rotation:[0f,0f,-0.01089f,0.99994f]}}
