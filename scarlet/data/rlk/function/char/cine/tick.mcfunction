# @s = the player, once per tick of a locked sequence, after the module wrote the clip tick into #cavT cine: shows that
# tick of the selected clip (past the length: the last frame). Without an actor it restores the avatar (stop).
execute unless entity @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] run return run function rlk:char/cine/stop
function rlk:char/cine/hide
execute if score #cavF cine matches 1.. run function rlk:char/cine/face_step
execute if score #cavC cine matches 1 run return run function rlk:char/cine/c/cs0/run
execute if score #cavC cine matches 2 run return run function rlk:char/cine/c/cs1/run
execute if score #cavC cine matches 3 run return run function rlk:char/cine/c/repel/run
execute if score #cavC cine matches 4 run return run function rlk:char/cine/c/ending/run
execute if score #cavC cine matches 5 run return run function rlk:char/cine/c/last/run
execute if score #cavC cine matches 6 run return run function rlk:char/cine/c/op_a/run
execute if score #cavC cine matches 7 run return run function rlk:char/cine/c/op_b1/run
execute if score #cavC cine matches 8 run return run function rlk:char/cine/c/op_b2/run
execute if score #cavC cine matches 9 run return run function rlk:char/cine/c/op_b3/run
execute if score #cavC cine matches 10 run return run function rlk:char/cine/c/op_d/run
execute if score #cavC cine matches 11 run return run function rlk:char/cine/c/op_d2/run
execute if score #cavC cine matches 12 run return run function rlk:char/cine/c/op_g/run
execute if score #cavC cine matches 13 run return run function rlk:char/cine/c/op_e/run
execute if score #cavC cine matches 14 run return run function rlk:char/cine/c/op_e2/run
execute if score #cavC cine matches 15 run return run function rlk:char/cine/c/op_c1/run
execute if score #cavC cine matches 16 run return run function rlk:char/cine/c/op_c2/run
execute if score #cavC cine matches 17 run return run function rlk:char/cine/c/op_c4/run
execute if score #cavC cine matches 18 run return run function rlk:char/cine/c/op_f1/run
execute if score #cavC cine matches 19 run return run function rlk:char/cine/c/op_f2/run
execute if score #cavC cine matches 20 run return run function rlk:char/cine/c/op_f3/run
execute if score #cavC cine matches 21 run return run function rlk:char/cine/c/op_h1/run
execute if score #cavC cine matches 22 run return run function rlk:char/cine/c/op_h2/run
execute if score #cavC cine matches 23 run return run function rlk:char/cine/c/op_i/run
execute if score #cavC cine matches 24 run return run function rlk:char/cine/c/op_i2/run
execute if score #cavC cine matches 25 run return run function rlk:char/cine/c/op_j/run
execute if score #cavC cine matches 26 run return run function rlk:char/cine/c/op_j2/run
