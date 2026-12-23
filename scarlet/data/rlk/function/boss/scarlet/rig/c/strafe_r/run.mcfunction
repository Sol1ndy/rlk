# strafe_r: 14 t, loops 0-14; the first 5 t lead in from the pose before, ticks 0-4 of a later cycle are 14-18. @s = rig anchor.
execute if score @s hrRigT matches 19.. run scoreboard players set @s hrRigT 5
execute if score @s hrRigT matches ..11 run return run function rlk:boss/scarlet/rig/c/strafe_r/b/0_11
execute if score @s hrRigT matches ..18 run return run function rlk:boss/scarlet/rig/c/strafe_r/b/12_18
