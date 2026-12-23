# glide: 16 t, loops 0-16; the first 5 t lead in from the pose before, ticks 0-4 of a later cycle are 16-20. @s = rig anchor.
execute if score @s hrRigT matches 21.. run scoreboard players set @s hrRigT 5
execute if score @s hrRigT matches ..9 run return run function rlk:boss/scarlet/rig/c/glide/b/0_9
execute if score @s hrRigT matches ..15 run return run function rlk:boss/scarlet/rig/c/glide/b/10_15
execute if score @s hrRigT matches ..20 run return run function rlk:boss/scarlet/rig/c/glide/b/16_20
