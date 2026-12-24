# last: the timeline at #sq 77 (@s = the body).
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.17 ^0 ^3.75 run function rlk:mboss/mv/glide {t:1}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.12 ^0.05 ^4.9 rotated ~ 0 run function rlk:boss/scarlet/fx/p/kick_dust {r:12}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.8414f,0.9903f,-0.6773f],left_rotation:[0.07338f,-0.88772f,-0.44178f,-0.10678f]}}
