# idle2: 40 t, loops 0-40. @s = rig anchor.
execute if score @s hrRigT matches 40.. run scoreboard players set @s hrRigT 0
execute if score @s hrRigT matches ..16 run return run function rlk:boss/scarlet/rig/c/idle2/b/0_16
execute if score @s hrRigT matches ..24 run return run function rlk:boss/scarlet/rig/c/idle2/b/18_24
execute if score @s hrRigT matches ..32 run return run function rlk:boss/scarlet/rig/c/idle2/b/25_32
execute if score @s hrRigT matches ..39 run return run function rlk:boss/scarlet/rig/c/idle2/b/33_39
