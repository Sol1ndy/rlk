# The set at tick 690 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
kill @e[type=minecraft:text_display,tag=rlk_hr_in_g690]
posteffect add @a[tag=player] rlk:cs0_close
posteffect remove @a[tag=player] rlk:cs0
