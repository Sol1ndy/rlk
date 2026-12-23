# idle: 40 t, loops 0-40. @s = rig anchor.
execute if score @s hrRigT matches 40.. run scoreboard players set @s hrRigT 0
execute if score @s hrRigT matches ..11 run return run function rlk:boss/scarlet/rig/c/idle/b/0_11
execute if score @s hrRigT matches ..21 run return run function rlk:boss/scarlet/rig/c/idle/b/12_21
execute if score @s hrRigT matches ..30 run return run function rlk:boss/scarlet/rig/c/idle/b/22_30
execute if score @s hrRigT matches ..39 run return run function rlk:boss/scarlet/rig/c/idle/b/31_39
