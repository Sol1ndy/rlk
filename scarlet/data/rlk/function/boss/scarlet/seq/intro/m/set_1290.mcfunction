# The set at tick 1290 (@s = the body).
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g1290]
function rlk:view/moon/home
posteffect remove @a[tag=player] rlk:cs0
posteffect add @a[tag=player] rlk:cs0_close
execute as @e[type=minecraft:text_display,tag=rlk_hr_in_s1290] run data merge entity @s {view_range:3f}
