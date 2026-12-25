# The set at tick 994 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g994]
posteffect remove @a[tag=player] rlk:lens_far
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:lens_near
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:item_display,tag=rlk_cine_part] run data merge entity @s {brightness:{sky:15,block:13}}
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s994] run data merge entity @s {view_range:3f}
