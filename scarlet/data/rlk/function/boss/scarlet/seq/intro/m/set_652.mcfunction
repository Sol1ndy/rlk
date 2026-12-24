# The set at tick 652 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g652]
function rlk:view/moon/set {x:888.891d,y:220.001d,z:-31.949d,s:1.4444}
execute positioned 888.891 220.001 -31.949 rotated 9.84 1.41 as @e[type=minecraft:text_display,tag=rlk_fc_moon] run tp @s ~ ~ ~ ~ ~
execute positioned 888.891 220.001 -31.949 rotated 9.84 1.41 as @e[type=minecraft:text_display,tag=rlk_fc_halo] run tp @s ^ ^ ^-0.2 ~ ~
posteffect remove @a[tag=player] rlk:lens_near
posteffect remove @a[tag=player] rlk:cs0_close
posteffect add @a[tag=player] rlk:lens_far
posteffect add @a[tag=player] rlk:cs0
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s652] run data merge entity @s {view_range:3f}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_104,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,0.02468f,0.9997f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_105,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.02468f,0.9997f]}}
