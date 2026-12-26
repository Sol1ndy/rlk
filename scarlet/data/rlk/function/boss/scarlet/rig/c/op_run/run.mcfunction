# op_run: 10 t, loops 0-10; the first 5 t lead in from the pose before, ticks 0-4 of a later cycle are 10-14. @s = rig anchor.
execute if score @s hrRigT matches 15.. run scoreboard players set @s hrRigT 5
execute if score @s hrRigT matches ..9 run return run function rlk:boss/scarlet/rig/c/op_run/b/0_9
execute if score @s hrRigT matches ..14 run return run function rlk:boss/scarlet/rig/c/op_run/b/10_14
