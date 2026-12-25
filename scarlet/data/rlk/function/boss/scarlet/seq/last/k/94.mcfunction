# last: the timeline at #sq 94 (@s = the body).
posteffect remove @a[tag=player,limit=1] rlk:lens_near
posteffect remove @a[tag=player,limit=1] rlk:air_red
posteffect add @a[tag=player,limit=1] rlk:lens_half
posteffect add @a[tag=player,limit=1] rlk:air_red
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.12 ^0 ^2.01 run function rlk:mboss/mv/glide {t:1}
execute at @e[type=minecraft:marker,tag=rlk_hr_stage,limit=1] positioned ^0.37 ^1.1 ^0.85 run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 1 0.6 0.33
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_sc,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.6393f,1.4390f,-0.6215f],left_rotation:[0.21118f,-0.39915f,-0.88716f,-0.09501f]}}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {view_range:3f}
data merge entity @e[type=minecraft:item_display,tag=rlk_hr_ls_hi,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-1.6393f,1.4390f,-0.6215f],left_rotation:[-0.21118f,0.39915f,0.88716f,0.09501f]}}
