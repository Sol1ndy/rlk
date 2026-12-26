# op_walk: 12 t, loops 0-12; the first 5 t lead in from the pose before, ticks 0-4 of a later cycle are 12-16. @s = rig anchor.
execute if score @s hrRigT matches 17.. run scoreboard players set @s hrRigT 5
execute if score @s hrRigT matches ..10 run return run function rlk:boss/scarlet/rig/c/op_walk/b/0_10
execute if score @s hrRigT matches ..16 run return run function rlk:boss/scarlet/rig/c/op_walk/b/11_16
