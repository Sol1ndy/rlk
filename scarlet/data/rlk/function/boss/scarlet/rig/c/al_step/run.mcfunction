# al_step: 12 t, loops 0-12; the first 3 t lead in from the pose before, ticks 0-2 of a later cycle are 12-14. @s = rig anchor.
execute if score @s hrRigT matches 15.. run scoreboard players set @s hrRigT 3
execute if score @s hrRigT matches ..8 run return run function rlk:boss/scarlet/rig/c/al_step/b/0_8
execute if score @s hrRigT matches ..14 run return run function rlk:boss/scarlet/rig/c/al_step/b/9_14
