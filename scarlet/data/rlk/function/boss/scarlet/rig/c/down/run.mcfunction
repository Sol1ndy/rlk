# down: 40 t, loops 0-40. @s = rig anchor.
execute if score @s hrRigT matches 40.. run scoreboard players set @s hrRigT 0
execute if score @s hrRigT matches ..9 run return run function rlk:boss/scarlet/rig/c/down/b/0_9
execute if score @s hrRigT matches ..16 run return run function rlk:boss/scarlet/rig/c/down/b/10_16
execute if score @s hrRigT matches ..23 run return run function rlk:boss/scarlet/rig/c/down/b/17_23
execute if score @s hrRigT matches ..31 run return run function rlk:boss/scarlet/rig/c/down/b/24_31
execute if score @s hrRigT matches ..38 run return run function rlk:boss/scarlet/rig/c/down/b/32_38
