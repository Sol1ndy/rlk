# The set at tick 1387 (@s = the body).
execute if score #sq_cx hr matches 1 run return run function rlk:boss/scarlet/seq/intro/m/strike
posteffect add @a[tag=player] rlk:cs0
posteffect remove @a[tag=player] rlk:cs0_close
