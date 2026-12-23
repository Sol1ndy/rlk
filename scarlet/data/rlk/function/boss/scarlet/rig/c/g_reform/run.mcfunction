# g_reform: 10 t, holds the last pose. @s = rig anchor.
execute if score @s hrRigT matches 11.. run return run scoreboard players set @s hrRigT 11
execute if score @s hrRigT matches ..5 run return run function rlk:boss/scarlet/rig/c/g_reform/b/0_5
execute if score @s hrRigT matches ..9 run return run function rlk:boss/scarlet/rig/c/g_reform/b/6_9
