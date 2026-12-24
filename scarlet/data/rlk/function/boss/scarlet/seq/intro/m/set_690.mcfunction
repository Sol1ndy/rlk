# The set at tick 690 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g690]
posteffect remove @a[tag=player] rlk:lens_far
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s690] run data merge entity @s {view_range:3f}
