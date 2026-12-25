# The set at tick 1843 (@s = the body).
posteffect remove @a[tag=player] rlk:lens_near
posteffect remove @a[tag=player] rlk:cs0_close
posteffect add @a[tag=player] rlk:lens_half
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_213,limit=1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{scale:[0.06f,0.06f,1f]}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_213,limit=1] run tp @s 882.291 202.047 19.659 19.09 3.87
